package org.nishgrid.clienterp.controller;

import org.nishgrid.clienterp.dto.EmployeeIdCardDTO;
import org.nishgrid.clienterp.dto.EmployeeRegistrationRequest;
import org.nishgrid.clienterp.model.Employee;
import org.nishgrid.clienterp.model.SalaryStructure;
import org.nishgrid.clienterp.repository.EmployeeRepository;
import org.nishgrid.clienterp.service.EmployeeService;
import org.nishgrid.clienterp.service.SalaryStructureService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.server.ResponseStatusException;

import java.math.BigDecimal;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Optional;

@RestController
@RequestMapping("/api/employees")
public class EmployeeController {

    @Autowired
    private EmployeeService service;
    @Autowired
    private SalaryStructureService salaryStructureService;

   @Autowired
   private EmployeeRepository employeeRepository;
    @PostMapping
    public ResponseEntity<?> createEmployee(@RequestBody Employee employee) {
        try {
            Employee saved = service.saveEmployee(employee);
            Map<String, Object> response = new HashMap<>();
            response.put("success", true);
            response.put("message", "Employee registered successfully");
            response.put("employeeId", saved.getEmployeeId());
            return ResponseEntity.ok(response);
        } catch (IllegalArgumentException e) {
            Map<String, Object> response = new HashMap<>();
            response.put("success", false);
            response.put("message", e.getMessage());
            return ResponseEntity.badRequest().body(response);
        }
    }


    @GetMapping
    public List<Employee> getAllEmployees() {
        return service.getAllEmployees();
    }

    @PostMapping("/register")
    public ResponseEntity<?> registerEmployee(@RequestBody EmployeeRegistrationRequest request) {
        // Validate mandatory fields (basic)
        if (request.getFullName() == null || request.getDob() == null || request.getDepartment() == null ||
                request.getBasicSalary() == null || request.getHra() == null || request.getOtherAllowances() == null) {
            return ResponseEntity.badRequest().body(Map.of(
                    "success", false,
                    "message", "Required fields missing"
            ));
        }

        // Generate employee code
        String employeeCode = service.generateNextEmployeeCode();

        // Create and save Employee
        Employee employee = new Employee();
        employee.setEmployeeCode(employeeCode);
        employee.setFullName(request.getFullName());
        employee.setGender(request.getGender());
        employee.setDob(request.getDob());
        employee.setDoj(request.getDoj());
        employee.setDepartment(request.getDepartment());
        employee.setDesignation(request.getDesignation());
        employee.setMobileNumber1(Long.valueOf(request.getMobileNumber1()));
        employee.setMobileNumber2(Long.valueOf(request.getMobileNumber2()));
        employee.setEmail(request.getEmail());
        employee.setAadhaarNumber(Long.valueOf(request.getAadhaarNumber()));
        employee.setPanCardNumber(request.getPanCardNumber());
        employee.setAadhaarCardDocument(request.getAadhaarCardDocument());
        employee.setPanCardDocument(request.getPanCardDocument());
        employee.setAddress(request.getAddress());
        employee.setStatus(request.getStatus());
        employee.setPhoto(request.getPhoto());
        employee.setFingerPrint(request.getFingerPrint());

        Employee savedEmployee = service.saveEmployee(employee);  // Employee saved

        // Salary structure
        BigDecimal totalSalary = request.getBasicSalary()
                .add(request.getHra())
                .add(request.getOtherAllowances())
                .subtract(request.getPfDeduction())
                .subtract(request.getEsiDeduction())
                .subtract(request.getTdsDeduction());

        BigDecimal yearSalary = totalSalary.multiply(BigDecimal.valueOf(12));

        SalaryStructure salary = new SalaryStructure();
        salary.setEmployee(savedEmployee);
        salary.setBasicSalary(request.getBasicSalary());
        salary.setHra(request.getHra());
        salary.setOtherAllowances(request.getOtherAllowances());
        salary.setPfDeduction(request.getPfDeduction());
        salary.setEsiDeduction(request.getEsiDeduction());
        salary.setTdsDeduction(request.getTdsDeduction());
        salary.setTotalSalary(totalSalary);
        salary.setYearSalary(yearSalary);

        salaryStructureService.save(salary);

        return ResponseEntity.ok(Map.of(
                "success", true,
                "message", "Employee and salary registered successfully",
                "employeeCode", employeeCode
        ));
    }
    @GetMapping("/{id}")
    public ResponseEntity<?> getEmployeeById(@PathVariable("id") Integer id) {
        Optional<Employee> employeeOpt = service.getEmployeeById(id);

        if (employeeOpt.isPresent()) {
            return ResponseEntity.ok(employeeOpt.get());
        } else {
            return ResponseEntity.status(404).body(Map.of(
                    "success", false,
                    "message", "Employee not found with ID: " + id
            ));
        }
    }

    @GetMapping("/search")
    public ResponseEntity<List<Employee>> searchEmployees(@RequestParam("query") String query) {
        return ResponseEntity.ok(service.searchEmployees(query));
    }

    @GetMapping("/{employeeCode}")
    public ResponseEntity<Employee> getEmployeeById(@PathVariable String employeeCode) {
        // Placeholder implementation
        return ResponseEntity.ok().build();
    }
        @PutMapping("/{id}")
    public ResponseEntity<?> updateEmployee(@PathVariable("id") Integer id, @RequestBody Employee updatedEmployee) {
        try {
            Employee updated = service.updateEmployee(id, updatedEmployee);
            return ResponseEntity.ok(updated);
        } catch (IllegalArgumentException e) {
            return ResponseEntity.badRequest().body(Map.of(
                    "success", false,
                    "message", e.getMessage()
            ));
        }
    }
    @GetMapping("/idcard/{employeeCode}")
    public ResponseEntity<EmployeeIdCardDTO> getEmployeeIdCard(@PathVariable("employeeCode") String employeeCode) {
        Employee employee = employeeRepository.findByEmployeeCode(employeeCode)
                .orElseThrow(() -> new ResponseStatusException(HttpStatus.NOT_FOUND, "Employee not found"));

        EmployeeIdCardDTO dto = new EmployeeIdCardDTO(
                employee.getEmployeeCode(),
                employee.getFullName(),
                employee.getDesignation(),
                employee.getDepartment(),
                employee.getEmail(),
                String.valueOf(employee.getMobileNumber1()),
                employee.getPhoto(),
                employee.getDoj().toString()
        );

        return ResponseEntity.ok(dto);
    }

    @DeleteMapping("/{id}")
    public ResponseEntity<?> deleteEmployee(@PathVariable("id") Integer id) {
        try {
            // This service method should throw an exception if the employee is not found.
            // It should also handle deleting related data like SalaryStructure.
            service.deleteEmployee(id);

            Map<String, Object> response = new HashMap<>();
            response.put("success", true);
            response.put("message", "Employee with ID: " + id + " deleted successfully.");
            return ResponseEntity.ok(response);
        } catch (IllegalArgumentException e) { // Assuming the service throws this for a "not found" case.
            Map<String, Object> response = new HashMap<>();
            response.put("success", false);
            response.put("message", e.getMessage());
            // Return 404 Not Found if the resource to delete doesn't exist.
            return ResponseEntity.status(HttpStatus.NOT_FOUND).body(response);
        }
    }

}
