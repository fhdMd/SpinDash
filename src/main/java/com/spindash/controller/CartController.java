package com.spindash.controller;

import java.util.HashMap;
import java.util.Map;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;

import com.spindash.entity.Cart;
import com.spindash.entity.PurchaseOrder;
import com.spindash.entity.User;
import com.spindash.services.CartServices;

import jakarta.servlet.http.HttpSession;

@Controller
public class CartController {

	@Autowired
	CartServices cs;

	@GetMapping("/cadd/{id}")
	public String add(@PathVariable int id, HttpSession session) {
		User user = SessionHelper.getLoggedInUser(session);
		if (user == null) {
			return "redirect:/login.jsp";
		}
		cs.add(new Cart(id, user.getUserId()));
		Map<Integer, Boolean> cartMap = SessionHelper.getOrInitStatusMap(session, "cartMap");
		cartMap.put(id, true);
		return "redirect:/game/" + id;
	}

	@GetMapping("/cremove/{id}")
	public String remove(@PathVariable int id, HttpSession session) {
		User user = SessionHelper.getLoggedInUser(session);
		if (user == null) {
			return "redirect:/login.jsp";
		}
		cs.removeByGameAndUser(id, user.getUserId());
		Map<Integer, Boolean> cartMap = SessionHelper.getOrInitStatusMap(session, "cartMap");
		cartMap.put(id, false);
		return "redirect:/game/" + id;
	}

	@GetMapping("/cart")
	public String getAll(HttpSession session) {
		User user = SessionHelper.getLoggedInUser(session);
		if (user == null) {
			return "redirect:/login.jsp";
		}
		session.setAttribute("cartList", cs.getAll(user.getUserId()));
		return "cart";
	}

	@PostMapping("/checkout")
	public String checkout(HttpSession session) {
		User user = SessionHelper.getLoggedInUser(session);
		if (user == null) {
			return "redirect:/login.jsp";
		}
		PurchaseOrder order = cs.checkout(user.getUserId());
		if (order == null) {
			return "redirect:/cart";
		}
		session.setAttribute("cartMap", new HashMap<Integer, Boolean>());
		session.removeAttribute("cartList");
		return "redirect:/orders?placed=true";
	}

	@GetMapping("/orders")
	public String orders(HttpSession session) {
		User user = SessionHelper.getLoggedInUser(session);
		if (user == null) {
			return "redirect:/login.jsp";
		}
		session.setAttribute("orderList", cs.getOrders(user.getUserId()));
		return "orders";
	}
}
