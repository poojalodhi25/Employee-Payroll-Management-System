package com.emp.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.RequestParam;

import com.emp.daoimpl.UserInfoDaoImpl;
import com.emp.pojo.UserInfo;

@Controller
public class UserController {

	private UserInfoDaoImpl daoimpl;
	@Autowired
	public void setDaoimpl(UserInfoDaoImpl daoimpl) {
		this.daoimpl = daoimpl;
	}
	
	@RequestMapping("/")
	public String indexpage() {
		return"index";
	}
	
	@RequestMapping("/reg")
	public String register() {
		return "reg";
	}
	
	@RequestMapping("/index")
	public String indexpage1() {
		return "index";
	}
	@RequestMapping(value="/checkuser" ,method = RequestMethod.POST)
	public String checkUser(@RequestParam("email")String email,
							@RequestParam("password")String pass,Model m,UserInfo u) {
		if(daoimpl.CheckUSer(u)) {
			m.addAttribute("email", u.getEmail());
			return"home";
		}
		else {
			return "index";
		}
	}
	
	@PostMapping(value="/adduser")
	public String Adduser(@RequestParam("email")String email,
							@RequestParam("password")String pass,Model m,UserInfo u) {
		if(daoimpl.AddUser(u)) {
			m.addAttribute("msg", "registered successfully");
			return "index";
		}
		else {
			return "reg";
		}
	}
}
