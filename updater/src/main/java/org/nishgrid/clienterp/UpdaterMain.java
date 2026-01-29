package updater;

import java.io.File;

public class UpdaterMain {

    public static void main(String[] args) {

        if (args.length < 4) {
            System.exit(1);
        }

        try {
            File oldJar = new File(args[0]);
            File newJar = new File(args[1]);
            String exeName = args[2];
            File rootDir = new File(args[3]);

            // wait for frontend EXE to exit
            Thread.sleep(3000);

            // wait until old jar unlocks
            while (oldJar.exists() && !oldJar.delete()) {
                Thread.sleep(1000);
            }

            // replace jar
            if (newJar.exists()) {
                newJar.renameTo(oldJar);
            }

            // restart EXE
            new ProcessBuilder(
                    new File(rootDir, exeName).getAbsolutePath()
            ).start();

        } catch (Exception e) {
            e.printStackTrace();
        }

        System.exit(0);
    }
}
