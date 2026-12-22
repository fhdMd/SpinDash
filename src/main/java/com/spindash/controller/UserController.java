package com.spindash.controller;

import java.util.Locale;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.dao.DataIntegrityViolationException;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.spindash.entity.User;
import com.spindash.services.CartServices;
import com.spindash.services.UserServices;
import com.spindash.services.WishlistServices;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpSession;

@Controller
public class UserController {

	@Autowired
	UserServices us;

	@Autowired
	CartServices cs;

	@Autowired
	WishlistServices ws;

	@GetMapping("/")
	public String root() {
		return "index";
	}

	@GetMapping("/index")
	public String checkItOut(HttpSession session) {
		session.removeAttribute("user");
		return "redirect:/home";
	}

	@PostMapping("/signup")
	public String addUser(
			@RequestParam String username,
			@RequestParam String email,
			@RequestParam String password,
			@RequestParam String address,
			@RequestParam(required = false) Long phonenumber,
			@RequestParam String cpassword,
			HttpServletRequest request,
			HttpSession session) {
		String normalizedEmail = email.trim().toLowerCase(Locale.ROOT);
		if (!cpassword.equals(password) || username.isBlank() || normalizedEmail.isBlank() || password.isBlank()) {
			return "redirect:/signup.jsp?error=invalid";
		}
		if (us.find(normalizedEmail) != null) {
			return "redirect:/signup.jsp?error=exists";
		}
		User u = new User(username.trim(), normalizedEmail, password, address, phonenumber);
		try {
			us.add(u);
		} catch (DataIntegrityViolationException ex) {
			return "redirect:/signup.jsp?error=exists";
		}
		request.changeSessionId(); // prevents session fixation
		session.setAttribute("user", u);
		session.setAttribute("wishlistMap", ws.getStatusMap(u.getUserId()));
		session.setAttribute("cartMap", cs.getStatusMap(u.getUserId()));
		return "redirect:/home";
	}

	@PostMapping("/login")
	public String find(
			@RequestParam String email,
			@RequestParam String password,
			HttpServletRequest request,
			HttpSession session) {
		String normalizedEmail = email.trim().toLowerCase(Locale.ROOT);
		User u = us.authenticate(normalizedEmail, password);
		if (u != null) {
			request.changeSessionId(); // prevents session fixation
			session.setAttribute("user", u);
			session.setAttribute("wishlistMap", ws.getStatusMap(u.getUserId()));
			session.setAttribute("cartMap", cs.getStatusMap(u.getUserId()));
			return "redirect:/home";
		}
		session.removeAttribute("user");
		return "redirect:/login.jsp?error=invalid";
	}

	@GetMapping("/logout")
	public String logOut(HttpSession session) {
		session.invalidate();
		return "redirect:/home";
	}
}
