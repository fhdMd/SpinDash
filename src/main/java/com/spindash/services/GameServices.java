package com.spindash.services;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.spindash.entity.Game;
import com.spindash.repo.GameRepo;

@Service
public class GameServices {
	@Autowired
	GameRepo gr;

	public List<Game> getAll() {
		return gr.findAll();
	}

	public Game get(int id) {
		return gr.findById(id);
	}

	public int addGame(Game g) {
		if (g == null) {
			return 0;
		}
		gr.save(g);
		return 1;
	}

	public int remove(Game game) {
		if (game == null) {
			return 0;
		}
		gr.delete(game);
		return 1;
	}

	public List<Game> getByPlat(String platform) {
		return gr.findByPlatform(platform);
	}

	public List<String> getPlatforms() {
		return gr.findDistinctPlatforms();
	}
}
