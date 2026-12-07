package com.spindash.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.ResponseBody;

import com.spindash.entity.Game;
import com.spindash.services.GameServices;

import jakarta.servlet.http.HttpSession;

@Controller
public class GameController {
	@Autowired
	GameServices gs;

	@GetMapping("/home")
	public String getAll(HttpSession session) {
		session.setAttribute("gameList", gs.getAll());
		return "home";
	}

	@GetMapping("/game/{id}")
	public String get(@PathVariable("id") int id, HttpSession session) {
		Game game = gs.get(id);
		if (game == null) {
			return "redirect:/home";
		}
		session.setAttribute("game", game);
		return "entry";
	}

	@GetMapping("/platform/{platform}")
	public String filter(@PathVariable("platform") String platform, HttpSession session, Model model) {
		session.setAttribute("platGameList", gs.getByPlat(platform));
		session.setAttribute("platform", platform);
		model.addAttribute("activePlatform", platform);
		return "platform";
	}

	@PutMapping("/admin/game")
	@ResponseBody
	public int add(@RequestBody Game g) {
		return gs.addGame(g);
	}

	@DeleteMapping("/admin/{id}")
	@ResponseBody
	public int delete(@PathVariable("id") int id) {
		return gs.remove(gs.get(id));
	}
}
