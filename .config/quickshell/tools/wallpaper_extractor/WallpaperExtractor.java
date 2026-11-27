import java.io.InputStream;
import java.io.OutputStream;
import java.lang.reflect.Method;

/**
 * WallpaperExtractor for Quickshell Mobile Mockup
 *
 * SAFETY & PRIVACY NOTICE:
 * This tool executes via Android's `app_process` within the standard `shell` UID (2000).
 * It strictly performs a single, read-only IPC call to Android's `IWallpaperManager.getWallpaper()`,
 * streams the resulting image bytes directly to stdout, and immediately exits.
 *
 * It does NOT modify system settings, write to the device's storage, or access any personal data.
 */
public class WallpaperExtractor {
    public static void main(String[] args) {
        try {
            Class<?> smClass = Class.forName("android.os.ServiceManager");
            Method getService = smClass.getMethod("getService", String.class);
            Object binder = getService.invoke(null, "wallpaper");
            if (binder == null) {
                System.err.println("ERR: wallpaper service not available");
                System.exit(1);
            }

            Class<?> stubClass = Class.forName("android.app.IWallpaperManager$Stub");
            Method asInterface = null;
            for (Method m : stubClass.getMethods()) {
                if (m.getName().equals("asInterface")) {
                    asInterface = m;
                    break;
                }
            }
            if (asInterface == null) {
                System.err.println("ERR: asInterface not found");
                System.exit(2);
            }

            Object wm = asInterface.invoke(null, binder);

            // getWallpaper(String callingPkg, IWallpaperManagerCallback cb, int which, Bundle outParams, int userId)
            Method getWallpaperMethod = null;
            for (Method m : wm.getClass().getMethods()) {
                if (m.getName().equals("getWallpaper") && m.getParameterCount() == 5) {
                    getWallpaperMethod = m;
                    break;
                }
            }

            if (getWallpaperMethod == null) {
                System.err.println("ERR: getWallpaper method not found");
                System.exit(3);
            }

            Class<?> bundleClass = Class.forName("android.os.Bundle");
            Object bundle = bundleClass.getConstructor().newInstance();

            // FLAG_SYSTEM = 1
            Object pfd = getWallpaperMethod.invoke(wm, "com.android.shell", null, 1, bundle, 0);
            if (pfd == null) {
                System.err.println("WARN: Wallpaper ParcelFileDescriptor is null (live/dynamic wallpaper)");
                System.exit(4);
            }

            Class<?> autoCloseIS = Class.forName("android.os.ParcelFileDescriptor$AutoCloseInputStream");
            InputStream is = (InputStream) autoCloseIS.getConstructor(pfd.getClass()).newInstance(pfd);
            OutputStream os = System.out;

            byte[] buf = new byte[16384];
            int len;
            while ((len = is.read(buf)) > 0) {
                os.write(buf, 0, len);
            }
            os.flush();
            is.close();
            System.exit(0);
        } catch (Throwable t) {
            t.printStackTrace(System.err);
            System.exit(5);
        }
    }
}
