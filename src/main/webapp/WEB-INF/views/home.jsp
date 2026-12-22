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
    List<Game> list = (List<Game>) session.getAttribute("gameList");
    if (list == null) {
        list = Collections.emptyList();
    }
    %>
    <div class="content">
      <% if (!list.isEmpty()) { %>
      <section class="hero">
        <div class="hero-text">
          <h1>Pick your next game</h1>
          <p>PS5, PS4, Switch, Xbox and PC titles in one shop.</p>
          <a class="btn-primary" href="#games">Shop all games</a>
        </div>
        <div class="hero-covers">
        <% for (Game h : list.subList(0, Math.min(3, list.size()))) { %>
          <a href="${pageContext.request.contextPath}/game/<%=h.getGameId()%>"><img src="${pageContext.request.contextPath}/game-img/<%=UriUtils.encodePathSegment(h.getImgPath(), StandardCharsets.UTF_8)%>" alt="<%=HtmlUtils.htmlEscape(h.getTitle())%>" /></a>
        <% } %>
        </div>
      </section>
      <% } %>
      <div class="page-header" id="games"><h1 class="page-title">All games</h1></div>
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
