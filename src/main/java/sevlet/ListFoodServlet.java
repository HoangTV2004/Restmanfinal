package sevlet;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import model.Food;

import java.io.IOException;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;
import java.util.stream.Collectors;

import dao.FoodDAO;


/**
 * Servlet implementation class ListFoodServlet
 */
@WebServlet("/listfoods")
public class ListFoodServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
	public void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
			String refererPage = request.getHeader("Referer");
			System.out.println(refererPage);
			FoodDAO foodDAO = new FoodDAO();
			List<Food> listfood = new ArrayList<Food>();
			HttpSession session = (HttpSession) request.getSession();
			String role = (String)session.getAttribute("role");
			System.out.println((String)session.getAttribute("role"));
			// TODO Auto-generated method stub
			//response.getWriter().append("Served at: ").append(request.getContextPath());
			try {	
				String name = request.getParameter("name")!=null?request.getParameter("name"):"";
				String type = request.getParameter("type")!=null?request.getParameter("type"):"";
				System.out.println(name);
				if(name == "" && type == "") {
					System.out.println("getList");
					listfood = foodDAO.getFood();
					request.setAttribute("listFoods", listfood);
					if(((String)session.getAttribute("role")).equalsIgnoreCase("customer")) {
						//System.out.println("food");
						request.getRequestDispatcher("/customer/SearchView.jsp").forward(request, response);
					}else {
						List<String> types = listfood.stream().map(Food::getType).distinct().collect(Collectors.toList());
						request.setAttribute("types", types);
		                session.setAttribute("types", types);
						//System.out.println("combo");
						request.getRequestDispatcher("/managementStaff/SearchFoodView.jsp").forward(request, response);
					}
				} else {
					List<Food> result = foodDAO.searchFood(name, type);
			
					request.setAttribute("listFoods", result);
					System.out.println(request.getParameter("role"));
					if(((String)session.getAttribute("role")).equalsIgnoreCase("customer")) {
						//System.out.println("food");
						request.getRequestDispatcher("/customer/SearchView.jsp").forward(request, response);
					}else {
						//System.out.println("combo");
						List<String> types = (List<String>) session.getAttribute("types");
						request.setAttribute("types", types);
						request.getRequestDispatcher("/managementStaff/SearchFoodView.jsp").forward(request, response);
					}
					
				}
			} catch (ClassNotFoundException e) {
				e.printStackTrace();
			} catch (SQLException e) {
				e.printStackTrace();
			}
	}

}