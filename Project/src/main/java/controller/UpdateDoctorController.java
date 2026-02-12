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

@WebServlet("/UpdateDoctorController")
public class UpdateDoctorController extends HttpServlet {

    /**
	 * 
	 */
	private static final long serialVersionUID = 1L;

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        Doctor d = (Doctor) session.getAttribute("doctorData");

        if (d == null) {
            response.sendRedirect("doctorLogin.jsp");
            return;
        }

        // Get updated values from form
        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String password = request.getParameter("password");

        // Update object
        d.setName(name);
        d.setEmail(email);
        d.setPassword(password);

        // Call DAO to update in DB
        boolean updated = DoctorDAO.updateDoctor(d);

        if (updated) {
            session.setAttribute("doctorData", d); // Refresh session data
            response.sendRedirect("doctorDashboard.jsp?msg=success");
        } else {
            response.sendRedirect("doctorProfile.jsp?msg=error");
        }
    }
}
