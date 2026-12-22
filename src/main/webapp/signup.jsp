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
		<h1><a href="${pageContext.request.contextPath}/home">SPINDASH</a></h1>
	</header>
	<div class="new-user">
		<div class="content">
			<h1>SIGN UP</h1>
			<% if ("exists".equals(request.getParameter("error"))) { %>
			<p class="text-advice">An account with this email already exists.</p>
			<% } else if ("invalid".equals(request.getParameter("error"))) { %>
			<p class="text-advice">Please check your details and matching passwords.</p>
			<% } %>
			<br />
			<form action="${pageContext.request.contextPath}/signup" method="post" onsubmit="var b=this.querySelector('input[type=submit]');if(b){b.disabled=true;}">
				<input type="text" placeholder="Enter Name" name="username" required /><br />
				<br /> <input type="email" placeholder="Enter Email" name="email" required /><br />
				<br /> <input type="text" placeholder="Enter Address"
					name="address" /><br /> <br /> <input type="tel"
					placeholder="Enter Phone Number" name="phonenumber" pattern="[0-9]{10,15}" title="Digits only, 10 to 15" /><br /> <br />
				<input type="password" placeholder="Enter Password" name="password" required /><br />
				<br /> <input type="password" placeholder="Confirm Password"
					name="cpassword" required /><br /> <br /> <input type="submit"
					value="REGISTER" />
			</form>
			<br />
			<p class="text-advice">Already have an account?</p>
			<a href="${pageContext.request.contextPath}/login.jsp">Log in here</a> <br /> <br /> <br />
		</div>
	</div>
	<%@ include file="/WEB-INF/views/footer.jsp" %>
