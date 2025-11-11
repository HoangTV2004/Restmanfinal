package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import jakarta.servlet.http.HttpSession;
import model.Food;


public class FoodDAO extends DAO {
	public List<Food> getFood() throws ClassNotFoundException, SQLException{
		List<Food> listfoods = new ArrayList<>();
		connect();
		String sql = "select * from tblFood";
		PreparedStatement preparedstatement = conn.prepareStatement(sql);
		System.out.println(preparedstatement);
		ResultSet rs = preparedstatement.executeQuery();
		while(rs.next()) {
			Food food = new Food();
			food.setId(rs.getString("id"));
			food.setName(rs.getString("name"));
			food.setDescription(rs.getString("description"));
			food.setType(rs.getString("type"));
			food.setPrice(rs.getInt("price"));
			listfoods.add(food);
			//System.out.println(food);
		}
		System.out.println("lay food tu csdl");
		rs.close();
		disconnect();
		return listfoods;
	}
	public List<Food> searchFood(String name, String type) throws ClassNotFoundException, SQLException{
		List<Food> listfoods = new ArrayList<>();
		connect();
		String sql = "SELECT * FROM restman.tblfood WHERE name LIKE CONCAT('%','"+name+"','%') AND ('"+type+"' = '' OR type = '"+type+"')";
		PreparedStatement preparedstatement = conn.prepareStatement(sql);
		System.out.println(preparedstatement);
		ResultSet rs = preparedstatement.executeQuery();
		while(rs.next()) {
			Food food = new Food();
			food.setId(rs.getString("id"));
			food.setName(rs.getString("name"));
			food.setDescription(rs.getString("description"));
			food.setType(rs.getString("type"));
			food.setPrice(rs.getInt("price"));
			listfoods.add(food);
			//System.out.println(food);
		}
		rs.close();
		disconnect();
		return listfoods;
	}
	//Remove Detail
//	public Food getDetailFood(String id) throws ClassNotFoundException, SQLException {
//		Food food = new Food();
//		connect();
//		String sql = "SELECT * FROM restman.tblfood WHERE id LIKE '"+id+"'";
//		PreparedStatement preparedstatement = conn.prepareStatement(sql);
//		System.out.println(preparedstatement);
//		ResultSet rs = preparedstatement.executeQuery();
//		while(rs.next()) {
//			food.setId(rs.getString("id"));
//			food.setName(rs.getString("name"));
//			food.setType(rs.getString("type"));
//			food.setDescription(rs.getString("description"));
//			food.setPrice(rs.getDouble("price"));
//		}
//		rs.close();
//		disconnect();
//		return food;
//	}
	public boolean saveFood(Connection conn1, String comboID, Food food, int amount) throws NumberFormatException, SQLException, ClassNotFoundException {
		//connect();
	
		String sql = "SELECT MAX(id)  FROM restman.tblcombodetail;";
		PreparedStatement preparedstatement = conn1.prepareStatement(sql);
		//System.out.println(preparedstatement);
		ResultSet rs = preparedstatement.executeQuery();
//		System.out.print("ComboDetailID: ");
//		System.out.println("rs.next(): "+rs.next());
		int id = 0;
		if(rs.next()) {
			String maxID =rs.getString("MAX(id)");
			if(maxID!=null) {
				id = Integer.parseInt(maxID)+1;
			} else {
				id = 1; 
			}
		}
		
		//System.out.println(comboID+";"+id);
		
		String foodID = food.getId();
		sql = "INSERT INTO restman.tblcombodetail (id, tblComboID, tblFoodID, amount) VALUES ('%d', '%s', '%s', '%d')".formatted(id,comboID,foodID,amount);
		preparedstatement = conn1.prepareStatement(sql);
		//System.out.println(preparedstatement);
		int result = preparedstatement.executeUpdate();
		if(result==1) {
			//System.out.println("td");
		}
		rs.close();
		//disconnect();
		return true;
	}
	
}
