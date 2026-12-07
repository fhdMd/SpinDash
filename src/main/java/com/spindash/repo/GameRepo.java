package com.spindash.repo;

import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;

import com.spindash.entity.Game;

public interface GameRepo extends JpaRepository<Game, Integer> {
	Game findById(int id);

	List<Game> findByPlatform(String platform);

	@Query("SELECT DISTINCT g.platform FROM Game g WHERE g.platform IS NOT NULL ORDER BY g.platform")
	List<String> findDistinctPlatforms();
}
