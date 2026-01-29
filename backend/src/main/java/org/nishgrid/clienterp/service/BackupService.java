package org.nishgrid.clienterp.service;

import org.apache.poi.ss.usermodel.Cell;
import org.apache.poi.ss.usermodel.Row;
import org.apache.poi.ss.usermodel.Sheet;
import org.apache.poi.ss.usermodel.Workbook;
import org.apache.poi.xssf.usermodel.XSSFWorkbook;
import org.nishgrid.clienterp.model.BackupLog;
import org.nishgrid.clienterp.security.AuthContext;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Service;
import org.springframework.util.StringUtils;
import org.springframework.web.multipart.MultipartFile;

import javax.sql.DataSource;
import java.io.File;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.sql.Connection;
import java.sql.ResultSet;
import java.sql.ResultSetMetaData;
import java.sql.Statement;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Date;
import java.util.List;
import java.util.zip.ZipEntry;
import java.util.zip.ZipOutputStream;

@Service
public class BackupService {

    @Autowired
    private BackupLogService backupLogService;

    @Autowired
    private DataSource dataSource;

    @Value("${backup.db.name}")
    private String dbName;
    @Value("${backup.db.username}")
    private String dbUsername;
    @Value("${backup.db.password}")
    private String dbPassword;

    // List of tables that contain client-specific operational data
    private static final List<String> OPERATIONAL_TABLES = Arrays.asList(
            "sales_invoices",
            "sales_items",
            "customers",
            "old_gold_exchange",
            "old_gold_exchange_item",
            "bank_details",
            "company_details",
            "license_details" // License data needed for client context
            // Add other operational tables here
    );


    public void exportSql(ZipOutputStream zipOut) {
        Integer clientId = AuthContext.getCurrentClientId();
        String timestamp = new SimpleDateFormat("yyyyMMdd_HHmmss").format(new Date());
        String fileName = String.format("erp_backup_%s.sql", timestamp);
        long fileSize = 0;
        String logFileName = fileName + ".zip";

        // WARNING: mysqldump exports the entire DB. For true multi-tenancy, you'd need a separate
        // DB per client or use custom SQL export logic here. The logging uses client ID.
        try {
            ProcessBuilder processBuilder = new ProcessBuilder(
                    "mysqldump",
                    "-u", dbUsername,
                    "-p" + dbPassword,
                    dbName
            );
            processBuilder.redirectErrorStream(true);
            Process process = processBuilder.start();

            zipOut.putNextEntry(new ZipEntry(fileName));
            try (InputStream is = process.getInputStream()) {
                byte[] buffer = new byte[1024];
                int length;
                long totalBytes = 0;
                while ((length = is.read(buffer)) >= 0) {
                    zipOut.write(buffer, 0, length);
                    totalBytes += length;
                }
                fileSize = totalBytes;
            }
            zipOut.closeEntry();

            int exitCode = process.waitFor();
            if (exitCode == 0) {
                backupLogService.createLog(BackupLog.ActionType.Export, logFileName, fileSize, "admin", BackupLog.Status.Success, "Database exported successfully.", clientId);
            } else {
                throw new IOException("mysqldump command failed with exit code " + exitCode);
            }

        } catch (IOException | InterruptedException e) {
            e.printStackTrace();
            backupLogService.createLog(BackupLog.ActionType.Export, logFileName, 0L, "admin", BackupLog.Status.Failed, e.getMessage(), clientId);
            throw new RuntimeException("Failed to export database backup.", e);
        }
    }

    public void exportToExcel(OutputStream outputStream) {
        Integer clientId = AuthContext.getCurrentClientId();
        String timestamp = new SimpleDateFormat("yyyyMMdd_HHmmss").format(new Date());
        String fileName = String.format("erp_backup_%s.xlsx", timestamp);
        long fileSize = 0;

        try (Connection connection = dataSource.getConnection();
             Statement statement = connection.createStatement();
             Workbook workbook = new XSSFWorkbook()) {

            for (String tableName : OPERATIONAL_TABLES) {
                // Construct query to filter by client_id
                String sql = "SELECT * FROM " + tableName + " WHERE client_id = " + clientId;

                // Special case: client_details_form does not have client_id as primary column,
                // but the id IS the client ID in this schema (from previous trace).
                if ("client_details_form".equalsIgnoreCase(tableName)) {
                    sql = "SELECT * FROM " + tableName + " WHERE id = " + clientId;
                }

                Sheet sheet = workbook.createSheet(tableName);

                try (ResultSet rs = statement.executeQuery(sql)) {
                    ResultSetMetaData metaData = rs.getMetaData();
                    int columnCount = metaData.getColumnCount();

                    // Header Row
                    Row headerRow = sheet.createRow(0);
                    for (int i = 1; i <= columnCount; i++) {
                        Cell cell = headerRow.createCell(i - 1);
                        cell.setCellValue(metaData.getColumnName(i));
                    }

                    // Data Rows
                    int rowNum = 1;
                    while (rs.next()) {
                        Row row = sheet.createRow(rowNum++);
                        for (int i = 1; i <= columnCount; i++) {
                            Cell cell = row.createCell(i - 1);
                            Object value = rs.getObject(i);
                            cell.setCellValue(value != null ? value.toString() : "");
                        }
                    }
                    fileSize += sheet.getLastRowNum(); // Rough estimate of size
                } catch (Exception e) {
                    // Log error but continue to next table if a table lacks client_id column
                    System.err.println("Error reading table " + tableName + " for client " + clientId + ": " + e.getMessage());
                }
            }

            workbook.write(outputStream);

            backupLogService.createLog(BackupLog.ActionType.Export, fileName, fileSize, "admin", BackupLog.Status.Success, "Database exported to Excel successfully.", clientId);

        } catch (Exception e) {
            e.printStackTrace();
            backupLogService.createLog(BackupLog.ActionType.Export, fileName, 0L, "admin", BackupLog.Status.Failed, e.getMessage(), clientId);
            throw new RuntimeException("Failed to export database to Excel.", e);
        }
    }

    public void importSql(MultipartFile file) {
        Integer clientId = AuthContext.getCurrentClientId();
        String fileName = StringUtils.cleanPath(file.getOriginalFilename());
        long fileSize = file.getSize();


        File tempFile;
        try {
            tempFile = File.createTempFile("restore-", ".sql");
            file.transferTo(tempFile);
        } catch (IOException e) {
            e.printStackTrace();
            backupLogService.createLog(BackupLog.ActionType.Import, fileName, fileSize, "admin", BackupLog.Status.Failed, "Failed to save temporary file.", clientId);
            throw new RuntimeException("Could not save uploaded file.", e);
        }

        try {

            // NOTE: This imports data globally and can overwrite other client data.
            // In a secured environment, this endpoint should only be available if the client
            // is guaranteed to have a dedicated schema/database.

            ProcessBuilder processBuilder = new ProcessBuilder(
                    "mysql",
                    "-u", dbUsername,
                    "-p" + dbPassword,
                    dbName
            );
            processBuilder.redirectInput(tempFile);

            Process process = processBuilder.start();
            int exitCode = process.waitFor();

            if (exitCode == 0) {
                backupLogService.createLog(BackupLog.ActionType.Import, fileName, fileSize, "admin", BackupLog.Status.Success, "Database restored successfully.", clientId);
            } else {
                throw new IOException("mysql command failed with exit code " + exitCode);
            }

        } catch (IOException | InterruptedException e) {
            e.printStackTrace();
            backupLogService.createLog(BackupLog.ActionType.Import, fileName, fileSize, "admin", BackupLog.Status.Failed, e.getMessage(), clientId);
            throw new RuntimeException("Failed to restore database backup.", e);
        } finally {
            tempFile.delete();
        }
    }
}