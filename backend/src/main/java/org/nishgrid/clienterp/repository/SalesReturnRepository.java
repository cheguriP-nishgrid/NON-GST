package org.nishgrid.clienterp.repository;

import org.nishgrid.clienterp.model.SalesReturn;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

@Repository
public interface SalesReturnRepository extends JpaRepository<SalesReturn, Long> {
}