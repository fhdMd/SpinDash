package com.spindash.entity;

import java.time.LocalDateTime;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.Table;

@Entity
@Table(name = "purchase_order")
public class PurchaseOrder {

	@Id
	@GeneratedValue(strategy = GenerationType.IDENTITY)
	@Column(name = "orderid")
	private int orderid;

	@Column(name = "userid", nullable = false)
	private int userid;

	@Column(name = "total", nullable = false)
	private float total;

	@Column(name = "item_count", nullable = false)
	private int itemCount;

	@Column(name = "items_summary", length = 2000)
	private String itemsSummary;

	@Column(name = "created_at", nullable = false)
	private LocalDateTime createdAt;

	public PurchaseOrder() {
	}

	public PurchaseOrder(int userid, float total, int itemCount, String itemsSummary, LocalDateTime createdAt) {
		this.userid = userid;
		this.total = total;
		this.itemCount = itemCount;
		this.itemsSummary = itemsSummary;
		this.createdAt = createdAt;
	}

	public int getOrderid() {
		return orderid;
	}

	public void setOrderid(int orderid) {
		this.orderid = orderid;
	}

	public int getUserid() {
		return userid;
	}

	public void setUserid(int userid) {
		this.userid = userid;
	}

	public float getTotal() {
		return total;
	}

	public void setTotal(float total) {
		this.total = total;
	}

	public int getItemCount() {
		return itemCount;
	}

	public void setItemCount(int itemCount) {
		this.itemCount = itemCount;
	}

	public String getItemsSummary() {
		return itemsSummary;
	}

	public void setItemsSummary(String itemsSummary) {
		this.itemsSummary = itemsSummary;
	}

	public LocalDateTime getCreatedAt() {
		return createdAt;
	}

	public void setCreatedAt(LocalDateTime createdAt) {
		this.createdAt = createdAt;
	}
}
