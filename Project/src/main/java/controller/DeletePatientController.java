package controller;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import dao.deletePatient;

@WebServlet("/DeletePatientController")
public class DeletePatientController extends HttpServlet {
	private static final long serialVersionUID = 1L;

	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		try {
			int id = Integer.parseInt(req.getParameter("id"));
			
			boolean deleted = deletePatient.deletePatient(id);
			
			if(deleted) {
				resp.sendRedirect("adminDashboard.jsp");
			}else {
				resp.getWriter().println("Error: Delete failed!");
			}
			
		}catch(Exception e) {
			e.printStackTrace();
		}
	}
}