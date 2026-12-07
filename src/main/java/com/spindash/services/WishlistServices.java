package com.spindash.services;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.spindash.entity.Game;
import com.spindash.entity.Wishlist;
import com.spindash.repo.GameRepo;
import com.spindash.repo.WishlistRepo;

@Service
public class WishlistServices {

	@Autowired
	WishlistRepo wr;

	@Autowired
	GameRepo gr;

	public int add(Wishlist w) {
		if (w == null || wr.existsByGameidAndUserid(w.getGameid(), w.getUserid())) {
			return 0;
		}
		wr.save(w);
		return 1;
	}

	public Wishlist findById(int id) {
		return wr.findById(id);
	}

	public int remove(Wishlist w) {
		if (w == null) {
			return 0;
		}
		wr.delete(w);
		return 1;
	}

	public int removeByGameAndUser(int gameId, int userId) {
		List<Wishlist> items = wr.findByGameidAndUserid(gameId, userId);
		if (items.isEmpty()) {
			return 0;
		}
		wr.deleteAll(items);
		return items.size();
	}

	public List<Game> getAll(int userId) {
		List<Integer> gameIds = wr.findByUserid(userId).stream()
				.map(Wishlist::getGameid)
				.distinct()
				.toList();
		return gr.findAllById(gameIds);
	}

	public Map<Integer, Boolean> getStatusMap(int userId) {
		Map<Integer, Boolean> map = new HashMap<>();
		for (Wishlist w : wr.findByUserid(userId)) {
			map.put(w.getGameid(), true);
		}
		return map;
	}
}
