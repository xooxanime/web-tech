package com.aktu.servlets;

import java.io.IOException;
import java.io.PrintWriter;
import java.util.LinkedHashMap;
import java.util.Map;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

/**
 * Experiment 12: Shopping Cart Using Session Tracking API
 * Uses HttpSession to maintain state of shopping cart across HTTP requests
 */
@WebServlet("/CartServlet")
public class CartServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    @SuppressWarnings("unchecked")
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        PrintWriter out = response.getWriter();

        // Retrieve existing session or create a new one
        HttpSession session = request.getSession(true);

        // Retrieve cart items map from session
        Map<String, Integer> cart = (Map<String, Integer>) session.getAttribute("cart");
        if (cart == null) {
            cart = new LinkedHashMap<>();
            session.setAttribute("cart", cart);
        }

        // Check if an item is being added
        String itemToAdd = request.getParameter("addItem");
        if (itemToAdd != null && !itemToAdd.trim().isEmpty()) {
            cart.put(itemToAdd, cart.getOrDefault(itemToAdd, 0) + 1);
        }

        // Check if clearing cart
        String action = request.getParameter("action");
        if ("clear".equalsIgnoreCase(action)) {
            cart.clear();
        }

        int totalCount = 0;
        for (int qty : cart.values()) {
            totalCount += qty;
        }

        out.println("<!DOCTYPE html><html><head><title>Shopping Cart - Session Tracking</title>");
        out.println("<style>");
        out.println("body{font-family:'Segoe UI',sans-serif;background:#f8fafc;padding:30px;margin:0;}");
        out.println(".container{max-width:850px;margin:auto;display:grid;grid-template-columns:1fr 1fr;gap:25px;}");
        out.println(".card{background:white;padding:25px;border-radius:10px;box-shadow:0 4px 10px rgba(0,0,0,0.08);}");
        out.println("h2{color:#0f172a;margin-top:0;border-bottom:2px solid #3b82f6;padding-bottom:8px;}");
        out.println(".prod-item{display:flex;justify-content:space-between;align-items:center;padding:12px;border:1px solid #e2e8f0;border-radius:6px;margin-bottom:12px;}");
        out.println(".btn-add{background:#2563eb;color:white;padding:8px 14px;border:none;border-radius:5px;cursor:pointer;text-decoration:none;font-weight:600;}");
        out.println(".btn-add:hover{background:#1d4ed8;}");
        out.println(".cart-table{width:100%;border-collapse:collapse;margin-top:15px;}");
        out.println(".cart-table th,.cart-table td{border:1px solid #cbd5e1;padding:10px;text-align:left;}");
        out.println(".cart-table th{background:#3b82f6;color:white;}");
        out.println(".session-info{font-size:12px;color:#64748b;margin-top:15px;background:#f1f5f9;padding:8px;border-radius:4px;}");
        out.println(".badge{background:#10b981;color:white;padding:4px 8px;border-radius:12px;font-size:12px;font-weight:bold;}");
        out.println("</style></head><body>");

        out.println("<div class='container'>");

        // Products catalogue column
        out.println("<div class='card'>");
        out.println("<h2>Available Products</h2>");
        String[] products = {"Book", "Pen", "Notebook", "Laptop"};
        for (String prod : products) {
            out.println("<div class='prod-item'>");
            out.println("<div><strong>" + prod + "</strong></div>");
            out.println("<a href='CartServlet?addItem=" + prod + "' class='btn-add'>+ Add to Cart</a>");
            out.println("</div>");
        }
        out.println("</div>");

        // Cart column
        out.println("<div class='card'>");
        out.println("<h2>Your Cart <span class='badge'>" + totalCount + " items</span></h2>");

        if (cart.isEmpty()) {
            out.println("<p style='color:#64748b;'>Your cart is currently empty. Add products from the catalogue!</p>");
        } else {
            out.println("<table class='cart-table'>");
            out.println("<thead><tr><th>Product Name</th><th>Quantity</th></tr></thead><tbody>");
            for (Map.Entry<String, Integer> entry : cart.entrySet()) {
                out.println("<tr><td>" + entry.getKey() + "</td><td>" + entry.getValue() + "</td></tr>");
            }
            out.println("</tbody></table>");
            out.println("<p><strong>Total Items in Cart: " + totalCount + "</strong></p>");
            out.println("<a href='CartServlet?action=clear' style='color:#ef4444;font-size:13px;text-decoration:none;'>[Clear Cart]</a>");
        }

        out.println("<div class='session-info'>");
        out.println("<strong>HttpSession ID:</strong> " + session.getId() + "<br>");
        out.println("<strong>Creation Time:</strong> " + new java.util.Date(session.getCreationTime()) + "<br>");
        out.println("<strong>Last Accessed:</strong> " + new java.util.Date(session.getLastAccessedTime()));
        out.println("</div>");

        out.println("</div></div></body></html>");
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }
}
