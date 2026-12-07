package com.spindash.controller;

import java.util.HashMap;
import java.util.Map;

import com.spindash.entity.User;

import jakarta.servlet.http.HttpSession;

final class SessionHelper {

	private SessionHelper() {
	}

	static User getLoggedInUser(HttpSession session) {
		Object attr = session.getAttribute("user");
		return (attr instanceof User u) ? u : null;
	}

	@SuppressWarnings("unchecked")
	static Map<Integer, Boolean> getOrInitStatusMap(HttpSession session, String attributeName) {
		Object attr = session.getAttribute(attributeName);
		if (attr instanceof Map<?, ?> existing) {
			return (Map<Integer, Boolean>) existing;
		}
		Map<Integer, Boolean> map = new HashMap<>();
		session.setAttribute(attributeName, map);
		return map;
	}
}
