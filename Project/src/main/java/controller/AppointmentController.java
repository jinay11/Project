package controller;

import java.io.IOException;
import java.sql.Date;
import java.util.ArrayList;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import dao.AppointmentDAO;
import model.Appointment;
import model.Doctor;

@WebServlet("/AppointmentController")
public class AppointmentController extends HttpServlet {
	private static final long serialVersionUID = 1L;

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		try {
			String name = request.getParameter("name");
			String email = request.getParameter("email");
			long phone = Long.parseLong(request.getParameter("phone"));
			String dateStr = request.getParameter("date");
			java.sql.Date date = java.sql.Date.valueOf(dateStr);
			String description = request.getParameter("description");
			String doctor = request.getParameter("doctor");

			model.Appointment ap = new model.Appointment();
			ap.setName(name);
			ap.setEmail(email);
			ap.setPhone(phone);
			ap.setDate(date);
			ap.setDescription(description);
			ap.setDoctor(doctor);

			dao.AppointmentDAO.insertAppointment(ap);

			request.getSession().setAttribute("msg", "Appointment Booked Successfully!");
			
			//Redirect to home page
			response.sendRedirect("userHome.jsp");
			
		} catch (Exception e) {
			e.printStackTrace();
		}

	}
}