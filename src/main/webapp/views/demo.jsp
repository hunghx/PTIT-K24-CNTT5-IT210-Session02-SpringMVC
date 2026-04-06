<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page import="re.mvc.model.Student" %><%--
  Created by IntelliJ IDEA.
  User: a
  Date: 06/04/2026
  Time: 7:52 SA
  To change this template use File | Settings | File Templates.
--%>

<%-- Directive :  điều hướng (ko cần viết bằng tay) --%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%--Scriptlet : Code logic java --%>

<%--<%--%>
<%--    int a = 10;--%>
<%--    System.out.println(a);--%>
<%--    if (a == 10){--%>
<%--        System.out.println("a = 10");--%>
<%--    }--%>
<%--//--%>
<%--    for (int i = 0; i < a; i++) {--%>
<%--        System.out.println(i);--%>
<%--    }--%>
<%--    Student s = new Student(1,"Nguyen Van A", 20);--%>
<%--    System.out.println(s);--%>
<%--%>--%>

<%--Declaration code : Khai váo các thành phần --%>
<%--<%!--%>
<%--    private int status;--%>
<%--    public void printName(String name){--%>
<%--        System.out.println(name);--%>
<%--    }--%>
<%--    --%>
<%--%>--%>

<%--Expression : biểu thức (phải trả về 1 giá trị)--%>

<%-- Chú thích --%>

<html>
<head>
    <title>Title</title>
</head>
<body>
<%--<h1>Đây là trang demo <%=a+10%></h1>--%>
<%--Khi bấm vào thẻ a thì làm gì --%>
<c:if test="${age > 10}">
    <p>Hiển thị nếu điều kiện đúng</p>
    <p>Tuổi lớn hơn 10</p>
</c:if>
<c:if test="${!(age>10)}">
    <p>Hiển thị nếu điều kiện sai</p>
    <p>Tuổi bé hơn 10</p>
</c:if>

<%--Vòng lặp --%>

<c:forEach items="${list}" var="num">

    <li>${num}</li>
</c:forEach>

<a href="/submit?a=10">Gửi</a>
</body>
</html>
