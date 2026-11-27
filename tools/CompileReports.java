import java.awt.image.BufferedImage;
import java.io.File;
import java.sql.Connection;
import java.sql.DriverManager;
import java.util.HashMap;
import java.util.Map;
import javax.imageio.ImageIO;
import net.sf.jasperreports.engine.JasperCompileManager;
import net.sf.jasperreports.engine.JasperExportManager;
import net.sf.jasperreports.engine.JasperFillManager;
import net.sf.jasperreports.engine.JasperPrint;
import net.sf.jasperreports.engine.JasperPrintManager;

public class CompileReports {
    private static void renderPagePng(JasperPrint jp, String pngPath) throws Exception {
        BufferedImage img = (BufferedImage) JasperPrintManager.printPageToImage(jp, 0, 2.2f);
        ImageIO.write(img, "png", new File(pngPath));
        System.out.println("Generado PNG: " + pngPath + " (" + img.getWidth() + "x" + img.getHeight() + ")");
    }

    public static void main(String[] args) throws Exception {
        String baseDir = args.length > 0 ? args[0] : ".";
        String reportsDir = baseDir + File.separator + "reports";
        String outDir = baseDir + File.separator + "output";
        String capDir = baseDir + File.separator + "evidencias" + File.separator + "capturas";
        new File(outDir).mkdirs();
        new File(capDir).mkdirs();

        String dbUrl = System.getenv().getOrDefault("DB_URL", "jdbc:postgresql://localhost:5432/autorent_nicaragua");
        String dbUser = System.getenv().getOrDefault("DB_USER", "postgres");
        String dbPassword = System.getenv("DB_PASSWORD");
        if (dbPassword == null || dbPassword.isEmpty()) {
            throw new IllegalStateException("Define la variable de entorno DB_PASSWORD antes de ejecutar CompileReports.");
        }

        String imgDir = reportsDir + File.separator + "images" + File.separator;

        Class.forName("org.postgresql.Driver");
        try (Connection conn = DriverManager.getConnection(dbUrl, dbUser, dbPassword)) {

            // 1. Reporte General de Alquileres
            String jrxml1 = reportsDir + File.separator + "reporte_general_alquileres.jrxml";
            String jasper1 = outDir + File.separator + "reporte_general_alquileres.jasper";
            String pdf1 = outDir + File.separator + "Reporte_General_Alquileres.pdf";

            JasperCompileManager.compileReportToFile(jrxml1, jasper1);
            Map<String, Object> params1 = new HashMap<>();
            params1.put("P_IMG_DIR", imgDir);
            JasperPrint jp1 = JasperFillManager.fillReport(jasper1, params1, conn);
            JasperExportManager.exportReportToPdfFile(jp1, pdf1);
            renderPagePng(jp1, capDir + File.separator + "autorent-09-pdf-reporte1-general.png");

            // 2. Reporte Historial por Vehiculo — ID 1 (Toyota Corolla)
            String jrxml2 = reportsDir + File.separator + "reporte_historial_vehiculo.jrxml";
            String jasper2 = outDir + File.separator + "reporte_historial_vehiculo.jasper";
            String pdf2a = outDir + File.separator + "Reporte_Historial_Vehiculo_1.pdf";

            JasperCompileManager.compileReportToFile(jrxml2, jasper2);

            Map<String, Object> params2a = new HashMap<>();
            params2a.put("P_ID_VEHICULO", 1L);
            params2a.put("P_IMG_DIR", imgDir);
            JasperPrint jp2a = JasperFillManager.fillReport(jasper2, params2a, conn);
            JasperExportManager.exportReportToPdfFile(jp2a, pdf2a);
            renderPagePng(jp2a, capDir + File.separator + "autorent-10-pdf-reporte2-vehiculo1.png");

            // 3. Reporte Historial por Vehiculo — ID 3 (Kia Picanto)
            String pdf2b = outDir + File.separator + "Reporte_Historial_Vehiculo_3.pdf";
            Map<String, Object> params2b = new HashMap<>();
            params2b.put("P_ID_VEHICULO", 3L);
            params2b.put("P_IMG_DIR", imgDir);
            JasperPrint jp2b = JasperFillManager.fillReport(jasper2, params2b, conn);
            JasperExportManager.exportReportToPdfFile(jp2b, pdf2b);
            renderPagePng(jp2b, capDir + File.separator + "autorent-11-pdf-reporte2-vehiculo3.png");
        }
    }
}
