<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.store.dao.ProductDAO" %>
<%@ page import="com.store.model.Product" %>
<%@ page import="java.util.List" %>
<%
    ProductDAO productDAO = new ProductDAO();
    List<Product> products = productDAO.getAllProducts();
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Products - General Store</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
    <div class="container">
        <header>
            <h1><i class="fas fa-store"></i> General Store Dashboard</h1>
            <nav>
                <a href="${pageContext.request.contextPath}/dashboard.jsp">Dashboard</a>
                <a href="${pageContext.request.contextPath}/products.jsp" class="active">Products</a>
                <a href="${pageContext.request.contextPath}/sales.jsp">Sales</a>
                <a href="${pageContext.request.contextPath}/purchase.jsp">Purchases</a>
            </nav>
        </header>
        
        <main>
            <!-- Alert Messages -->
            <% if(session.getAttribute("message") != null) { %>
                <div class="alert alert-<%= session.getAttribute("messageType") %>">
                    <i class="fas fa-info-circle"></i>
                    <%= session.getAttribute("message") %>
                    <span class="close-alert" onclick="this.parentElement.style.display='none'">&times;</span>
                </div>
                <%
                    session.removeAttribute("message");
                    session.removeAttribute("messageType");
                %>
            <% } %>
            
            <div class="page-header">
                <h2>Product Management</h2>
                <button onclick="showAddProductModal()" class="btn btn-primary">
                    <i class="fas fa-plus"></i> Add New Product
                </button>
            </div>
            
            <div class="search-bar">
                <input type="text" id="searchInput" placeholder="Search products..." onkeyup="searchProducts()">
                <i class="fas fa-search"></i>
            </div>
            
            <div class="table-container">
                <table class="table" id="productsTable">
                    <thead>
                        <tr>
                            <th>ID</th>
                            <th>Product Name</th>
                            <th>Category</th>
                            <th>Price (₹)</th>
                            <th>Stock</th>
                            <th>Status</th>
                            <th>Created Date</th>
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
                            <td><span class="badge <%= statusClass %>"><%= stockStatus %></span></td>
                            <td><%= product.getCreatedDate() %></td>
                            <td class="action-buttons">
                                <button onclick="editProduct(<%= product.getId() %>, '<%= product.getName() %>', '<%= product.getCategory() %>', <%= product.getPrice() %>, <%= product.getQuantity() %>)" 
                                        class="btn-small btn-edit" title="Edit">
                                    <i class="fas fa-edit"></i>
                                </button>
                                <a href="${pageContext.request.contextPath}/product/delete?id=<%= product.getId() %>" 
                                   onclick="return confirm('Are you sure?')" class="btn-small btn-delete" title="Delete">
                                    <i class="fas fa-trash"></i>
                                </a>
                                <button onclick="quickSale(<%= product.getId() %>, '<%= product.getName() %>', <%= product.getPrice() %>)" 
                                        class="btn-small btn-success" title="Quick Sale">
                                    <i class="fas fa-shopping-cart"></i>
                                </button>
                            </td>
                        </tr>
                        <% } %>
                    </tbody>
                </table>
            </div>
        </main>
    </div>
    
    <!-- Add Product Modal -->
    <div id="addProductModal" class="modal">
        <div class="modal-content">
            <span class="close" onclick="closeModal('addProductModal')">&times;</span>
            <h2>Add New Product</h2>
            <form action="${pageContext.request.contextPath}/product/add" method="POST" onsubmit="return validateProductForm()">
                <div class="form-group">
                    <label>Product Name *</label>
                    <input type="text" name="name" id="addName" placeholder="Enter product name" required>
                </div>
                <div class="form-group">
                    <label>Category *</label>
                    <select name="category" id="addCategory" required>
                        <option value="">Select Category</option>
                        <option value="Groceries">Groceries</option>
                        <option value="Beverages">Beverages</option>
                        <option value="Snacks">Snacks</option>
                        <option value="Dairy">Dairy</option>
                        <option value="Household">Household</option>
                        <option value="Personal Care">Personal Care</option>
                        <option value="Stationery">Stationery</option>
                        <option value="Others">Others</option>
                    </select>
                </div>
                <div class="form-group">
                    <label>Price (₹) *</label>
                    <input type="number" name="price" id="addPrice" placeholder="Enter price" step="0.01" min="0" required>
                </div>
                <div class="form-group">
                    <label>Quantity *</label>
                    <input type="number" name="quantity" id="addQuantity" placeholder="Enter quantity" min="0" required>
                </div>
                <button type="submit" class="btn btn-primary btn-block">
                    <i class="fas fa-plus"></i> Add Product
                </button>
            </form>
        </div>
    </div>
    
    <!-- Edit Product Modal -->
    <div id="editProductModal" class="modal">
        <div class="modal-content">
            <span class="close" onclick="closeModal('editProductModal')">&times;</span>
            <h2>Edit Product</h2>
            <form action="${pageContext.request.contextPath}/product/edit" method="POST">
                <input type="hidden" name="id" id="editId">
                <div class="form-group">
                    <label>Product Name *</label>
                    <input type="text" name="name" id="editName" required>
                </div>
                <div class="form-group">
                    <label>Category *</label>
                    <select name="category" id="editCategory" required>
                        <option value="">Select Category</option>
                        <option value="Groceries">Groceries</option>
                        <option value="Beverages">Beverages</option>
                        <option value="Snacks">Snacks</option>
                        <option value="Dairy">Dairy</option>
                        <option value="Household">Household</option>
                        <option value="Personal Care">Personal Care</option>
                        <option value="Stationery">Stationery</option>
                        <option value="Others">Others</option>
                    </select>
                </div>
                <div class="form-group">
                    <label>Price (₹) *</label>
                    <input type="number" name="price" id="editPrice" step="0.01" min="0" required>
                </div>
                <div class="form-group">
                    <label>Quantity *</label>
                    <input type="number" name="quantity" id="editQuantity" min="0" required>
                </div>
                <button type="submit" class="btn btn-primary btn-block">
                    <i class="fas fa-save"></i> Update Product
                </button>
            </form>
        </div>
    </div>
    
    <!-- Quick Sale Modal -->
    <div id="quickSaleModal" class="modal">
        <div class="modal-content">
            <span class="close" onclick="closeModal('quickSaleModal')">&times;</span>
            <h2>Quick Sale</h2>
            <form action="${pageContext.request.contextPath}/product/sale" method="POST">
                <input type="hidden" name="productId" id="saleProductId">
                <div class="form-group">
                    <label>Product</label>
                    <input type="text" id="saleProductName" readonly>
                </div>
                <div class="form-group">
                    <label>Available Stock</label>
                    <input type="text" id="saleAvailableStock" readonly>
                </div>
                <div class="form-group">
                    <label>Price per Unit (₹)</label>
                    <input type="text" id="salePrice" readonly>
                </div>
                <div class="form-group">
                    <label>Quantity to Sell *</label>
                    <input type="number" name="quantity" id="saleQuantity" placeholder="Enter quantity" min="1" required onkeyup="calculateTotal()">
                </div>
                <div class="form-group">
                    <label>Total Amount (₹)</label>
                    <input type="number" name="totalAmount" id="saleTotalAmount" readonly>
                </div>
                <button type="submit" class="btn btn-success btn-block">
                    <i class="fas fa-shopping-cart"></i> Complete Sale
                </button>
            </form>
        </div>
    </div>
    
    <script src="${pageContext.request.contextPath}/js/script.js"></script>
</body>
</html>