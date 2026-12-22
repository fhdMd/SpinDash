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
    List<Game> list = (List<Game>) session.getAttribute("platGameList");
    if (list == null) {
        list = Collections.emptyList();
    }
    %>
    <div class="content">
      <div class="page-header"><h1 class="page-title"><%=HtmlUtils.htmlEscape(String.valueOf(session.getAttribute("platform")))%> games</h1></div>
      <% if (list.isEmpty()) { %>
      <div class="empty-state"><h2>Nothing here yet</h2><p>Browse the games and add some.</p><a class="btn-primary" href="${pageContext.request.contextPath}/home">Browse games</a></div>
      <% } %>
      <div class="img-grid">
         <% for (Game g : list) {
            String safeTitle = HtmlUtils.htmlEscape(g.getTitle() == null ? "" : g.getTitle());
            String safePlatform = HtmlUtils.htmlEscape(g.getPlatform() == null ? "" : g.getPlatform());
            String encodedPlatform = UriUtils.encodePathSegment(g.getPlatform() == null ? "" : g.getPlatform(), StandardCharsets.UTF_8);
            String encodedImg = UriUtils.encodePathSegment(g.getImgPath() == null ? "" : g.getImgPath(), StandardCharsets.UTF_8);
         %>
        	<div class="img-cell">
            <div class="product">
              <a class="product-link" href="${pageContext.request.contextPath}/game/<%=g.getGameId()%>">
                <div class="product-thumb"><img src="${pageContext.request.contextPath}/game-img/<%=encodedImg%>" alt="<%=safeTitle%>" /></div>
                <p class="game-name"><%=safeTitle%></p>
                <p class="price">&#8377;<%=String.format("%,.0f", g.getPrice())%></p>
              </a>
              <div class="product-footer">
                <a href="${pageContext.request.contextPath}/platform/<%=encodedPlatform%>" class="platform"><%=safePlatform%></a>
              </div>
            </div>
        </div>
        <% } %>
        </div>
        </div>
    <%@ include file="footer.jsp" %>
