package controller;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import dao.LoginRegisterDao;
import model.PatientModel;

@WebServlet("/RegisterServlet")
public class LoginRegisterController extends HttpServlet {
	private static final long serialVersionUID = 1L;

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		String action = request.getParameter("action");
		if (action.equalsIgnoreCase("register")) {
			PatientModel d = new PatientModel();
			d.setName(request.getParameter("name"));
			d.setEmail(request.getParameter("email"));
			d.setPhone(Long.parseLong(request.getParameter("phone")));
			d.setPassword(request.getParameter("password"));
			d.setCpassword(request.getParameter("cpassword"));
			System.out.println(d);
			LoginRegisterDao.insertPatient(d);

			String name = d.getName();
			HttpSession session = request.getSession();
			session.setAttribute("data", d);

			response.sendRedirect("home.jsp");
		} else if (action.equalsIgnoreCase("login")) {
			String email = request.getParameter("email");
			String password = request.getParameter("password");
			PatientModel p = LoginRegisterDao.patientLogin(email, password);
			if (p != null) {
				HttpSession session = request.getSession();
				session.setAttribute("data", p);
				response.sendRedirect("home.jsp");
			} else {
				request.setAttribute("error", "Invalid Email or Password");
				request.getRequestDispatcher("login.jsp").forward(request, response);
			}
		} else if (action.equalsIgnoreCase("update")) {
			PatientModel d = new PatientModel();
			d.setId(Integer.parseInt(request.getParameter("id")));
			d.setName(request.getParameter("name"));
			d.setEmail(request.getParameter("email"));
			d.setPhone(Long.parseLong(request.getParameter("phone")));
			// d.setPassword(request.getParameter("password"));
			// d.setCpassword(request.getParameter("cpassword"));

			LoginRegisterDao.updatePatient(d);

			HttpSession session = request.getSession();
			session.setAttribute("data", d);
			response.sendRedirect("home.jsp");
		} else if (action.equalsIgnoreCase("changePassword")) {
			int id = Integer.parseInt(request.getParameter("id"));
			String currentPass = request.getParameter("currentPassword");
			String newPass = request.getParameter("newPassword");
			String confirmPass = request.getParameter("confirmPassword");

			PatientModel user = LoginRegisterDao.getPatientById(id);

			if (user == null) {
				request.setAttribute("msg2", "User not found!");
				request.getRequestDispatcher("errorPswd.jsp").forward(request, response);
				return;
			}

			if (user.getPassword().equals(currentPass)) {
				if (newPass.equals(confirmPass)) {
					LoginRegisterDao.updatePassword(id, newPass);
					user.setPassword(newPass);
					user.setCpassword(newPass);

					// create session first
					HttpSession session = request.getSession();

					session.setAttribute("data", user);

					response.sendRedirect("home.jsp");
				} else {
					request.setAttribute("msg2", "New and Confirm Password do not match");
					request.getRequestDispatcher("errorPswd.jsp").forward(request, response);
				}
			} else {
				request.setAttribute("msg2", "Current Password is incorrect");
				request.getRequestDispatcher("errorPswd.jsp").forward(request, response);
			}
		}
	}
}