package fitur;

/** Replacement for JSTL's <c:out>: HTML-escapes a value for safe output in JSPs. */
public final class Html {

    private Html() {
    }

    public static String esc(Object value) {
        if (value == null) {
            return "";
        }
        String s = value.toString();
        StringBuilder sb = new StringBuilder(s.length() + 16);
        for (int i = 0; i < s.length(); i++) {
            char c = s.charAt(i);
            switch (c) {
                case '<': sb.append("&lt;"); break;
                case '>': sb.append("&gt;"); break;
                case '&': sb.append("&amp;"); break;
                case '"': sb.append("&#034;"); break;
                case '\'': sb.append("&#039;"); break;
                default: sb.append(c);
            }
        }
        return sb.toString();
    }

    /** Formats a number like 8.000.000,00 (Indonesian style). */
    public static String money(double value) {
        return String.format(java.util.Locale.forLanguageTag("id-ID"), "%,.2f", value);
    }

    /** Display label for a role constant such as FREELANCE_DEVELOPER. */
    public static String roleLabel(String role) {
        if (role == null) {
            return "";
        }
        switch (role) {
            case "ACCOUNTANT": return "Akuntan";
            case "PROJECT_MANAGER": return "Project Manager";
            case "DEVELOPER": return "Developer";
            case "FREELANCE_DEVELOPER": return "Freelance Developer";
            case "FREELANCE_PROJECT_MANAGER": return "Freelance Project Manager";
            default: return role;
        }
    }
}
