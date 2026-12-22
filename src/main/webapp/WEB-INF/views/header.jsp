<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.nio.charset.StandardCharsets" %>
<%@ page import="java.util.List" %>
<%@ page import="org.springframework.web.context.WebApplicationContext" %>
<%@ page import="org.springframework.web.context.support.WebApplicationContextUtils" %>
<%@ page import="org.springframework.web.util.HtmlUtils" %>
<%@ page import="org.springframework.web.util.UriUtils" %>
<%@ page import="com.spindash.services.GameServices" %>
<%
@SuppressWarnings("unchecked")
List<String> platforms = (List<String>) request.getAttribute("platforms");
if (platforms == null) {
    WebApplicationContext ctx = WebApplicationContextUtils.getWebApplicationContext(application);
    if (ctx != null) {
        platforms = ctx.getBean(GameServices.class).getPlatforms();
        request.setAttribute("platforms", platforms);
    }
}
%>
<!DOCTYPE html>
<html lang="en">
  <head>
    <link href="${pageContext.request.contextPath}/css/styles.css" rel="stylesheet" type="text/css">
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>SpinDash</title>
  </head>
  <body>
    <header>
      <nav>
        <a href="${pageContext.request.contextPath}/home" class="logo">SPINDASH</a>
        <div class="nav-links">
        <% if (session.getAttribute("user") == null) { %>
          <a href="${pageContext.request.contextPath}/login.jsp">LOG IN</a>
          <a href="${pageContext.request.contextPath}/signup.jsp" class="nav-cta">SIGN UP</a>
        <% } else { %>
          <a href="${pageContext.request.contextPath}/wishlist">WISHLIST</a>
          <a href="${pageContext.request.contextPath}/cart">CART</a>
          <a href="${pageContext.request.contextPath}/orders">ORDERS</a>
          <a href="${pageContext.request.contextPath}/logout">LOG OUT</a>
        <% } %>
        </div>
      </nav>
    </header>

    <div class="category">
      <%
      String activePlatform = (String) request.getAttribute("activePlatform");
      if (platforms != null) { for (String p : platforms) {
          String safeP = HtmlUtils.htmlEscape(p);
          String encodedP = UriUtils.encodePathSegment(p, StandardCharsets.UTF_8);
          boolean isSelected = activePlatform != null && activePlatform.equalsIgnoreCase(p);
      %>
      <a href="${pageContext.request.contextPath}/platform/<%=encodedP%>"<%= isSelected ? " class=\"selected\"" : "" %>><%=safeP%></a>
      <% } } %>
    </div>
