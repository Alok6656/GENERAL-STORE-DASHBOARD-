# General Store Dashboard - Inventory Management System

A web-based inventory management system for general stores built with Java, Hibernate ORM, and MySQL. Features real-time dashboard, product management, sales tracking, and purchase recording.

## Features

- Real-time dashboard with statistics cards
- Product CRUD operations with search
- Sales recording with automatic stock deduction
- Purchase recording with automatic stock replenishment
- Stock level indicators (In Stock / Low Stock / Out of Stock)
- Responsive design with modal forms
- Keyboard shortcuts support

## Technology Stack

| Layer | Technology | Version |
|-------|-----------|---------|
| Backend | Java | 17 LTS |
| ORM | Hibernate | 5.6.15 |
| Database | MySQL | 8.0 |
| Server | Apache Tomcat | 9.0 |
| Frontend | JSP, HTML5, CSS3, JavaScript | - |
| Icons | Font Awesome | 5.15.4 |
| Tags | JSTL | 1.2 |

## Project Structure

```
GeneralStoreDashboard/
│
├── src/main/java/com/store/
│   ├── model/
│   │   ├── Product.java              # Product entity (JPA annotations)
│   │   ├── Sales.java                # Sales entity (@ManyToOne with Product)
│   │   └── Purchase.java             # Purchase entity (@ManyToOne with Product)
│   │
│   ├── dao/
│   │   └── ProductDAO.java           # CRUD operations, transactions, dashboard stats
│   │
│   ├── controller/
│   │   ├── ProductServlet.java       # Handles /product/* requests
│   │   ├── SalesServlet.java         # Handles /sales/* requests
│   │   └── PurchaseServlet.java      # Handles /purchase/* requests
│   │
│   └── util/
│       └── HibernateUtil.java        # SessionFactory singleton
│
├── resources/
│   └── hibernate.cfg.xml             # Hibernate and database configuration
│
├── WebContent/
│   ├── WEB-INF/
│   │   ├── lib/                      # 21 JAR files
│   │   └── web.xml                   # Deployment descriptor
│   │
│   ├── css/
│   │   └── style.css                 # Application styling
│   │
│   ├── js/
│   │   └── script.js                 # Client-side validation and interactivity
│   │
│   ├── index.jsp                     # Entry point, redirects to dashboard
│   ├── dashboard.jsp                 # Main dashboard with statistics
│   ├── products.jsp                  # Product management page
│   ├── sales.jsp                     # Sales tracking page
│   └── purchase.jsp                  # Purchase management page
│
├── database/
│   └── schema.sql                    # Database creation script
│
└── screenshots/                      # Application screenshots
```

## Prerequisites

- JDK 17 or higher
- Apache Tomcat 9.0
- MySQL Server 8.0
- Eclipse IDE for Java EE Developers

## Installation Steps

### 1. Clone Repository
```bash
git clone https://github.com/Alok6656/GENERAL-STORE-DASHBOARD-.git
cd GeneralStoreDashboard
```

### 2. Import in Eclipse
- File > Import > Existing Projects into Workspace
- Browse to cloned folder and select project

### 3. Download JAR Files

Place all 21 JAR files in `WebContent/WEB-INF/lib/` folder:

Core Hibernate (7 files):
```
hibernate-core-5.6.15.Final.jar
hibernate-commons-annotations-5.1.2.Final.jar
jboss-logging-3.4.3.Final.jar
jboss-transaction-api_1.2_spec-1.1.1.Final.jar
classmate-1.5.1.jar
byte-buddy-1.14.5.jar
javassist-3.27.0-GA.jar
```

JPA & Transaction (2 files):
```
jakarta.persistence-api-2.2.3.jar
jakarta.transaction-api-1.3.3.jar
```

XML Processing (6 files):
```
dom4j-2.1.4.jar
antlr-2.7.7.jar
jaxb-api-2.3.1.jar
jaxb-runtime-2.3.1.jar
jakarta.xml.bind-api-2.3.3.jar
jakarta.activation-api-1.2.2.jar
```

Support (3 files):
```
javax.activation-api-1.2.0.jar
istack-commons-runtime-3.0.7.jar
FastInfoset-1.2.18.jar
```

Database & Web (3 files):
```
mysql-connector-java-8.0.33.jar
jstl-1.2.jar
standard-1.1.2.jar
```

Download all from: `https://repo1.maven.org/maven2/`

### 4. Add JARs to Build Path
- Right-click project > Build Path > Configure Build Path
- Libraries tab > Add JARs
- Select all JARs from `WebContent/WEB-INF/lib/`
- Apply and Close

### 5. Configure Tomcat
- Window > Preferences > Server > Runtime Environments
- Add > Apache Tomcat 9.0
- Browse to Tomcat installation folder

## Database Setup

### Start MySQL
```bash
# Windows
net start MySQL80

# Linux/Mac
sudo systemctl start mysql
```

### Create Database
```sql
mysql -u root -p
CREATE DATABASE general_store_db;
EXIT;
```

Or use provided script:
```bash
mysql -u root -p < database/schema.sql
```

### Database Tables

```
products
├── id (PK, AUTO_INCREMENT)
├── name (VARCHAR 100)
├── category (VARCHAR 50)
├── price (DECIMAL)
├── quantity (INT)
└── created_date (TIMESTAMP)

sales
├── id (PK, AUTO_INCREMENT)
├── product_id (FK -> products.id)
├── quantity (INT)
├── total_amount (DECIMAL)
└── sale_date (TIMESTAMP)

purchases
├── id (PK, AUTO_INCREMENT)
├── product_id (FK -> products.id)
├── quantity (INT)
├── total_amount (DECIMAL)
└── purchase_date (TIMESTAMP)
```

Tables are auto-created by Hibernate on first run (`hbm2ddl.auto=update`).

## Configuration

Edit `resources/hibernate.cfg.xml`:

```xml
<property name="hibernate.connection.username">root</property>
<property name="hibernate.connection.password">YOUR_PASSWORD</property>
```

## Run Application

### From Eclipse
- Right-click project > Run As > Run on Server
- Select Tomcat 9.0 > Finish

### Access URLs
```
http://localhost:8080/GeneralStoreDashboard/
```

## Usage

### Dashboard
View real-time statistics and stock status at a glance.

### Products
- Add: Click "Add New Product" button, fill form, submit
- Edit: Click pencil icon on product row
- Delete: Click trash icon on product row
- Search: Type in search bar to filter
- Quick Sale: Click cart icon on product row

### Sales
- Click "Record New Sale"
- Select product from dropdown
- Enter quantity
- Total auto-calculates
- Submit to record sale and update stock

### Purchases
- Click "Record New Purchase"
- Select product from dropdown
- Enter cost price and quantity
- Total auto-calculates
- Submit to record purchase and update stock

## Stock Status Colors

- Green: Quantity > 10 (Well Stocked)
- Orange: Quantity 1-10 (Low Stock)
- Red: Quantity = 0 (Out of Stock)

## API Endpoints

| Method | URL | Description |
|--------|-----|-------------|
| GET | /product/ | List all products |
| POST | /product/add | Add new product |
| POST | /product/edit | Update product |
| GET | /product/delete?id= | Delete product |
| POST | /product/sale | Record sale |
| POST | /product/purchase | Record purchase |
| GET | /sales/ | List all sales |
| POST | /sales/record | Record new sale |
| GET | /purchase/ | List all purchases |
| POST | /purchase/record | Record new purchase |

## Troubleshooting

| Issue | Solution |
|-------|----------|
| Port 8080 in use | Change port in server.xml |
| DB connection refused | Start MySQL service |
| Access denied | Update password in hibernate.cfg.xml |
| Unknown database | Run CREATE DATABASE general_store_db |
| ClassNotFoundException | Add all JARs to build path |
| CSS not loading | Use ${pageContext.request.contextPath}/css/style.css |

## Project Stats

- Java Files: 8
- JSP Files: 5
- CSS/JS Files: 2
- Config Files: 3
- JAR Dependencies: 21
- Database Tables: 3
- Lines of Code: 2,140+

## Contributing

1. Fork the repository
2. Create branch: `git checkout -b feature/YourFeature`
3. Commit: `git commit -m 'Add feature'`
4. Push: `git push origin feature/YourFeature`
5. Open Pull Request

## NOTE
In hibernate.cfg.xml use your Mysql username and password, 
This task is very important for to communicate your code to the database.
