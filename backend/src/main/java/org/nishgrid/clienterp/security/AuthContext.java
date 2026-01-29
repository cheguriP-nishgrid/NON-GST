package org.nishgrid.clienterp.security;


import org.nishgrid.clienterp.exception.AuthException;

public class AuthContext {

    public static Integer getCurrentClientId() {
        Integer clientId = JwtRequestFilter.CLIENT_ID_CONTEXT.get();
        if (clientId == null) {
            throw new AuthException("Access Denied: No Client ID found in security context.");
        }
        return clientId;
    }
}