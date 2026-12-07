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
    <div class="content new-user">
      <h1>ORDERS</h1>
      <% if ("true".equals(request.getParameter("placed"))) { %>
      <p class="text-advice">Order placed successfully! Thank you for shopping with SpinDash.</p>
      <% } %>
      <br />
      <% if (orders.isEmpty()) { %>
      <p class="text-advice">You have no orders yet.</p>
      <% } else { %>
      <table>
        <tr class="footer-heading">
          <td>Order #</td>
          <td>Items</td>
          <td>Count</td>
          <td>Total (INR)</td>
          <td>Date</td>
        </tr>
        <% for (PurchaseOrder o : orders) { %>
        <tr>
          <td><%=o.getOrderid()%></td>
          <td><%=HtmlUtils.htmlEscape(o.getItemsSummary() == null ? "" : o.getItemsSummary())%></td>
          <td><%=o.getItemCount()%></td>
          <td><%=o.getTotal()%></td>
          <td><%=HtmlUtils.htmlEscape(String.valueOf(o.getCreatedAt()))%></td>
        </tr>
        <% } %>
      </table>
      <% } %>
    </div>
<%@ include file="footer.jsp" %>
