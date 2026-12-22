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
List<String> footerPlatforms = (List<String>) request.getAttribute("platforms");
if (footerPlatforms == null) {
    WebApplicationContext ctx = WebApplicationContextUtils.getWebApplicationContext(application);
    if (ctx != null) {
        footerPlatforms = ctx.getBean(GameServices.class).getPlatforms();
    }
}
int platformCount = (footerPlatforms != null) ? footerPlatforms.size() : 0;
String ctxPath = request.getContextPath();
%>
<footer>
  <div class="footer-inner">
    <div class="footer-grid">
      <div class="footer-col"><h4>Products</h4><ul>
      <% for (int i = 0; i < platformCount; i++) { String p = footerPlatforms.get(i); %>
        <li><a href="<%=ctxPath%>/platform/<%=UriUtils.encodePathSegment(p, StandardCharsets.UTF_8)%>"><%=HtmlUtils.htmlEscape(p)%></a></li>
      <% } %>
      </ul></div>
      <div class="footer-col"><h4>Company</h4><ul><li><a href="<%=ctxPath%>/home">Home</a></li><li>About Us</li></ul></div>
      <div class="footer-col"><h4>Customer Service</h4><ul><li>Help/FAQ</li><li>Refund &amp; Return Policy</li><li>Privacy Policy</li><li>Terms and Conditions</li><li>Shipping Policy</li></ul></div>
      <div class="footer-col"><h4>Account</h4><ul><li><a href="<%=ctxPath%>/cart">Cart</a></li><li><a href="<%=ctxPath%>/wishlist">Wishlist</a></li><li><a href="<%=ctxPath%>/orders">Orders</a></li></ul></div>
    </div>
    <div class="footer-bottom">
      <span class="footer-brand">SpinDash</span>
      <div class="socials-list">
        <a href="#"><img src="${pageContext.request.contextPath}/images/whatsapp.png" alt="WhatsApp" /></a>
        <a href="#"><img src="${pageContext.request.contextPath}/images/facebook.png" alt="Facebook" /></a>
        <a href="#"><img src="${pageContext.request.contextPath}/images/instagram.png" alt="Instagram" /></a>
        <a href="#"><img src="${pageContext.request.contextPath}/images/x.png" alt="X" /></a>
      </div>
    </div>
  </div>
</footer>
  </body>
</html>
