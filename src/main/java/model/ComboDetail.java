package model;

public class ComboDetail {
	private int id;
	private Food food;
	private int amount;
	public ComboDetail() {
		
	}
	
	public ComboDetail(Food food, int amount) {
		this.food = food;
		this.amount = amount;
	}

	public int getId() {
		return id;
	}
	public void setId(int id) {
		this.id = id;
	}
	public Food getFood() {
		return food;
	}
	public void setFood(Food food) {
		this.food = food;
	}
	public int getAmount() {
		return amount;
	}
	public void setAmount(int amount) {
		this.amount = amount;
	}
	
}
