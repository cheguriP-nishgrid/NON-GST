package org.nishgrid.clienterp.security;

import io.jsonwebtoken.Claims;
import jakarta.servlet.FilterChain;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Component;
import org.springframework.web.filter.OncePerRequestFilter;

import java.io.IOException;

@Component
@RequiredArgsConstructor
public class JwtRequestFilter extends OncePerRequestFilter {

    private final JwtTokenUtil jwtTokenUtil;

    public static final ThreadLocal<Integer> CLIENT_ID_CONTEXT = new ThreadLocal<>();

    @Override
    protected void doFilterInternal(HttpServletRequest request, HttpServletResponse response, FilterChain chain)
            throws ServletException, IOException {

        final String authorizationHeader = request.getHeader("Authorization");

        String jwt = null;
        Integer clientId = null;
        String email = null;

        // 1. Check Authorization header (Standard)
        if (authorizationHeader != null && authorizationHeader.startsWith("Bearer ")) {
            jwt = authorizationHeader.substring(7);
        } else {
            // 2. CRITICAL FIX: Check 'token' query parameter (used for browser downloads)
            jwt = request.getParameter("token");
        }

        if (jwt != null) {
            try {
                // 3. Extract claims only if a token was found (either in header or query)
                email = jwtTokenUtil.extractClaim(jwt, Claims::getSubject);
            } catch (Exception e) {
                logger.warn("JWT validation failed: " + e.getMessage());
                // Set jwt to null if validation fails, preventing unauthorized context population
                jwt = null;
            }
        }

        // 4. Populate context if email was successfully extracted and token is not expired
        if (email != null && jwt != null && !jwtTokenUtil.isTokenExpired(jwt)) {
            try {
                clientId = jwtTokenUtil.extractClientId(jwt);
                if (clientId != null) {
                    CLIENT_ID_CONTEXT.set(clientId);
                }
            } catch (Exception e) {
                logger.error("Could not extract Client ID from JWT", e);
            }
        }

        try {
            chain.doFilter(request, response);
        } finally {
            // Clean up the ThreadLocal
            CLIENT_ID_CONTEXT.remove();
        }
    }
}