package controller;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import dao.DeleteDoctorDAO;

@WebServlet("/DeleteDoctorController")
public class DeleteDoctorController extends HttpServlet {
	/**
	 * 
	 */
	private static final long serialVersionUID = 1L;

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
//		int id = Integer.parseInt(req.getParameter("id"));
//		
//		DeleteDoctorDAO.deleteDoctor(id);
//		
//		req.getSession().setAttribute("msg", "Doctor deleted successfully !!");
//		
//		resp.sendRedirect("adminDashboard.jsp");
		
		int id = Integer.parseInt(req.getParameter("id"));
		boolean deleted = DeleteDoctorDAO.deleteDoctor(id);
		
		if(deleted) {
			resp.sendRedirect("adminDashboard.jsp?msg=deleted");
		}else {
			resp.sendRedirect("adminDashboard.jsp?msg=error");
		}
	}
}
