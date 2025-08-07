<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ page isELIgnored="false"%>
<html>
<head>
    <title>Hospital Management System</title>
    <link rel="stylesheet" href="<c:url value='/style/css/LoginHomeStyle.css'/>">
    <script src="<c:url value='/style/js/LoginHomeSlideshow.js'/>"></script>
</head>
<body>

<div class="header">
    <div class="left">
        <div class="datetime">${dateTime}</div>
        <img src="file:///${imagePath}/logo.png" class="logo" alt="Hospital Logo"/>
    </div>
    <div class="right">
        <div class="login"><img src="file:///${imagePath}/key.jpg" class="icon"/> Login</div>
        <div class="nav">
            <a href="#">Home</a>
            <a href="#">Emergency Service</a>
            <a href="#">Customer Support</a>
        </div>
    </div>
</div>

<div class="slideshow-container">
    <c:forEach var="img" items="${images}" varStatus="status">
        <img class="mySlides" src="file:///${imagePath}/${img}" style="${status.index == 0 ? '' : 'display:none'}" />
    </c:forEach>
</div>

</body>
</html>
