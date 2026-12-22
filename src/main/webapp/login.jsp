<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<link href="${pageContext.request.contextPath}/css/styles.css"
	rel="stylesheet" type="text/css">
<meta charset="UTF-8" />
<meta name="viewport" content="width=device-width, initial-scale=1.0" />
<title>Log In</title>
</head>
<body>
	<header>
		<nav><a href="${pageContext.request.contextPath}/home" class="logo">SPINDASH</a></nav>
	</header>
	<div class="auth-wrapper">
		<div class="auth-card">
			<h1>Log in</h1>
			<p class="auth-subtitle">Welcome back.</p>
			<% if (request.getParameter("error") != null) { %>
			<p class="alert alert-error">Invalid email or password.</p>
			<% } %>
			<br />
			<form class="auth-form" action="${pageContext.request.contextPath}/login" method="post" onsubmit="var b=this.querySelector('input[type=submit]');if(b){b.disabled=true;}">
				<input type="text" placeholder="Enter Email" name="email" required />
				<input type="password" placeholder="Enter Password" name="password" required />
				<input type="submit" value="LOG IN" />
			</form>
			<p class="auth-footer">Don't have an account? <a href="${pageContext.request.contextPath}/signup.jsp">Register here</a></p>
		</div>
	</div>
	<%@ include file="/WEB-INF/views/footer.jsp" %>
