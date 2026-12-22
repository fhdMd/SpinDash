<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ include file="header.jsp"%>
<%@ page import="java.nio.charset.StandardCharsets"%>
<%@ page import="java.util.Map"%>
<%@ page import="org.springframework.web.util.HtmlUtils"%>
<%@ page import="org.springframework.web.util.UriUtils"%>
<%@ page import="com.spindash.entity.Game"%>
<%
Game game = (Game) session.getAttribute("game");
@SuppressWarnings("unchecked")
Map<Integer, Boolean> wishlistMap = (Map<Integer, Boolean>) session.getAttribute("wishlistMap");
@SuppressWarnings("unchecked")
Map<Integer, Boolean> cartMap = (Map<Integer, Boolean>) session.getAttribute("cartMap");
%>
<div class="content">
	<% if (game != null) {
	    String safeTitle = HtmlUtils.htmlEscape(game.getTitle() == null ? "" : game.getTitle());
	    String safePlatform = HtmlUtils.htmlEscape(game.getPlatform() == null ? "" : game.getPlatform());
	    String encodedPlatform = UriUtils.encodePathSegment(game.getPlatform() == null ? "" : game.getPlatform(), StandardCharsets.UTF_8);
	    String encodedImg = UriUtils.encodePathSegment(game.getImgPath() == null ? "" : game.getImgPath(), StandardCharsets.UTF_8);
	%>
	<div class="game-entry">
		<div class="game-img">
			<img
				src="${pageContext.request.contextPath}/game-img/<%=encodedImg%>"
				alt="<%=safeTitle%>" />
		</div>
		<div class="game-deet">
			<p class="game-name"><%=safeTitle%></p>
			<p class="price">&#8377;<%=String.format("%,.0f", game.getPrice())%></p>
			<p>
				<a
					href="${pageContext.request.contextPath}/platform/<%=encodedPlatform%>"
					class="platform"><%=safePlatform%></a>
			</p>
		<div class="game-actions">
			<% if (session.getAttribute("user") == null) { %>
				<a class="action-btn primary" href="${pageContext.request.contextPath}/login.jsp"><img src="${pageContext.request.contextPath}/images/cart.png" alt="" />Add to cart</a>
				<a class="action-btn" href="${pageContext.request.contextPath}/login.jsp"><img src="${pageContext.request.contextPath}/images/heart-e.png" alt="" />Add to wishlist</a>
			<% } else {
				boolean inWishlist = wishlistMap != null && Boolean.TRUE.equals(wishlistMap.get(game.getGameId()));
				boolean inCart = cartMap != null && Boolean.TRUE.equals(cartMap.get(game.getGameId()));
				if (inCart) { %>
				<a class="action-btn active" href="${pageContext.request.contextPath}/cremove/<%=game.getGameId()%>"><img src="${pageContext.request.contextPath}/images/cart.png" alt="" />Remove from cart</a>
				<% } else { %>
				<a class="action-btn primary" href="${pageContext.request.contextPath}/cadd/<%=game.getGameId()%>"><img src="${pageContext.request.contextPath}/images/cart.png" alt="" />Add to cart</a>
				<% }
				if (inWishlist) { %>
				<a class="action-btn active" href="${pageContext.request.contextPath}/wremove/<%=game.getGameId()%>"><img src="${pageContext.request.contextPath}/images/heart-f.png" alt="" />Remove from wishlist</a>
				<% } else { %>
				<a class="action-btn" href="${pageContext.request.contextPath}/wadd/<%=game.getGameId()%>"><img src="${pageContext.request.contextPath}/images/heart-e.png" alt="" />Add to wishlist</a>
				<% }
			} %>
			</div>
		</div>
	</div>
	<% } %>
</div>
<%@ include file="footer.jsp"%>
