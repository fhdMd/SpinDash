package com.spindash.controller;

import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;

import org.springframework.beans.factory.annotation.Value;
import org.springframework.http.HttpStatus;
import org.springframework.stereotype.Component;
import org.springframework.web.servlet.HandlerInterceptor;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@Component
public class AdminAuthInterceptor implements HandlerInterceptor {

	@Value("${app.admin.token:}")
	private String adminToken;

	@Override
	public boolean preHandle(HttpServletRequest request, HttpServletResponse response, Object handler)
			throws Exception {
		if (adminToken == null || adminToken.isBlank()) {
			response.sendError(HttpStatus.SERVICE_UNAVAILABLE.value(), "Admin API token is not configured");
			return false;
		}
		String provided = request.getHeader("X-Admin-Token");
		if (provided == null || provided.isBlank()) {
			String authHeader = request.getHeader("Authorization");
			if (authHeader != null && authHeader.startsWith("Bearer ")) {
				provided = authHeader.substring(7);
			}
		}
		if (provided == null || !MessageDigest.isEqual(
				adminToken.getBytes(StandardCharsets.UTF_8),
				provided.getBytes(StandardCharsets.UTF_8))) {
			response.sendError(HttpStatus.UNAUTHORIZED.value(), "Invalid or missing admin token");
			return false;
		}
		return true;
	}
}
