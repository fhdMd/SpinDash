package com.spindash.repo;

import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;

import com.spindash.entity.Wishlist;

public interface WishlistRepo extends JpaRepository<Wishlist, Integer> {
	Wishlist findById(int id);

	List<Wishlist> findByUserid(int userid);

	List<Wishlist> findByGameidAndUserid(int gameid, int userid);

	boolean existsByGameidAndUserid(int gameid, int userid);
}
