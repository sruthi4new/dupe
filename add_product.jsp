<%@ taglib uri="http://www.springframework.org/tags/form" prefix="form" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Add Product - QuickPharma</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f4f4f4;
            margin: 0;
            padding: 0;
        }
        .container {
            width: 40%;
            margin: 50px auto;
            background: white;
            padding: 25px;
            border-radius: 8px;
            box-shadow: 0px 4px 8px rgba(0,0,0,0.1);
        }
        h2 {
            text-align: center;
            color: #088d99;
        }
        label {
            font-weight: bold;
        }
        input, select, textarea {
            width: 100%;
            padding: 8px;
            margin: 8px 0 15px 0;
            border: 1px solid #ccc;
            border-radius: 4px;
        }
        button {
            background-color: #088d99;
            color: white;
            padding: 10px;
            width: 100%;
            border: none;
            border-radius: 4px;
            font-size: 16px;
            cursor: pointer;
        }
        button:hover {
            background-color: #066f75;
        }
    </style>
</head>
<body>

<div class="container">
    <h2>Add New Product</h2>

    <form:form action="${pageContext.request.contextPath}/products/add" 
               modelAttribute="product" method="post">

        <label for="name">Product Name:</label>
        <form:input path="name" id="name" required="true" />

        <label for="description">Description:</label>
        <form:textarea path="description" id="description" rows="3" required="true" />

        <label for="price">Price:</label>
        <form:input path="price" id="price" type="number" step="0.01" required="true" />

        <label for="category">Category:</label>
        <form:select path="category" id="category">
            <form:option value="Medicines" label="Medicines" />
            <form:option value="Personal Care" label="Personal Care" />
            <form:option value="Vitamins" label="Vitamins" />
            <form:option value="Healthcare Devices" label="Healthcare Devices" />
        </form:select>

        <label for="imageUrl">Image URL:</label>
        <form:input path="imageUrl" id="imageUrl" type="url" placeholder="https://example.com/image.jpg" />

        <button type="submit">Add Product</button>
    </form:form>
</div>

</body>
</html>
