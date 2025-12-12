package com.java.repo;

import java.util.Optional;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import com.java.model.Employee;
@Repository
public interface EmployeeRepo  extends JpaRepository<Employee, Integer>{
	public boolean existsByEmailAndPassword(String email,String password);

	public Optional<Employee>findByEmailAndPassword(String email,String password);
	
	

}
