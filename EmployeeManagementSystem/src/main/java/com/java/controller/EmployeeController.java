package com.java.controller;

import java.util.List;
import java.util.Optional;

import org.aspectj.lang.annotation.SuppressAjWarnings;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.Mapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.ModelAndView;

import com.java.model.Employee;
import com.java.service.EmployeeService;

import ch.qos.logback.core.model.Model;
import jakarta.servlet.http.HttpSession;

@Controller

public class EmployeeController {
	@Autowired
	private EmployeeService service;
	@RequestMapping("/saveuser")
	
	public ModelAndView saveEmployee(@ModelAttribute Employee employee) {
		Employee emp=service.saveEmployee(employee);
		
		ModelAndView mav = new ModelAndView("register.jsp");
		if(emp != null) {
			mav.addObject("status","employee resistered sucessfully");
			
		}
		else{
			mav.addObject("status","employee resistered failed");
		}
		return mav;
	}
	@RequestMapping("/emplogin")
	public ModelAndView login(@RequestParam String email,@RequestParam String password,HttpSession session) {
		boolean validate = service.existByEmailAndPassword(email,password);
		ModelAndView mav;
		if(email.equals("admin@code.com")&&password.equals("admin@cg")) {
			mav = new ModelAndView("admin.jsp");
			session.setAttribute("email", email);
		}
		else {
			if(validate) {
				mav=new ModelAndView("view");
				session.setAttribute("email", email);
			}
			else {
				mav=new ModelAndView("login.jsp");
				mav.addObject("employee","Invalid Creds");
			}
		}
		return mav;
		
	}
	@RequestMapping ("/findAll")
	public ModelAndView findAllEmployees(@ModelAttribute Employee employee) {
		List<Employee> em =service.findAll();
		ModelAndView mav =new ModelAndView("viewemps.jsp");
		mav.addObject("em",em);
		return mav;
	}
	@RequestMapping("/delete")
	public ModelAndView deleteById(@RequestParam int id){
		service.deleteById(id);
		ModelAndView mav = new ModelAndView("findAll");
		return mav;
		
	}
	@RequestMapping("/edituser")
	public ModelAndView updateEmployees(@ModelAttribute Employee employee) {
		Employee em =service.saveEmployee(employee);
		ModelAndView mav =new ModelAndView("findAll");
		mav.addObject("employee",em);
		return mav;
	}
	@RequestMapping("/search")
	public ModelAndView findById(@RequestParam int id) {
		Employee emp = service.findById(id);
		
		
			if(emp!=null) {
				ModelAndView mav=new ModelAndView("viewemp.jsp");
				mav.addObject("employee",emp);
				return mav;
				
			}
			else {
				ModelAndView mav=new ModelAndView("search.jsp");
				mav.addObject("employee","Invalid Id");
			
				return mav;
				
		}
	}	
	@RequestMapping("/emplogout")
	public ModelAndView logout(HttpSession session) {
		session.invalidate();
		ModelAndView mav = new ModelAndView("login.jsp");
				return mav;
		
	}
	@RequestMapping("/view")
	public ModelAndView viewProfile(@RequestParam String email,@RequestParam String password) {
		Employee em = service.findBYEmailAndPassword(email,password);
		
		
			if(em!=null) {
				ModelAndView mav=new ModelAndView("userprofile.jsp");
				mav.addObject("employee",em);
				return mav;
				
			}
			else {
				ModelAndView mav=new ModelAndView("login.jsp");
				mav.addObject("employee","Invalid Id");
			
				return mav;
				
		}
	}	
		
		
	}


