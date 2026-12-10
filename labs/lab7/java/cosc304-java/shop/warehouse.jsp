<%@ page import="java.sql.*" %>
<%@ page import="java.math.BigDecimal" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ include file="auth.jsp" %>
<%@ include file="jdbc.jsp" %>
<%@ include file="escape.jspf" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Warehouse Management</title>
<link rel="stylesheet" href="css/site.css">

<style>
body {
    font-family: Arial;
    margin: 40px;
    background: #f5f5f5;
}

.container {
    max-width: 900px;
    margin: auto;
}

section {
    background: white;
    padding: 20px;
    margin-top: 20px;
    border: 1px solid #ddd;
}

input, select, button {
    padding: 8px;
    margin: 8px 0;
    width: 100%;
}

table {
    width: 100%;
    border-collapse: collapse;
}

th, td {
    padding: 10px;
    border-bottom: 1px solid #ddd;
    text-align: left;
}
</style>
</head>

<body>
<%@ include file="header.jspf" %>
<div class="container">

<a href="index.jsp">Back to Main Page</a>

<h1>Warehouse Management</h1>

<section>
<h2>Add Inventory</h2>

<%
//checked through the file. this file was completly made by ai.
//while functional, it has things not technically needed for this project.
//we cant delete items, and we dont have different warehouses. 
//this code still checks for duplicates. also, we dont have 
//admin product management, so checking for if the item is still there
//is not needed. however, i left those in incase we change our minds last 
//minute to have those things. 

// aside from that, the sql looks okay, even if it uses prepared statments
// everywhere when it doesnt need to. 

//overall, i give this ai code 7/10. functional, but bloated. 

    String message = "";

    if ("POST".equalsIgnoreCase(request.getMethod())) {
        String productValue = request.getParameter("productId");
        String warehouseValue = request.getParameter("warehouseId");
        String quantityValue = request.getParameter("quantity");
        String priceValue = request.getParameter("price");

        try {
            int productId = Integer.parseInt(productValue);
            int warehouseId = Integer.parseInt(warehouseValue);

            int quantity = 0;
            BigDecimal price = BigDecimal.ZERO;

            if (quantityValue != null && !quantityValue.trim().isEmpty()) {
                quantity = Integer.parseInt(quantityValue);
            }

            if (priceValue != null && !priceValue.trim().isEmpty()) {
                price = new BigDecimal(priceValue);
            }

            if (productId <= 0 || warehouseId <= 0 ||
                quantity < 0 || price.compareTo(BigDecimal.ZERO) < 0) {

                message = "Please enter valid inventory information.";
            }
            else {
                try (Connection con = getConnection()) {
                    con.setAutoCommit(false);

                    try {
                        // Check product exists
                        String productSQL = """
                            SELECT productId
                            FROM product
                            WHERE productId = ?
                        """;

                        boolean productExists;

                        try (PreparedStatement ps = con.prepareStatement(productSQL)) {
                            ps.setInt(1, productId);

                            try (ResultSet rs = ps.executeQuery()) {
                                productExists = rs.next();
                            }
                        }

                        // Check warehouse exists
                        String warehouseSQL = """
                            SELECT warehouseId
                            FROM warehouse
                            WHERE warehouseId = ?
                        """;

                        boolean warehouseExists;

                        try (PreparedStatement ps = con.prepareStatement(warehouseSQL)) {
                            ps.setInt(1, warehouseId);

                            try (ResultSet rs = ps.executeQuery()) {
                                warehouseExists = rs.next();
                            }
                        }

                        if (!productExists || !warehouseExists) {
                            message = "Invalid product or warehouse.";
                            con.rollback();
                        }
                        else {
                            // Update existing inventory
                            String updateSQL = """
                                UPDATE productinventory
                                SET quantity = quantity + ?, price = ?
                                WHERE productId = ? AND warehouseId = ?
                            """;

                            int rowsUpdated;

                            try (PreparedStatement ps = con.prepareStatement(updateSQL)) {
                                ps.setInt(1, quantity);
                                ps.setBigDecimal(2, price);
                                ps.setInt(3, productId);
                                ps.setInt(4, warehouseId);

                                rowsUpdated = ps.executeUpdate();
                            }

                            // Insert new inventory
                            if (rowsUpdated == 0) {
                                String insertSQL = """
                                    INSERT INTO productinventory
                                    (productId, warehouseId, quantity, price)
                                    VALUES (?, ?, ?, ?)
                                """;

                                try (PreparedStatement ps = con.prepareStatement(insertSQL)) {
                                    ps.setInt(1, productId);
                                    ps.setInt(2, warehouseId);
                                    ps.setInt(3, quantity);
                                    ps.setBigDecimal(4, price);

                                    ps.executeUpdate();
                                }
                            }

                            con.commit();
                            message = "Inventory successfully added.";
                        }
                    }
                    catch (SQLException ex) {
                        con.rollback();
                        message = "Unable to update inventory.";
                    }
                }
            }
        }
        catch (NumberFormatException | NullPointerException ex) {
            message = "Please enter valid numeric values.";
        }
        catch (SQLException ex) {
            message = "Database error while updating inventory.";
        }
    }

    if (!message.isEmpty()) {
        out.println("<p>" + escapeHtml(message) + "</p>");
    }

%>

<form method="post" action="warehouse.jsp">

    <label>Product</label>
    <select name="productId" required>
        <option value="">Select Product</option>
        <%

            String productSQL = """
                SELECT productId, productName
                FROM product
                ORDER BY productName
            """;

            try (Connection con = getConnection();
                 PreparedStatement ps = con.prepareStatement(productSQL);
                 ResultSet rs = ps.executeQuery()) {

                while (rs.next()) {
        %>
                    <option value="<%= rs.getInt("productId") %>">
                        <%= escapeHtml(rs.getString("productName")) %>
                    </option>
        <%
                }
            }
            catch (SQLException ex) {
                out.println("<option disabled>Unable to load products</option>");
            }

        %>
    </select>

    <label>Warehouse</label>
    <select name="warehouseId" required>
        <option value="">Select Warehouse</option>
        <%

            String warehouseSQL = """
                SELECT warehouseId, warehouseName
                FROM warehouse
                ORDER BY warehouseName
            """;

            try (Connection con = getConnection();
                 PreparedStatement ps = con.prepareStatement(warehouseSQL);
                 ResultSet rs = ps.executeQuery()) {

                while (rs.next()) {
        %>
                    <option value="<%= rs.getInt("warehouseId") %>">
                        <%= escapeHtml(rs.getString("warehouseName")) %>
                    </option>
        <%
                }
            }
            catch (SQLException ex) {
                out.println("<option disabled>Unable to load warehouses</option>");
            }

        %>
    </select>

    <label>Quantity to Add</label>
    <input type="number" name="quantity">

    <label>Unit Price</label>
    <input type="number" name="price" step="0.01">

    <button type="submit">Add Inventory</button>
</form>
</section>

<section>
<h2>Current Inventory</h2>

<table>
    <tr>
        <th>Product</th>
        <th>Warehouse</th>
        <th>Quantity</th>
        <th>Price</th>
    </tr>

    <%

        String inventorySQL = """
            SELECT p.productName, w.warehouseName, pi.quantity, pi.price
            FROM productinventory pi
            JOIN product p ON pi.productId = p.productId
            JOIN warehouse w ON pi.warehouseId = w.warehouseId
            ORDER BY p.productName, w.warehouseName
        """;

        boolean hasInventory = false;

        try (Connection con = getConnection();
             PreparedStatement ps = con.prepareStatement(inventorySQL);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                hasInventory = true;
    %>
                <tr>
                    <td><%= escapeHtml(rs.getString("productName")) %></td>
                    <td><%= escapeHtml(rs.getString("warehouseName")) %></td>
                    <td><%= rs.getInt("quantity") %></td>
                    <td>$<%= rs.getBigDecimal("price").toPlainString() %></td>
                </tr>
    <%
            }

            if (!hasInventory) {
    %>
                <tr>
                    <td colspan="4">No inventory records found.</td>
                </tr>
    <%
            }
        }
        catch (SQLException ex) {
    %>
            <tr>
                <td colspan="4">Unable to retrieve inventory.</td>
            </tr>
    <%
        }

    %>
</table>
</section>

</div>
</body>
</html>
