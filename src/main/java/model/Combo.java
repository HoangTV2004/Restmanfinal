package model;

import java.util.List;

public class Combo {
	private String id;
	private String name;
	private String description;
	private double totalPrice;
	private List<ComboDetail> listComboDetail;
	
	public Combo() {
		
	}
	
	public Combo(String id, String name, String description, double totalPrice, List<ComboDetail> listComboDetail) {
		this.id = id;
		this.name = name;
		this.description = description;
		this.totalPrice = totalPrice;
		this.listComboDetail = listComboDetail;
	}

	public String getId() {
		return id;
	}
	public void setId(String id) {
		this.id = id;
	}
	public String getName() {
		return name;
	}
	public void setName(String name) {
		this.name = name;
	}
	public String getDescription() {
		return description;
	}
	public void setDescription(String description) {
		this.description = description;
	}
	public double getTotalPrice() {
		return totalPrice;
	}
	public void setTotalPrice(double totalPrice) {
		this.totalPrice = totalPrice;
	}
	public List<ComboDetail> getListComboDetail() {
		return listComboDetail;
	}
	public void setListComboDetail(List<ComboDetail> listComboDetail) {
		this.listComboDetail = listComboDetail;
	}
}
