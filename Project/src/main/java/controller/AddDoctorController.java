package controller;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import dao.DoctorDAO;
import model.Doctor;

@WebServlet("/AddDoctorController")
public class AddDoctorController extends HttpServlet {
	private static final long serialVersionUID = 1L;

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		String name = request.getParameter("name");
		String email = request.getParameter("email");
		String password = request.getParameter("password");

		Doctor d = new Doctor();
		d.setName(name);
		d.setEmail(email);
		d.setPassword(password);
		int status = DoctorDAO.insertDoctor(d);

		if (status > 0) {
			HttpSession session = request.getSession();
			session.setAttribute("msg", "Doctor added successfully!");
		} else {
			HttpSession session = request.getSession();
			session.setAttribute("msg", "Error! doctor not added.");
		}

		response.sendRedirect("adminDashboard.jsp");
	}

}
