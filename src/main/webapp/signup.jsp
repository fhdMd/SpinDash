<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<link href="${pageContext.request.contextPath}/css/styles.css"
	rel="stylesheet" type="text/css">
<meta charset="UTF-8" />
<meta name="viewport" content="width=device-width, initial-scale=1.0" />
<title>Sign Up</title>
</head>
<body>
	<header>
		<nav><a href="${pageContext.request.contextPath}/home" class="logo">SPINDASH</a></nav>
	</header>
	<div class="auth-wrapper">
		<div class="auth-card">
			<h1>Sign up</h1>
			<p class="auth-subtitle">Create your account.</p>
			<% if ("exists".equals(request.getParameter("error"))) { %>
			<p class="alert alert-error">An account with this email already exists.</p>
			<% } else if ("invalid".equals(request.getParameter("error"))) { %>
			<p class="alert alert-error">Please check your details and matching passwords.</p>
			<% } %>
			<br />
			<form class="auth-form" action="${pageContext.request.contextPath}/signup" method="post" onsubmit="var b=this.querySelector('input[type=submit]');if(b){b.disabled=true;}">
				<input type="text" placeholder="Enter Name" name="username" required />
				<input type="email" placeholder="Enter Email" name="email" required />
				<input type="text" placeholder="Enter Address" name="address" />
				<input type="tel" placeholder="Enter Phone Number" name="phonenumber" pattern="[0-9]{10,15}" title="Digits only, 10 to 15" />
				<input type="password" placeholder="Enter Password" name="password" required />
				<input type="password" placeholder="Confirm Password" name="cpassword" required />
				<input type="submit" value="REGISTER" />
			</form>
			<p class="auth-footer">Already have an account? <a href="${pageContext.request.contextPath}/login.jsp">Log in here</a></p>
		</div>
	</div>
	<%@ include file="/WEB-INF/views/footer.jsp" %>
