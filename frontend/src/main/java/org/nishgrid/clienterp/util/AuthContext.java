package org.nishgrid.clienterp.util;

public class AuthContext {

    private static String jwtToken;
    private static Integer clientId;

    public static String getJwtToken() {
        return jwtToken;
    }

    public static void setJwtToken(String jwtToken) {
        AuthContext.jwtToken = jwtToken;
    }

    public static Integer getClientId() {
        return clientId;
    }

    public static void setClientId(Integer clientId) {
        AuthContext.clientId = clientId;
    }

    public static boolean isAuthenticated() {
        return jwtToken != null && !jwtToken.isBlank() && clientId != null;
    }

    public static void clear() {
        jwtToken = null;
        clientId = null;
    }
}