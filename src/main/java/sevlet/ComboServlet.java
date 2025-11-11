package sevlet;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import model.Combo;
import model.ComboDetail;
import model.Food;

import java.io.IOException;
import java.sql.Connection;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import dao.ComboDAO;
import dao.DAO;
import dao.FoodDAO;

/**
 * Servlet implementation class ComboServlet
 */
@WebServlet("/combo")
public class ComboServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       

	public void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		ComboDAO comboDAO = new ComboDAO();
		HttpSession session = request.getSession();
		session.removeAttribute("listselectedfoods");

		// TODO Auto-generated method stub
		//response.getWriter().append("Served at: ").append(request.getContextPath());
		try {
			List<Combo> combos = comboDAO.getListCombo();
			request.setAttribute("combos", combos);
			request.getRequestDispatcher("/managementStaff/ComboManagementView.jsp").forward(request, response);
		} catch (ClassNotFoundException e) {
			e.printStackTrace();
		} catch (SQLException e) {
			e.printStackTrace();
		}
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
		ComboDAO comboDAO = new ComboDAO();
        try (Connection conn = DAO.getConnection()) {
        	conn.setAutoCommit(false);
        	try {
	            // Lấy thông tin combo
	            String name = request.getParameter("comboName");
	            String description = request.getParameter("description");
	            double totalPrice = Double.parseDouble(request.getParameter("price"));
	
	            
	            // Tạo combo
	            Combo combo = new Combo();
	            combo.setName(name);
	            combo.setDescription(description);
	            combo.setTotalPrice(totalPrice);
	
	            // Lưu combo vào DB
	            String comboID = comboDAO.saveCombo(conn,combo);
	            
	            
	         // Lấy danh sách món ăn được chọn
	            String[] foodIDs = request.getParameterValues("id[]");
	            String[] amounts = request.getParameterValues("amount[]");
	
	            if (foodIDs != null && amounts != null) {
	                for (int i = 0; i < foodIDs.length; i++) {
	                    Food food = new Food();
	                    food.setId(foodIDs[i]);
	                    int amount = Integer.parseInt(amounts[i]);
	                    FoodDAO foodDAO = new FoodDAO();
	                    if(foodDAO.saveFood(conn,comboID, food, amount)) {
	                    	System.out.println("Saved "+food+" successfully");
	                    }
	                    
	                }
	            } else {
	            	conn.rollback();
	            	response.sendRedirect(request.getContextPath() + "/managementStaff/AddNewComboView.jsp?msg=noFood");
	            	return;
	            }
	            
	            //combo.setListComboDetail(comboDetails.toArray(new ComboDetail[0]));
	            conn.commit();
	
	            // Quay lại trang quản lý combo
	            HttpSession session = request.getSession();
	    		session.removeAttribute("listselectedfoods");
	            response.sendRedirect(request.getContextPath() + "/managementStaff/AddNewComboView.jsp?msg=success");
	        } catch (Exception e) {
	            e.printStackTrace();
	            conn.rollback();
	            HttpSession session = request.getSession();
	    		session.removeAttribute("listselectedfoods");
	            response.sendRedirect(request.getContextPath() + "/managementStaff/AddNewComboView.jsp?msg=failSQL");
	            //response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Lỗi khi tạo combo mới!");
	        } finally {
	        	conn.setAutoCommit(true);
	        }
        } catch (Exception e1) {
			// TODO Auto-generated catch block
			e1.printStackTrace();
			HttpSession session = request.getSession();
			session.removeAttribute("listselectedfoods");
			response.sendRedirect(request.getContextPath() + "/managementStaff/AddNewComboView.jsp?msg=failConnection");
			//response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Lỗi kết nối CSDL!");
		}
    }

}
