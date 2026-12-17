/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package fitur;

import jakarta.servlet.http.HttpSession;

/**
 *
 * @author msi GF63
 */
public final class Roles {

    private Roles() {
    }

    public static boolean hasRole(HttpSession session, String... allowed) {
        if (session == null) {
            return false;
        }
        Object r = session.getAttribute(LoginServlet.ATTR_ROLE);
        if (r == null) {
            return false;
        }
        String role = r.toString().trim();
        if ("ADMIN".equalsIgnoreCase(role)) {
            return true;
        }
        for (String a : allowed) {
            if (a.equalsIgnoreCase(role)) {
                return true;
            }
        }
        return false;
    }
}
