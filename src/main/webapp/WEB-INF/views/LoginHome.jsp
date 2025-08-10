<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ page isELIgnored="false"%>
<html>
<head>
    <title>Hospital Management System</title>
    <link rel="stylesheet" href="<c:url value='/static/css/style.css'/>">
    <script src="<c:url value='/static/js/LoginHomeSlideshow.js'/>"></script>
</head>
<body>

<div class="header">
    <div class="left">
        <div class="datetime">${dateTime}</div>
        <!-- Logo from mapped /images/ -->
        <img src="<c:url value='/images/logo.png'/>" class="logo" alt="Hospital Logo"/>
    </div>
    <div class="right">
        <!-- Login icon from mapped /images/ -->
         <button type="submit" class="login-btn">Login as Employee<img src="<c:url value='/images/key.jpg'/>" class="icon"/></button>
        <div class="nav">
            <a href="#">Home</a>
            <a href="#">Emergency Service</a>
            <a href="#">Customer Support</a>
        </div>
    </div>
</div>

<div class="slideshow-container">
    <c:forEach var="img" items="${images}" varStatus="status">
        <img class="mySlides"
             src="<c:url value='/images/${img}'/>"
             style="${status.index == 0 ? '' : 'display:none'}" />
    </c:forEach>
</div>

</body>
</html>
