package controller;

import java.io.IOException;
import java.util.List;
import javax.servlet.*;
import javax.servlet.http.*;
import dao.ActivityDAO;
import model.Activity;

public class ActivityServlet extends HttpServlet {
    private ActivityDAO activityDAO = new ActivityDAO();

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        try {
            List<Activity> activities = activityDAO.getAllActivities();
            request.setAttribute("activities", activities);
            request.getRequestDispatcher("view-activities.jsp").forward(request, response);
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
