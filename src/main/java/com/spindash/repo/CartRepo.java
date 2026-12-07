package com.spindash.repo;

import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;

import com.spindash.entity.Cart;

public interface CartRepo extends JpaRepository<Cart, Integer> {
	Cart findById(int id);

	List<Cart> findByUserid(int userid);

	List<Cart> findByGameidAndUserid(int gameid, int userid);

	boolean existsByGameidAndUserid(int gameid, int userid);

	void deleteByUserid(int userid);
}
