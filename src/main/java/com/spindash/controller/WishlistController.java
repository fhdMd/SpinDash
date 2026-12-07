package com.spindash.controller;

import java.util.Map;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;

import com.spindash.entity.User;
import com.spindash.entity.Wishlist;
import com.spindash.services.WishlistServices;

import jakarta.servlet.http.HttpSession;

@Controller
public class WishlistController {

	@Autowired
	WishlistServices ws;

	@GetMapping("/wadd/{id}")
	public String add(@PathVariable int id, HttpSession session) {
		User user = SessionHelper.getLoggedInUser(session);
		if (user == null) {
			return "redirect:/login.jsp";
		}
		ws.add(new Wishlist(id, user.getUserId()));
		Map<Integer, Boolean> wishlistMap = SessionHelper.getOrInitStatusMap(session, "wishlistMap");
		wishlistMap.put(id, true);
		return "redirect:/game/" + id;
	}

	@GetMapping("/wremove/{id}")
	public String remove(@PathVariable int id, HttpSession session) {
		User user = SessionHelper.getLoggedInUser(session);
		if (user == null) {
			return "redirect:/login.jsp";
		}
		ws.removeByGameAndUser(id, user.getUserId());
		Map<Integer, Boolean> wishlistMap = SessionHelper.getOrInitStatusMap(session, "wishlistMap");
		wishlistMap.put(id, false);
		return "redirect:/game/" + id;
	}

	@GetMapping("/wishlist")
	public String getAll(HttpSession session) {
		User user = SessionHelper.getLoggedInUser(session);
		if (user == null) {
			return "redirect:/login.jsp";
		}
		session.setAttribute("wishlist", ws.getAll(user.getUserId()));
		return "wishlist";
	}
}
