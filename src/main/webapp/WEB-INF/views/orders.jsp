<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.util.Collections" %>
<%@ page import="java.util.List" %>
<%@ page import="org.springframework.web.util.HtmlUtils" %>
<%@ page import="com.spindash.entity.PurchaseOrder" %>
<%@ include file="header.jsp" %>
    <%
    @SuppressWarnings("unchecked")
    List<PurchaseOrder> orders = (List<PurchaseOrder>) session.getAttribute("orderList");
    if (orders == null) {
        orders = Collections.emptyList();
    }
    %>
    <div class="content">
      <div class="page-header"><h1 class="page-title">Your orders</h1></div>
      <% if ("true".equals(request.getParameter("placed"))) { %>
      <div class="alert alert-success">Order placed successfully! Thank you for shopping with SpinDash.</div>
      <% } %>
      <% if (orders.isEmpty()) { %>
      <div class="empty-state"><h2>No orders yet</h2><p>Your orders will show up here.</p><a class="btn-primary" href="${pageContext.request.contextPath}/home">Browse games</a></div>
      <% } else { %>
      <div class="orders-card"><table class="orders-table">
        <thead><tr><th>Order #</th><th>Items</th><th>Count</th><th>Total</th><th>Date</th></tr></thead>
        <tbody>
        <% for (PurchaseOrder o : orders) { %>
        <tr>
          <td><%=o.getOrderid()%></td>
          <td><%=HtmlUtils.htmlEscape(o.getItemsSummary() == null ? "" : o.getItemsSummary())%></td>
          <td><%=o.getItemCount()%></td>
          <td class="order-total">&#8377;<%=String.format("%,.0f", o.getTotal())%></td>
          <td class="order-date"><%=String.valueOf(o.getCreatedAt()).substring(0, 10)%></td>
        </tr>
        <% } %>
        </tbody>
      </table></div>
      <% } %>
    </div>
<%@ include file="footer.jsp" %>
