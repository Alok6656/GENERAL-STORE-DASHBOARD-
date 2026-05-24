// Global variables
let products = [];

// Modal Functions
function showAddProductModal() {
    document.getElementById('addProductModal').style.display = 'block';
    document.getElementById('addName').focus();
}

function showSaleModal() {
    document.getElementById('saleModal').style.display = 'block';
}

function showPurchaseModal() {
    document.getElementById('purchaseModal').style.display = 'block';
}

function closeModal(modalId) {
    document.getElementById(modalId).style.display = 'none';
}

// Close modal when clicking outside
window.onclick = function(event) {
    if (event.target.classList.contains('modal')) {
        event.target.style.display = 'none';
    }
}

// Product Functions
function editProduct(id, name, category, price, quantity) {
    document.getElementById('editId').value = id;
    document.getElementById('editName').value = name;
    document.getElementById('editCategory').value = category;
    document.getElementById('editPrice').value = price;
    document.getElementById('editQuantity').value = quantity;
    document.getElementById('editProductModal').style.display = 'block';
}

function deleteProduct(id) {
    if (confirm('Are you sure you want to delete this product? This action cannot be undone.')) {
        window.location.href = 'product/delete?id=' + id;
    }
}

function quickSale(id, name, price) {
    document.getElementById('saleProductId').value = id;
    document.getElementById('saleProductName').value = name;
    document.getElementById('salePrice').value = '₹' + price;
    document.getElementById('saleQuantity').value = '';
    document.getElementById('saleTotalAmount').value = '';
    
    // Get stock info
    const productRow = event.target.closest('tr');
    const stockCell = productRow.cells[4];
    document.getElementById('saleAvailableStock').value = stockCell.textContent;
    
    document.getElementById('quickSaleModal').style.display = 'block';
}

// Search Function
function searchProducts() {
    const input = document.getElementById('searchInput');
    const filter = input.value.toUpperCase();
    const table = document.getElementById('productsTable');
    const rows = table.getElementsByTagName('tr');
    
    for (let i = 1; i < rows.length; i++) {
        const nameCell = rows[i].cells[1];
        const categoryCell = rows[i].cells[2];
        
        if (nameCell || categoryCell) {
            const nameText = nameCell.textContent || nameCell.innerText;
            const categoryText = categoryCell.textContent || categoryCell.innerText;
            
            if (nameText.toUpperCase().indexOf(filter) > -1 || 
                categoryText.toUpperCase().indexOf(filter) > -1) {
                rows[i].style.display = '';
            } else {
                rows[i].style.display = 'none';
            }
        }
    }
}

// Sale Functions
function updateProductInfo() {
    const select = document.getElementById('productSelect');
    const selectedOption = select.options[select.selectedIndex];
    
    if (selectedOption.value) {
        const stock = selectedOption.getAttribute('data-stock');
        const price = selectedOption.getAttribute('data-price');
        
        document.getElementById('availableStock').value = stock;
        document.getElementById('unitPrice').value = '₹' + price;
        document.getElementById('quantity').max = stock;
    } else {
        document.getElementById('availableStock').value = '';
        document.getElementById('unitPrice').value = '';
        document.getElementById('quantity').value = '';
        document.getElementById('totalAmount').value = '';
    }
}

function calculateSaleTotal() {
    const unitPriceInput = document.getElementById('unitPrice');
    const quantity = document.getElementById('quantity').value;
    
    if (unitPriceInput.value && quantity) {
        const price = parseFloat(unitPriceInput.value.replace('₹', ''));
        const total = price * parseInt(quantity);
        document.getElementById('totalAmount').value = total.toFixed(2);
    } else {
        document.getElementById('totalAmount').value = '';
    }
}

function calculateTotal() {
    const priceInput = document.getElementById('salePrice');
    const quantity = document.getElementById('saleQuantity').value;
    
    if (priceInput.value && quantity) {
        const price = parseFloat(priceInput.value.replace('₹', ''));
        const total = price * parseInt(quantity);
        document.getElementById('saleTotalAmount').value = total.toFixed(2);
    } else {
        document.getElementById('saleTotalAmount').value = '';
    }
}

// Purchase Functions
function updatePurchaseProductInfo() {
    const select = document.getElementById('purchaseProductSelect');
    const selectedOption = select.options[select.selectedIndex];
    
    if (selectedOption.value) {
        const productName = selectedOption.text;
        const stockMatch = productName.match(/Current Stock: (\d+)/);
        if (stockMatch) {
            document.getElementById('currentStock').value = stockMatch[1];
        }
    } else {
        document.getElementById('currentStock').value = '';
    }
}

function calculatePurchaseTotal() {
    const costPrice = document.getElementById('costPrice').value;
    const quantity = document.getElementById('purchaseQuantity').value;
    
    if (costPrice && quantity) {
        const total = parseFloat(costPrice) * parseInt(quantity);
        document.getElementById('purchaseTotalAmount').value = total.toFixed(2);
    } else {
        document.getElementById('purchaseTotalAmount').value = '';
    }
}

// Form Validation
function validateProductForm() {
    const name = document.getElementById('addName').value;
    const price = document.getElementById('addPrice').value;
    const quantity = document.getElementById('addQuantity').value;
    
    if (!name || !price || !quantity) {
        alert('Please fill all required fields');
        return false;
    }
    
    if (price <= 0) {
        alert('Price must be greater than 0');
        return false;
    }
    
    if (quantity < 0) {
        alert('Quantity cannot be negative');
        return false;
    }
    
    return true;
}

function validateSaleForm() {
    const product = document.getElementById('productSelect').value;
    const quantity = document.getElementById('quantity').value;
    const stock = document.getElementById('availableStock').value;
    
    if (!product || !quantity) {
        alert('Please select a product and enter quantity');
        return false;
    }
    
    if (parseInt(quantity) > parseInt(stock)) {
        alert('Quantity cannot exceed available stock');
        return false;
    }
    
    if (parseInt(quantity) <= 0) {
        alert('Quantity must be greater than 0');
        return false;
    }
    
    return true;
}

function validatePurchaseForm() {
    const product = document.getElementById('purchaseProductSelect').value;
    const costPrice = document.getElementById('costPrice').value;
    const quantity = document.getElementById('purchaseQuantity').value;
    
    if (!product || !costPrice || !quantity) {
        alert('Please fill all required fields');
        return false;
    }
    
    if (costPrice <= 0) {
        alert('Cost price must be greater than 0');
        return false;
    }
    
    if (parseInt(quantity) <= 0) {
        alert('Quantity must be greater than 0');
        return false;
    }
    
    return true;
}

// Auto-hide alert messages
document.addEventListener('DOMContentLoaded', function() {
    const alerts = document.querySelectorAll('.alert');
    alerts.forEach(function(alert) {
        setTimeout(function() {
            alert.style.display = 'none';
        }, 3000);
    });
});

// Print receipt function
function printReceipt(saleId) {
    window.open('sales/view?id=' + saleId + '&print=true', '_blank');
}

// Export data function
function exportToExcel(tableId) {
    const table = document.getElementById(tableId);
    let html = table.outerHTML;
    
    window.open('data:application/vnd.ms-excel,' + encodeURIComponent(html));
}

// Keyboard shortcuts
document.addEventListener('keydown', function(event) {
    // Ctrl+N for new product
    if (event.ctrlKey && event.key === 'n') {
        event.preventDefault();
        showAddProductModal();
    }
    
    // Ctrl+S for new sale
    if (event.ctrlKey && event.key === 's') {
        event.preventDefault();
        showSaleModal();
    }
    
    // Escape to close modals
    if (event.key === 'Escape') {
        const modals = document.querySelectorAll('.modal');
        modals.forEach(function(modal) {
            modal.style.display = 'none';
        });
    }
});