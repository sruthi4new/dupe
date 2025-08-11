<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
    <title>Products</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 20px;
            background: #f9f9f9;
        }
        h1 {
            color: #333;
        }
        .container {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(250px, 1fr));
            gap: 20px;
            margin-top: 20px;
        }
        .card {
            background: white;
            border-radius: 10px;
            padding: 15px;
            box-shadow: 0 2px 8px rgba(0,0,0,0.1);
            transition: transform 0.2s ease-in-out;
            display: flex;
            flex-direction: column;
            align-items: center;
            text-align: center;
        }
        .card:hover {
            transform: scale(1.03);
        }
        .card img {
            max-width: 150px;
            max-height: 150px;
            margin-bottom: 10px;
            border-radius: 5px;
        }
        .product-name {
            font-size: 18px;
            font-weight: bold;
            color: #007bff;
        }
        .price {
            font-size: 16px;
            font-weight: bold;
            color: #28a745;
            margin: 5px 0;
        }
        .description {
            font-size: 14px;
            color: #666;
        }
        .category {
            font-size: 13px;
            color: #999;
            margin-top: 5px;
        }
        .btn {
            display: inline-block;
            padding: 8px 12px;
            background: #007bff;
            color: white;
            border-radius: 5px;
            text-decoration: none;
            margin-top: 10px;
        }
        .btn:hover {
            background: #0056b3;
        }
    </style>
</head>
<body>

<h1>All Products</h1>
<a class="btn" href="${pageContext.request.contextPath}/products/add">➕ Add New Product</a>

<div class="container">
    <c:forEach var="product" items="${products}">
        <div class="card">
            <c:if test="${not empty product.imageUrl}">
                <img src="${product.imageUrl}" alt="${product.name}">
            </c:if>
            <div class="product-name">${product.name}</div>
            <div class="price">₹${product.price}</div>
            <div class="description">${product.description}</div>
            <div class="category">Category: ${product.category}</div>
            <a href="${pageContext.request.contextPath}/cart/add/${product.id}" class="btn">Add to Cart</a>
        </div>
    </c:forEach>
</div>

</body>
</html>
