package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import model.Combo;
import model.ComboDetail;
import model.Food;

public class ComboDAO extends DAO {
	public List<Combo> getListCombo() throws ClassNotFoundException, SQLException{
		List<Combo> listcombos = new ArrayList<>();
		connect();
		String sql = "SELECT * FROM restman.tblcombo;";
		PreparedStatement preparedstatement = conn.prepareStatement(sql);
		//System.out.println(preparedstatement);
		ResultSet rs = preparedstatement.executeQuery();
		while(rs.next()) {
			Combo combo = new Combo();
			combo.setId(rs.getString("id"));
			combo.setName(rs.getString("name"));
			combo.setDescription(rs.getString("description"));
			combo.setTotalPrice(rs.getInt("totalPrice"));
			sql = "SELECT \r\n"
					+ "    f.name AS food_name,\r\n"
					+ "    f.price AS food_price,\r\n"
					+ "    cd.amount AS quantity\r\n"
					+ "FROM restman.tblcombodetail cd\r\n"
					+ "JOIN restman.tblfood f\r\n"
					+ "    ON cd.tblFoodID = f.id\r\n"
					+ "WHERE cd.tblComboID = '%s';".formatted(combo.getId());
			preparedstatement = conn.prepareStatement(sql);
			//System.out.println(preparedstatement);
			ResultSet rsfood = preparedstatement.executeQuery();
			List<ComboDetail> combodetails = new ArrayList<>();
			while(rsfood.next()) {
				Food food = new Food();
				food.setName(rsfood.getString("food_name"));
				food.setPrice(rsfood.getDouble("food_price"));
				ComboDetail cd = new ComboDetail(food,rsfood.getInt("quantity"));
				combodetails.add(cd);
			}
			combo.setListComboDetail(combodetails);
			listcombos.add(combo);
			System.out.println(combo);
		}
		rs.close();
		disconnect();
		return listcombos;
	}
	public String saveCombo(Connection conn1,Combo cb) throws ClassNotFoundException, SQLException {
		connect();
		
		String sql = "SELECT id FROM restman.tblcombo ORDER BY CAST(SUBSTR(id, 2) AS UNSIGNED) DESC LIMIT 1;";
		PreparedStatement preparedstatement = conn1.prepareStatement(sql);
		System.out.println(preparedstatement);
		ResultSet rs = preparedstatement.executeQuery();
		String comboID;
		System.out.print("ComboID: ");
		if (rs.next()) {
		    comboID = "C" + String.format("%03d", Integer.parseInt(rs.getString("id").substring(1)) + 1);
		} else {
		    comboID = "C001"; 
		}
		System.out.println(comboID);
		
		String name = cb.getName();
		String description = cb.getDescription();
		double totalPrice = cb.getTotalPrice();
		sql = "INSERT INTO restman.tblcombo (id, name, description, totalPrice) VALUES ('%s', '%s', '%s', '%f')".formatted(comboID,name,description,totalPrice);
		preparedstatement = conn1.prepareStatement(sql);
		System.out.println(preparedstatement);
		int result = preparedstatement.executeUpdate();
		if(result==1) {
			System.out.println("tt");
		}
		rs.close();
		disconnect();
		return comboID;
	}
}
