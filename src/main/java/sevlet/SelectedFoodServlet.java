package sevlet;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import model.Food;

import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

/**
 * Servlet implementation class SelectedFoodServlet
 */
@WebServlet("/selectedfood")
public class SelectedFoodServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    

	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		HttpSession session = request.getSession();
		List<Food> list = (List<Food>) session.getAttribute("listselectedfoods");
		request.setAttribute("listselectedfoods", list);
		request.getRequestDispatcher("/managementStaff/AddNewComboView.jsp").forward(request, response);
	}

	
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		String id = request.getParameter("id");
		String name = request.getParameter("name");
		String type = request.getParameter("type");
		double price = Double.parseDouble(request.getParameter("price"));
		String description = request.getParameter("description");
		Food food = new Food(id,name,type,description,price);
		System.out.println(food);
		HttpSession session = request.getSession();
		List<Food> listSelectedFood = (List<Food>) session.getAttribute("listselectedfoods");

		if (listSelectedFood == null) {
		    listSelectedFood = new ArrayList<>();
		}

		boolean exists = listSelectedFood.stream()
	            .anyMatch(f -> f.getId().equalsIgnoreCase(food.getId()));
	    if (!exists) {
	        listSelectedFood.add(food);
	    }
		listSelectedFood.sort((a,b)->a.getId().compareToIgnoreCase(b.getId()));
		session.setAttribute("listselectedfoods", listSelectedFood);

		response.sendRedirect(request.getContextPath() + "/selectedfood");
	}

}
