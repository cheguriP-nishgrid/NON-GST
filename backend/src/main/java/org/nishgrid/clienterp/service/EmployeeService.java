package org.nishgrid.clienterp.service;

import jakarta.transaction.Transactional;
import org.nishgrid.clienterp.model.Employee;
import org.nishgrid.clienterp.repository.EmployeeRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Optional;

@Service
public class EmployeeService {

    @Autowired
    private EmployeeRepository repository;

    public Employee saveEmployee(Employee employee) {
        if (repository.existsByEmployeeCode(employee.getEmployeeCode())) {
            throw new IllegalArgumentException("Employee code already exists");
        }
        return repository.save(employee);
    }


    public String generateNextEmployeeCode() {
        long count = repository.count() + 1;
        return String.format("Emp-%02d", count);
    }


    public List<Employee> getAllEmployees() {
        return repository.findAll();
    }

    // New service method for searching
    public List<Employee> searchEmployees(String query) {
        if (query == null || query.trim().isEmpty()) {
            return List.of();
        }
        return repository.searchEmployees(query);
    }

    public Optional<Employee> getEmployeeById(Integer id) {
        return repository.findById(id);
    }

    public Employee updateEmployee(Integer id, Employee updatedEmployee) {
        return repository.findById(id).map(existing -> {
            // You can selectively update fields here:
            existing.setFullName(updatedEmployee.getFullName());
            existing.setGender(updatedEmployee.getGender());
            existing.setDob(updatedEmployee.getDob());
            existing.setDoj(updatedEmployee.getDoj());
            existing.setDepartment(updatedEmployee.getDepartment());
            existing.setDesignation(updatedEmployee.getDesignation());
            existing.setMobileNumber1(updatedEmployee.getMobileNumber1());
            existing.setMobileNumber2(updatedEmployee.getMobileNumber2());
            existing.setEmail(updatedEmployee.getEmail());
            existing.setAadhaarNumber(updatedEmployee.getAadhaarNumber());
            existing.setPanCardNumber(updatedEmployee.getPanCardNumber());
            existing.setAadhaarCardDocument(updatedEmployee.getAadhaarCardDocument());
            existing.setPanCardDocument(updatedEmployee.getPanCardDocument());
            existing.setAddress(updatedEmployee.getAddress());
            existing.setStatus(updatedEmployee.getStatus());
            existing.setPhoto(updatedEmployee.getPhoto());
            existing.setFingerPrint(updatedEmployee.getFingerPrint());
            return repository.save(existing);
        }).orElseThrow(() -> new IllegalArgumentException("Employee not found with ID: " + id));
    }

    @Transactional
    public void deleteEmployee(Integer id) {
        // 1. Check if the employee exists before trying to delete
        if (!repository.existsById(id)) {
            throw new IllegalArgumentException("Employee not found with ID: " + id);
        }

    }
}
