<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%--
  Created by IntelliJ IDEA.
  User: a
  Date: 06/04/2026
  Time: 9:25 SA
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Danh sách động vật</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background: #f4f6f9;
            margin: 0;
            padding: 20px;
        }
        h1 {
            text-align: center;
            color: #333;
        }
        .animal-list {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(250px, 1fr));
            gap: 20px;
            margin-top: 30px;
        }
        .animal-card {
            background: #fff;
            border-radius: 10px;
            box-shadow: 0 4px 8px rgba(0,0,0,0.1);
            overflow: hidden;
            transition: transform 0.2s ease;
        }
        .animal-card:hover {
            transform: translateY(-5px);
        }
        .animal-card img {
            width: 100%;
            height: 180px;
            object-fit: cover;
        }
        .animal-info {
            padding: 15px;
        }
        .animal-info h2 {
            margin: 0;
            font-size: 20px;
            color: #2c3e50;
        }
        .animal-info p {
            margin: 8px 0;
            color: #555;
            font-size: 14px;
        }
        .price {
            font-weight: bold;
            color: #e74c3c;
        }
        .animal-info a {
            display: inline-block;
            margin-top: 10px;
            text-decoration: none;
            color: #3498db;
            font-weight: bold;
        }
        .animal-info a:hover {
            text-decoration: underline;
        }
    </style>
</head>
<body>
<h1>Danh sách động vật</h1>
<a href="/animals/add">Thêm mới</a>
<div class="animal-list">
    <c:forEach items="${animals}" var="ani">
        <div class="animal-card">
            <img src="${ani.url}" alt="${ani.name}">
            <div class="animal-info">
                <h2>${ani.name}</h2>
                <p>ID: ${ani.id}</p>
                <p>${ani.description}</p>
                <p class="price">Giá: ${ani.price}VND</p>
                <a>Xem chi tiết</a> <br>
                <a href="/animals/delete?id=${ani.id}" onclick="return confirm('Bạn có chắc chắn muốn xóa không')">Xóa</a><br>
                <a href="/animals/edit?id=${ani.id}">Cập nhật</a>
            </div>
        </div>
    </c:forEach>


</div>
</body>
</html>
