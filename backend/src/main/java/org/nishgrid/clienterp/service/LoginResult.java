package org.nishgrid.clienterp.service;

import lombok.AllArgsConstructor;
import lombok.Getter;

@Getter
@AllArgsConstructor
public class LoginResult {
    private final boolean success;
    private final String role;
    private final String message;

    private final String jwtToken;
    private final Integer clientId;

    public LoginResult(boolean success, String role, String message) {
        this(success, role, message, null, null);
    }
}