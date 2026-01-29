package org.nishgrid.launcher;

import java.io.File;
import java.nio.file.*;
import java.util.concurrent.TimeUnit;

public class Launcher {
    public static void main(String[] args) {
        // Reference from imggg2.jpg: receiving args[0] as URL, args[1] as version
        if (args.length < 2) {
            System.out.println("Invalid arguments. Usage: <downloadUrl> <version>");
            return;
        }

        String downloadUrl = args[0];
        String version = args[1];

        try {
            System.out.println("Starting Update Flow for version: " + version);

            // 1. Wait for Main App to release file locks
            TimeUnit.SECONDS.sleep(2);

            // Paths relative to the installation root
            Path mainJar = Paths.get("app/Gold_ERP_Software.jar");
            Path downloadedFile = Paths.get("app/update-new.tmp");
            Path backupJar = Paths.get("app/Gold_ERP_Software.bak");

            // 2. Logic from imggg1.jpg: Backup and Replace
            if (Files.exists(mainJar)) {
                Files.move(mainJar, backupJar, StandardCopyOption.REPLACE_EXISTING);
            }

            // Move the downloaded temp file to the main jar location
            if (Files.exists(downloadedFile)) {
                Files.move(downloadedFile, mainJar, StandardCopyOption.REPLACE_EXISTING);
                System.out.println("Update applied successfully.");
            }

            // 3. Cleanup backup
            Files.deleteIfExists(backupJar);

            // 4. Restart the Main App (EXE name from your code)
            System.out.println("Restarting Gold ERP Software...");
            new ProcessBuilder("Gold_ERP_Software.exe").start();

        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            System.exit(0);
        }
    }
}