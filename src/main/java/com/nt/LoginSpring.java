package com.nt;

import javax.servlet.http.HttpSession;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.RequestParam;

@Controller
public class LoginSpring {

	@RequestMapping(value = "/login")
	public String login(@RequestParam String username, @RequestParam String password, Model model,
			HttpSession session) {
		if (username.equals(password)) {
			// valid user
			session.setAttribute("user", username);
			return "FirstPage";
		} else {
			// invalid user
			model.addAttribute("errorMsg", "enter correct data");
			return "login";
		}

	}

	@RequestMapping(value = "/login-page")
	public String loginForm() {
		return "login";
	}

}
