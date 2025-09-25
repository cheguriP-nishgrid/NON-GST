package org.nishgrid.clienterp.repository;
import org.nishgrid.clienterp.model.SalesReturn;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface SalesReturnRepository extends JpaRepository<SalesReturn, Long> {
    boolean existsBySalesItem_SalesItemId(@Param("salesItemId") Long salesItemId);

    List<SalesReturn> findBySalesItem_SalesItemId(@Param("salesItemId") Long salesItemId);
}
