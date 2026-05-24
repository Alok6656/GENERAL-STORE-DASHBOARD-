<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.store.dao.ProductDAO" %>
<%@ page import="com.store.model.Product" %>
<%@ page import="java.util.List" %>
<%
    ProductDAO productDAO = new ProductDAO();
    Object[] stats = productDAO.getDashboardStats();
    List<Product> products = productDAO.getAllProducts();
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>General Store Dashboard</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
    <div class="container">
        <header>
            <h1><i class="fas fa-store"></i> General Store Dashboard</h1>
            <nav>
                <a href="${pageContext.request.contextPath}/dashboard.jsp" class="active">Dashboard</a>
                <a href="${pageContext.request.contextPath}/products.jsp">Products</a>
                <a href="${pageContext.request.contextPath}/sales.jsp">Sales</a>
                <a href="${pageContext.request.contextPath}/purchase.jsp">Purchases</a>
            </nav>
        </header>
        
        <main>
            <!-- Statistics Cards -->
            <div class="stats-container">
                <div class="stat-card">
                    <div class="stat-icon"><i class="fas fa-box"></i></div>
                    <div class="stat-info">
                        <h3>Total Products</h3>
                        <p><%= stats[0] %></p>
                    </div>
                </div>
                
                <div class="stat-card">
                    <div class="stat-icon"><i class="fas fa-shopping-cart"></i></div>
                    <div class="stat-info">
                        <h3>Total Sales</h3>
                        <p><%= stats[1] %></p>
                    </div>
                </div>
                
                <div class="stat-card">
                    <div class="stat-icon"><i class="fas fa-truck-loading"></i></div>
                    <div class="stat-info">
                        <h3>Total Purchases</h3>
                        <p><%= stats[2] %></p>
                    </div>
                </div>
                
                <div class="stat-card">
                    <div class="stat-icon"><i class="fas fa-rupee-sign"></i></div>
                    <div class="stat-info">
                        <h3>Total Revenue</h3>
                        <p>₹<%= String.format("%.2f", stats[3]) %></p>
                    </div>
                </div>
                
                <div class="stat-card">
                    <div class="stat-icon"><i class="fas fa-money-bill-wave"></i></div>
                    <div class="stat-info">
                        <h3>Total Expenses</h3>
                        <p>₹<%= String.format("%.2f", stats[4]) %></p>
                    </div>
                </div>
            </div>
            
            <!-- Quick Actions -->
            <div class="quick-actions">
                <h2>Quick Actions</h2>
                <div class="action-buttons">
                    <a href="${pageContext.request.contextPath}/products.jsp" class="btn btn-primary">
                        <i class="fas fa-plus"></i> Add New Product
                    </a>
                    <a href="${pageContext.request.contextPath}/sales.jsp" class="btn btn-success">
                        <i class="fas fa-shopping-cart"></i> Record Sale
                    </a>
                    <a href="${pageContext.request.contextPath}/purchase.jsp" class="btn btn-info">
                        <i class="fas fa-truck"></i> Record Purchase
                    </a>
                </div>
            </div>
            
            <!-- Recent Products -->
            <div class="recent-products">
                <h2>Inventory Status</h2>
                <div class="table-container">
                    <table class="table">
                        <thead>
                            <tr>
                                <th>ID</th>
                                <th>Product Name</th>
                                <th>Category</th>
                                <th>Price (₹)</th>
                                <th>Stock</th>
                                <th>Status</th>
                                <th>Actions</th>
                            </tr>
                        </thead>
                        <tbody>
                            <% for(Product product : products) { 
                                String stockStatus = product.getQuantity() > 10 ? "In Stock" : 
                                                   product.getQuantity() > 0 ? "Low Stock" : "Out of Stock";
                                String statusClass = product.getQuantity() > 10 ? "stock-good" : 
                                                   product.getQuantity() > 0 ? "stock-low" : "stock-out";
                            %>
                            <tr>
                                <td><%= product.getId() %></td>
                                <td><%= product.getName() %></td>
                                <td><%= product.getCategory() %></td>
                                <td>₹<%= String.format("%.2f", product.getPrice()) %></td>
                                <td><%= product.getQuantity() %></td>
                                <td><span class="<%= statusClass %>"><%= stockStatus %></span></td>
                                <td class="action-buttons">
                                    <a href="${pageContext.request.contextPath}/products.jsp?edit=<%= product.getId() %>" class="btn-small btn-edit">
                                        <i class="fas fa-edit"></i>
                                    </a>
                                    <a href="${pageContext.request.contextPath}/product/delete?id=<%= product.getId() %>" 
                                       onclick="return confirm('Are you sure?')" class="btn-small btn-delete">
                                        <i class="fas fa-trash"></i>
                                    </a>
                                </td>
                            </tr>
                            <% } %>
                        </tbody>
                    </table>
                </div>
            </div>
        </main>
    </div>
    
    <script src="${pageContext.request.contextPath}/js/script.js"></script>
</body>
</html>