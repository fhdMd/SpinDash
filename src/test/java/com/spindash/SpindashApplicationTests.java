package com.spindash;

import static org.hamcrest.Matchers.greaterThanOrEqualTo;
import static org.hamcrest.Matchers.hasSize;
import static org.junit.jupiter.api.Assertions.assertNotEquals;
import static org.junit.jupiter.api.Assertions.assertTrue;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.delete;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.get;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.post;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.put;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.jsonPath;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.model;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.redirectedUrl;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.request;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.view;

import java.util.List;

import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.autoconfigure.web.servlet.AutoConfigureMockMvc;
import org.springframework.boot.test.context.SpringBootTest;
import org.springframework.http.MediaType;
import org.springframework.mock.web.MockHttpSession;
import org.springframework.test.context.TestPropertySource;
import org.springframework.test.web.servlet.MockMvc;
import org.springframework.transaction.annotation.Transactional;

import com.spindash.entity.Game;
import com.spindash.entity.User;
import com.spindash.services.GameServices;
import com.spindash.services.UserServices;

@SpringBootTest
@AutoConfigureMockMvc
@Transactional
@TestPropertySource(properties = "app.admin.token=test-admin-secret")
class SpindashApplicationTests {

	@Autowired
	MockMvc mockMvc;

	@Autowired
	GameServices gameServices;

	@Autowired
	UserServices userServices;

	@Test
	void contextLoadsAndHealthIsUp() throws Exception {
		mockMvc.perform(get("/actuator/health"))
				.andExpect(status().isOk())
				.andExpect(jsonPath("$.status").value("UP"));
	}

	@Test
	void publicRoutesRender() throws Exception {
		mockMvc.perform(get("/"))
				.andExpect(status().isOk())
				.andExpect(view().name("index"));

		mockMvc.perform(get("/home"))
				.andExpect(status().isOk())
				.andExpect(view().name("home"))
				.andExpect(model().attribute("platforms", hasSize(greaterThanOrEqualTo(5))))
				.andExpect(request().sessionAttribute("gameList", hasSize(greaterThanOrEqualTo(15))));

		mockMvc.perform(get("/platform/Switch"))
				.andExpect(status().isOk())
				.andExpect(view().name("platform"))
				.andExpect(model().attribute("activePlatform", "Switch"))
				.andExpect(request().sessionAttribute("platform", "Switch"));

		List<Game> games = gameServices.getAll();
		int firstGameId = games.get(0).getGameId();
		mockMvc.perform(get("/game/" + firstGameId))
				.andExpect(status().isOk())
				.andExpect(view().name("entry"));

		mockMvc.perform(get("/game/-1"))
				.andExpect(status().is3xxRedirection())
				.andExpect(redirectedUrl("/home"));
	}

	@Test
	void protectedRoutesRedirectWhenLoggedOut() throws Exception {
		mockMvc.perform(get("/cart"))
				.andExpect(status().is3xxRedirection())
				.andExpect(redirectedUrl("/login.jsp"));

		mockMvc.perform(get("/wishlist"))
				.andExpect(status().is3xxRedirection())
				.andExpect(redirectedUrl("/login.jsp"));

		mockMvc.perform(get("/orders"))
				.andExpect(status().is3xxRedirection())
				.andExpect(redirectedUrl("/login.jsp"));

		mockMvc.perform(post("/checkout"))
				.andExpect(status().is3xxRedirection())
				.andExpect(redirectedUrl("/login.jsp"));

		mockMvc.perform(get("/cadd/1"))
				.andExpect(status().is3xxRedirection())
				.andExpect(redirectedUrl("/login.jsp"));
	}

	@Test
	void adminEndpointsRequireValidToken() throws Exception {
		String gameJson = "{\"imgPath\":\"test.jpg\",\"title\":\"Test Game\",\"price\":999,\"platform\":\"PC\"}";

		mockMvc.perform(put("/admin/game")
						.contentType(MediaType.APPLICATION_JSON)
						.content(gameJson))
				.andExpect(status().isUnauthorized());

		mockMvc.perform(put("/admin/game")
						.header("X-Admin-Token", "wrong-token")
						.contentType(MediaType.APPLICATION_JSON)
						.content(gameJson))
				.andExpect(status().isUnauthorized());

		mockMvc.perform(put("/admin/game")
						.header("X-Admin-Token", "test-admin-secret")
						.contentType(MediaType.APPLICATION_JSON)
						.content(gameJson))
				.andExpect(status().isOk());

		mockMvc.perform(delete("/admin/999999")
						.header("X-Admin-Token", "test-admin-secret"))
				.andExpect(status().isOk());
	}

	@Test
	void signupLoginCartWishlistCheckoutAndLogoutFlow() throws Exception {
		MockHttpSession session = new MockHttpSession();
		String uniqueEmail = "test_" + System.nanoTime() + "@example.com";

		mockMvc.perform(post("/signup")
						.session(session)
						.param("username", "TestPlayer")
						.param("email", uniqueEmail)
						.param("address", "123 Green Hill")
						.param("phonenumber", "9876543210")
						.param("password", "secret123")
						.param("cpassword", "secret123"))
				.andExpect(status().is3xxRedirection())
				.andExpect(redirectedUrl("/home"));

		// Duplicate email signup redirects cleanly without 500 error
		mockMvc.perform(post("/signup")
						.param("username", "TestPlayer2")
						.param("email", uniqueEmail)
						.param("address", "123 Green Hill")
						.param("phonenumber", "9876543210")
						.param("password", "secret123")
						.param("cpassword", "secret123"))
				.andExpect(status().is3xxRedirection())
				.andExpect(redirectedUrl("/signup.jsp?error=exists"));

		User savedUser = userServices.find(uniqueEmail);
		assertNotEquals("secret123", savedUser.getPassword());
		assertTrue(savedUser.getPassword().startsWith("$2"));

		int gameId = gameServices.getAll().get(0).getGameId();

		mockMvc.perform(get("/cadd/" + gameId).session(session))
				.andExpect(status().is3xxRedirection())
				.andExpect(redirectedUrl("/game/" + gameId));

		mockMvc.perform(get("/wadd/" + gameId).session(session))
				.andExpect(status().is3xxRedirection())
				.andExpect(redirectedUrl("/game/" + gameId));

		mockMvc.perform(get("/cart").session(session))
				.andExpect(status().isOk())
				.andExpect(view().name("cart"))
				.andExpect(request().sessionAttribute("cartList", hasSize(1)));

		mockMvc.perform(get("/wishlist").session(session))
				.andExpect(status().isOk())
				.andExpect(view().name("wishlist"))
				.andExpect(request().sessionAttribute("wishlist", hasSize(1)));

		mockMvc.perform(post("/checkout").session(session))
				.andExpect(status().is3xxRedirection())
				.andExpect(redirectedUrl("/orders?placed=true"));

		mockMvc.perform(get("/orders").session(session))
				.andExpect(status().isOk())
				.andExpect(view().name("orders"))
				.andExpect(request().sessionAttribute("orderList", hasSize(1)));

		mockMvc.perform(get("/cart").session(session))
				.andExpect(status().isOk())
				.andExpect(request().sessionAttribute("cartList", hasSize(0)));

		mockMvc.perform(get("/wremove/" + gameId).session(session))
				.andExpect(status().is3xxRedirection())
				.andExpect(redirectedUrl("/game/" + gameId));

		mockMvc.perform(get("/logout").session(session))
				.andExpect(status().is3xxRedirection())
				.andExpect(redirectedUrl("/home"));

		mockMvc.perform(post("/login")
						.param("email", "does_not_exist@example.com")
						.param("password", "wrong"))
				.andExpect(status().is3xxRedirection())
				.andExpect(redirectedUrl("/login.jsp?error=invalid"));

		mockMvc.perform(post("/login")
						.param("email", uniqueEmail)
						.param("password", "secret123"))
				.andExpect(status().is3xxRedirection())
				.andExpect(redirectedUrl("/home"));
	}
}
