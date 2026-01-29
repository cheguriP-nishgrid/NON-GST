package org.nishgrid.clienterp.util;

import javafx.application.Platform;

import java.nio.file.Path;
import java.nio.file.Paths;

public class UpdateManager {

    private static final Path INSTALL_DIR =
            Paths.get(System.getProperty("user.home"),
                    "AppData", "Local", "Gold_ERP_Software");

    private static final String LAUNCHER_EXE = "Gold_ERP_Launcher.exe";

    /**
     * Call this ONLY when you want to update (button/menu/manual trigger).
     * Frontend will exit completely.
     */
    public static void triggerUpdateAndExit() {
        try {
            Path launcherExe = INSTALL_DIR.resolve(LAUNCHER_EXE);

            // 1️⃣ Start launcher
            new ProcessBuilder(launcherExe.toString()).start();

            // 2️⃣ Close JavaFX
            Platform.exit();

            // 3️⃣ Kill JVM HARD to release all locks (Windows-safe)
            Runtime.getRuntime().halt(0);

        } catch (Exception e) {
            e.printStackTrace();
            Runtime.getRuntime().halt(1);
        }
    }
}
