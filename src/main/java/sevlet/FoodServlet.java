package sevlet;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import model.Food;

import java.io.IOException;
import java.sql.SQLException;
import java.util.List;

import dao.FoodDAO;

/**
 * Servlet implementation class FoodServlet
 */
@WebServlet("/fooddetail")
public class FoodServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
    
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		String id = request.getParameter("id");
		String name = request.getParameter("name");
		String type = request.getParameter("type");
		String description = request.getParameter("description");
		double price = Double.parseDouble(request.getParameter("price"));
		//Food food = foodDAO.getDetailFood(id);
		Food food = new Food(id,name,type,description,price);
		request.setAttribute("food", food);
		request.getRequestDispatcher("/customer/DetailView.jsp").forward(request, response);
	}
	
//	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
//		FoodDAO foodDAO = new FoodDAO();
//		// TODO Auto-generated method stub
//		//response.getWriter().append("Served at: ").append(request.getContextPath());
//		try {
//			String id = request.getParameter("id");
//			Food food = foodDAO.getDetailFood(id);
//			request.setAttribute("food", food);
//			request.getRequestDispatcher("/customer/DetailView.jsp").forward(request, response);
//		} catch (ClassNotFoundException e) {
//			e.printStackTrace();
//		} catch (SQLException e) {
//			e.printStackTrace();
//		}
//	}

}
