package com.java.service;

import java.util.List;
import java.util.Optional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.java.model.Employee;
import com.java.repo.EmployeeRepo;
@Service
public class EmployeeService {
	@Autowired
 private EmployeeRepo repo;
	public Employee saveEmployee(Employee employee) {
		return repo.save(employee);
		
	}
	public boolean existByEmailAndPassword(String email, String password) {
	
		return repo.existsByEmailAndPassword(email, password);
	}
	public List<Employee> findAll() {
	
		return repo.findAll();
	}
	public void deleteById(int id) {
		// TODO Auto-generated method stub
		repo.deleteById(id);
	}
	public Employee findById(int id) {
		// TODO Auto-generated method stub
		return repo.findById(id).orElse(null);
	}
	public Employee findBYEmailAndPassword(String email, String password) {
		// TODO Auto-generated method stu
		return repo.findByEmailAndPassword(email, password).orElse(null);
	}
		


}
