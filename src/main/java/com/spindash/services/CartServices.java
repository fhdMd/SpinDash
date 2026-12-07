package com.spindash.services;

import java.time.LocalDateTime;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.stream.Collectors;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import com.spindash.entity.Cart;
import com.spindash.entity.Game;
import com.spindash.entity.PurchaseOrder;
import com.spindash.repo.CartRepo;
import com.spindash.repo.GameRepo;
import com.spindash.repo.PurchaseOrderRepo;

@Service
public class CartServices {

	@Autowired
	CartRepo cr;

	@Autowired
	GameRepo gr;

	@Autowired
	PurchaseOrderRepo por;

	public int add(Cart c) {
		if (c == null || cr.existsByGameidAndUserid(c.getGameid(), c.getUserid())) {
			return 0;
		}
		cr.save(c);
		return 1;
	}

	public Cart findById(int id) {
		return cr.findById(id);
	}

	public int remove(Cart c) {
		if (c == null) {
			return 0;
		}
		cr.delete(c);
		return 1;
	}

	public int removeByGameAndUser(int gameId, int userId) {
		List<Cart> items = cr.findByGameidAndUserid(gameId, userId);
		if (items.isEmpty()) {
			return 0;
		}
		cr.deleteAll(items);
		return items.size();
	}

	public List<Game> getAll(int userId) {
		List<Integer> gameIds = cr.findByUserid(userId).stream()
				.map(Cart::getGameid)
				.distinct()
				.toList();
		return gr.findAllById(gameIds);
	}

	public Map<Integer, Boolean> getStatusMap(int userId) {
		Map<Integer, Boolean> map = new HashMap<>();
		for (Cart c : cr.findByUserid(userId)) {
			map.put(c.getGameid(), true);
		}
		return map;
	}

	@Transactional
	public PurchaseOrder checkout(int userId) {
		List<Game> games = getAll(userId);
		if (games.isEmpty()) {
			return null;
		}
		float total = 0f;
		for (Game g : games) {
			total += g.getPrice();
		}
		String summary = games.stream()
				.map(Game::getTitle)
				.collect(Collectors.joining(", "));
		if (summary.length() > 2000) {
			summary = summary.substring(0, 1997) + "...";
		}
		PurchaseOrder order = por.save(
				new PurchaseOrder(userId, total, games.size(), summary, LocalDateTime.now()));
		cr.deleteByUserid(userId);
		return order;
	}

	public List<PurchaseOrder> getOrders(int userId) {
		return por.findByUseridOrderByCreatedAtDesc(userId);
	}
}
