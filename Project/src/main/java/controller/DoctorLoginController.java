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

@WebServlet("/doctorLogin")
public class DoctorLoginController extends HttpServlet {
	private static final long serialVersionUID = 1L;

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		String email = request.getParameter("email");
		String password = request.getParameter("password");

		Doctor d = DoctorDAO.loginDoctor(email, password);

		HttpSession session = request.getSession();

		if (d != null) {
			session.setAttribute("doctorData", d);
			session.setAttribute("msg", "Login Successfull ! ");
			response.sendRedirect("doctorDashboard.jsp");

		} else {
			session.setAttribute("error", "Invalid Email or Password!");
			response.sendRedirect("doctorLogin.jsp");
		}
	}
}
