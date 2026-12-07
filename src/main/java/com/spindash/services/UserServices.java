package com.spindash.services;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;
import org.springframework.stereotype.Service;

import com.spindash.entity.User;
import com.spindash.repo.UserRepo;

@Service
public class UserServices {

	@Autowired
	UserRepo ur;

	private final BCryptPasswordEncoder passwordEncoder = new BCryptPasswordEncoder();

	public int add(User u) {
		u.setPassword(passwordEncoder.encode(u.getPassword()));
		ur.save(u);
		return 1;
	}

	public User find(String email) {
		return ur.findByEmail(email);
	}

	public User authenticate(String email, String rawPassword) {
		if (email == null || rawPassword == null) {
			return null;
		}
		User u = ur.findByEmail(email);
		if (u != null && passwordEncoder.matches(rawPassword, u.getPassword())) {
			return u;
		}
		return null;
	}
}
