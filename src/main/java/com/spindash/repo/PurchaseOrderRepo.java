package com.spindash.repo;

import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;

import com.spindash.entity.PurchaseOrder;

public interface PurchaseOrderRepo extends JpaRepository<PurchaseOrder, Integer> {
	List<PurchaseOrder> findByUseridOrderByCreatedAtDesc(int userid);
}
