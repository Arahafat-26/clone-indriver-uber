package com.carlos.apirest.utils;

import com.carlos.apirest.models.User;
import io.jsonwebtoken.Claims;
import io.jsonwebtoken.Jwts;
import io.jsonwebtoken.security.Keys;
import org.springframework.security.core.userdetails.UserDetails;
import org.springframework.stereotype.Component;

import javax.crypto.SecretKey;
import java.nio.charset.StandardCharsets;
import java.security.Key;
import java.util.Date;

@Component
public class JwtUtil {

    private final SecretKey key = Keys.hmacShaKeyFor(
            "Dyu3d2z99AJkVqnhTHyfQ8Wi8yf4SPqXivYJUiGUxtE"
                    .getBytes(StandardCharsets.UTF_8)
    );

    private Claims getclaims(String token) {
        return Jwts.parser()
                .verifyWith(key)
                .build()
                .parseSignedClaims(token)
                .getPayload();
    };

    public String extractUsername(String token) {
        return getclaims(token).getSubject();
    }

    private boolean isTokenExpired(String token) {
        return getclaims(token).getExpiration().before(new Date());
    }

    public boolean isTokenValid(String token, UserDetails userDetails) {
        String username = extractUsername(token);
        return username.equals(userDetails.getUsername()) && !isTokenExpired(token);
    }

    public String generateToken(User user) {
        long expirationMillis = 1000 * 60 * 60 * 24;//24 hora
        Date now =  new Date();
        Date expiry = new Date(now.getTime() + expirationMillis);
        return Jwts.builder()
                .subject(user.getEmail())
                .issuedAt(now)
                .expiration(expiry)
                .signWith(key)
                .compact();
    }
}
