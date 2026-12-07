package com.spindash.controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.ControllerAdvice;
import org.springframework.web.bind.annotation.ModelAttribute;

import com.spindash.services.GameServices;

@ControllerAdvice
public class PlatformModelAdvice {

	@Autowired
	GameServices gameServices;

	@ModelAttribute("platforms")
	public List<String> platforms() {
		return gameServices.getPlatforms();
	}
}
