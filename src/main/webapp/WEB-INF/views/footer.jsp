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
String[][] footerRows = {
    {"<a href=\"" + ctxPath + "/home\">Home</a>", "Help/FAQ", "Track Order"},
    {"About Us", "Refund &amp; Return Policy", "<a href=\"" + ctxPath + "/cart\">Cart</a>"},
    {"", "Privacy Policy", "<a href=\"" + ctxPath + "/wishlist\">Wishlist</a>"},
    {"", "Terms and Conditions", "Address"},
    {"", "Shipping Policy", "<a href=\"" + ctxPath + "/orders\">Orders</a>"}
};
int totalRows = Math.max(platformCount, footerRows.length);
%>
<footer>
     <table>
			<tr class="footer-heading">
				<td>Products</td>
				<td>Company</td>
				<td>Customer Service</td>
				<td>Account</td>
			</tr>
			<% for (int i = 0; i < totalRows; i++) {
			    String p = (i < platformCount) ? footerPlatforms.get(i) : null;
			    String[] cols = (i < footerRows.length) ? footerRows[i] : new String[]{"", "", ""};
			%>
			<tr>
				<td><% if (p != null) { %><a href="<%=ctxPath%>/platform/<%=UriUtils.encodePathSegment(p, StandardCharsets.UTF_8)%>"><%=HtmlUtils.htmlEscape(p)%></a><% } %></td>
				<td><%=cols[0]%></td>
				<td><%=cols[1]%></td>
				<td><%=cols[2]%></td>
			</tr>
			<% } %>
		</table>
      <br />
      <table class="socials">
        <tr>
          <td>Connect with us</td>
          <td>
            <a href=""><img src="${pageContext.request.contextPath}/images/whatsapp.png" alt="WhatsApp" /></a>
          </td>
          <td>
            <a href=""><img src="${pageContext.request.contextPath}/images/facebook.png" alt="Facebook" /></a>
          </td>
          <td>
            <a href=""><img src="${pageContext.request.contextPath}/images/instagram.png" alt="Instagram" /></a>
          </td>
          <td>
            <a href=""><img src="${pageContext.request.contextPath}/images/x.png" alt="X" /></a>
          </td>
        </tr>
      </table>
    </footer>
  </body>
</html>
