public class DbConfig {

    public static String getUrl() {
        return "jdbc:sqlite:src/main/resources/db/test.db";
        /* 
        String envUrl = System.getenv("DB_URL"); //fragt das OS nach der Umgebungsvariable DB_URL
        if (envUrl != null && !envUrl.isBlank()) {
            return envUrl.trim(); //gibt url ohne leerzeichen zurück (variable wurde gesetz, docker/arbeits-pc)
        }
        return "jdbc:sqlite:db/test.db"; //DB_URL hat keinen Inhalt oder wurde nicht gesetzt (home-pc)
         */
    }
}