package com.bizjournal.controller;

import com.bizjournal.dao.CreditDAO;
import com.bizjournal.model.CreditSale;
import com.bizjournal.model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.math.BigDecimal;
import java.sql.Date;
import java.util.List;

@WebServlet("/credit")
public class CreditServlet extends HttpServlet {
    private CreditDAO creditDAO = new CreditDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            resp.sendRedirect("login.jsp");
            return;
        }

        User user = (User) session.getAttribute("user");
        String action = req.getParameter("action");

        if ("edit".equals(action)) {
            int id = Integer.parseInt(req.getParameter("id"));
            CreditSale creditSale = creditDAO.getCreditSaleById(id, user.getId());

            if (creditSale != null) {
                req.setAttribute("creditSale", creditSale);
                req.getRequestDispatcher("edit_credit_sale.jsp").forward(req, resp);
            } else {
                resp.sendRedirect("credit");
            }
        } else {
            List<CreditSale> creditSales = creditDAO.getCreditSalesByUser(user.getId());
            req.setAttribute("creditSales", creditSales);
            req.getRequestDispatcher("credit_entry.jsp").forward(req, resp);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            resp.sendRedirect("login.jsp");
            return;
        }

        String action = req.getParameter("action");
        User user = (User) session.getAttribute("user");

        if ("add".equals(action)) {
            String customerName = req.getParameter("customerName");
            String itemDetails = req.getParameter("itemDetails");
            BigDecimal amountDue = new BigDecimal(req.getParameter("amountDue"));
            Date dueDate = Date.valueOf(req.getParameter("dueDate"));

            CreditSale credit = new CreditSale();
            credit.setCustomerName(customerName);
            credit.setItemDetails(itemDetails);
            credit.setAmountDue(amountDue);
            credit.setDueDate(dueDate);
            credit.setStatus("PENDING");

            creditDAO.addCreditSale(credit, user.getId());
        } else if ("update".equals(action)) {
            int id = Integer.parseInt(req.getParameter("id"));
            String customerName = req.getParameter("customerName");
            String itemDetails = req.getParameter("itemDetails");
            BigDecimal amountDue = new BigDecimal(req.getParameter("amountDue"));
            Date dueDate = Date.valueOf(req.getParameter("dueDate"));

            creditDAO.updateCreditSale(id, customerName, itemDetails, amountDue, dueDate, user.getId());
        } else if ("mark-paid".equals(action)) {
            int id = Integer.parseInt(req.getParameter("id"));
            creditDAO.updateStatus(id, "PAID");
        }

        resp.sendRedirect("credit");
    }
}
