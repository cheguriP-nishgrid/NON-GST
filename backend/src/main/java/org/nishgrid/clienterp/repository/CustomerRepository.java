package org.nishgrid.clienterp.repository;



import org.nishgrid.clienterp.model.Customer;
import org.springframework.data.jpa.repository.JpaRepository;

public interface CustomerRepository extends JpaRepository<Customer, Long> {
}

