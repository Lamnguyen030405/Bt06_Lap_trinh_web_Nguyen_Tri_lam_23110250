package vn.iotstar.configs;

import org.apache.catalina.*;
import org.apache.catalina.webresources.*;
import org.springframework.context.annotation.Configuration;
import org.springframework.util.ResourceUtils;

import java.net.URI;
import java.net.URL;

/**
 * JSPStaticResourceConfigurer là một lớp triển khai LifecycleListener của Tomcat.
 * Nó được sử dụng để thêm tài nguyên JSP tĩnh (static JSP resources) từ thư mục META-INF/resources
 * vào WebResourceSet của Tomcat khi ứng dụng bắt đầu.
 */
public class JSPStaticResourceConfigurer implements LifecycleListener {

    private final Context context;
    private final String subPath = "/META-INF/resources";

    public JSPStaticResourceConfigurer(Context context) {
        this.context = context;
    }

    @Override
    public void lifecycleEvent(LifecycleEvent event) {
        if (!event.getType().equals(Lifecycle.CONFIGURE_START_EVENT)) {
            return;
        }

        final URL finalLocation = getUrl();

        this.context.getResources().createWebResourceSet(
            WebResourceRoot.ResourceSetType.RESOURCE_JAR, // Loại resource
            "/",                                           // Mount path trong context
            finalLocation,                                 // URL của resource
            subPath                                        // Sub-path bên trong JAR
        );
    }

    private URL getUrl() {
        final URL location = this.getClass().getProtectionDomain().getCodeSource().getLocation();

        if (ResourceUtils.isFileURL(location)) {
            return location;
        } else if (ResourceUtils.isJarURL(location)) {
            try {
                // Khi chạy dưới dạng fat jar, ví dụ:
                // nested:/.../myjar.jar/!BOOT-INF/classes/!/ 
                // sẽ được chuyển thành:
                // jar:file:/.../myjar.jar!/
                String locationStr = location.getPath()
                    .replaceFirst("^nested:", "")
                    .replaceFirst("/!BOOT-INF/classes/!/$", "!/");
                return new URI("jar:file", locationStr, null).toURL();
            } catch (Exception e) {
                throw new IllegalStateException("Unable to add new JSP source URI to tomcat resources", e);
            }
        } else {
            throw new IllegalStateException("Cannot add tomcat resources, unhandleable URL: " + location);
        }
    }
}
