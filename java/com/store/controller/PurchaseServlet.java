package com.store.controller;

import com.store.dao.ProductDAO;
import com.store.model.Product;
import com.store.model.Purchase;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet("/purchase/*")
public class PurchaseServlet extends HttpServlet {
    private ProductDAO productDAO;
    
    @Override
    public void init() {
        productDAO = new ProductDAO();
    }
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        String action = request.getPathInfo();
        
        if (action == null || action.equals("/")) {
            listPurchases(request, response);
        } else if (action.equals("/view")) {
            viewPurchase(request, response);
        }
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        String action = request.getPathInfo();
        
        if (action.equals("/record")) {
            recordPurchase(request, response);
        }
    }
    
    private void listPurchases(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        List<Purchase> purchases = productDAO.getAllPurchases();
        request.setAttribute("purchases", purchases);
        request.getRequestDispatcher("/purchases.jsp").forward(request, response);
    }
    
    private void viewPurchase(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        // Implementation for viewing specific purchase details
        response.sendRedirect(request.getContextPath() + "/purchase/");
    }
    
    private void recordPurchase(HttpServletRequest request, HttpServletResponse response) 
            throws IOException {
        try {
            int productId = Integer.parseInt(request.getParameter("productId"));
            int quantity = Integer.parseInt(request.getParameter("quantity"));
            double totalAmount = Double.parseDouble(request.getParameter("totalAmount"));
            
            Product product = productDAO.getProductById(productId);
            
            if (product == null) {
                response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Product not found");
                return;
            }
            
            Purchase purchase = new Purchase(product, quantity, totalAmount);
            productDAO.recordPurchase(purchase);
            
            // Set success message
            HttpSession session = request.getSession();
            session.setAttribute("message", "Purchase recorded successfully!");
            session.setAttribute("messageType", "success");
            
            response.sendRedirect(request.getContextPath() + "/purchase/");
            
        } catch (Exception e) {
            HttpSession session = request.getSession();
            session.setAttribute("message", "Error recording purchase: " + e.getMessage());
            session.setAttribute("messageType", "error");
            response.sendRedirect(request.getContextPath() + "/purchase/");
        }
    }
}