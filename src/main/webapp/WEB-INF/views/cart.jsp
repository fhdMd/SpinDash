<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.nio.charset.StandardCharsets" %>
<%@ page import="java.util.Collections" %>
<%@ page import="java.util.List" %>
<%@ page import="org.springframework.web.util.HtmlUtils" %>
<%@ page import="org.springframework.web.util.UriUtils" %>
<%@ page import="com.spindash.entity.Game" %>
<%@ include file="header.jsp" %>
    <%
    @SuppressWarnings("unchecked")
    List<Game> list = (List<Game>) session.getAttribute("cartList");
    if (list == null) {
        list = Collections.emptyList();
    }
    float subtotal = 0;
    %>
    <div class="content">
      <div class="img-grid">
        <% for (Game g : list) {
            String safeTitle = HtmlUtils.htmlEscape(g.getTitle() == null ? "" : g.getTitle());
            String safePlatform = HtmlUtils.htmlEscape(g.getPlatform() == null ? "" : g.getPlatform());
            String encodedPlatform = UriUtils.encodePathSegment(g.getPlatform() == null ? "" : g.getPlatform(), StandardCharsets.UTF_8);
            String encodedImg = UriUtils.encodePathSegment(g.getImgPath() == null ? "" : g.getImgPath(), StandardCharsets.UTF_8);
        %>
        	<div class="img-cell">
            <div class="product">
              <a href="${pageContext.request.contextPath}/game/<%=g.getGameId()%>">
                <img src="${pageContext.request.contextPath}/game-img/<%=encodedImg%>" alt="<%=safeTitle%>" />
                <p class="game-name">
                  <%=safeTitle%>
                </p>
                <p class="price"><%=(float)g.getPrice()%></p>
              </a>
              <a href="${pageContext.request.contextPath}/platform/<%=encodedPlatform%>" class="platform">
              <%=safePlatform%>
              </a>
            </div>
        </div>
        	<%
        	subtotal += g.getPrice();
        }
       %>
        </div>
    </div>
<% if (!list.isEmpty()) { %>
    <div class="payment">
    	<p class="">Subtotal</p><br />
    	<p class="amount"> <%=subtotal%></p>
    	<form action="${pageContext.request.contextPath}/checkout" method="post">
    		<input type="submit" value="Pay Now">
    	</form>
    </div>
<% } %>
   <%@ include file="footer.jsp" %>
