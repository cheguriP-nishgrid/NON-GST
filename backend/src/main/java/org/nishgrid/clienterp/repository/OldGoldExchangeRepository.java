package org.nishgrid.clienterp.repository;

import org.nishgrid.clienterp.model.OldGoldExchange;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.time.LocalDate;
import java.util.List;
import java.util.Optional;

@Repository
public interface OldGoldExchangeRepository extends JpaRepository<OldGoldExchange, Long> {

    Optional<OldGoldExchange> findFirstByClientIdOrderByPurchaseBillNoDesc(Integer clientId);

    Optional<OldGoldExchange> findByPurchaseBillNoAndClientId(String purchaseBillNo, Integer clientId);

    List<OldGoldExchange> findAllByPurchaseDateBetweenAndClientId(LocalDate startDate, LocalDate endDate, Integer clientId);

    @Query("SELECT e FROM OldGoldExchange e WHERE e.purchaseDate BETWEEN :startDate AND :endDate AND e.clientId = :clientId AND (:status IS NULL OR :status = '' OR e.status = :status)")
    List<OldGoldExchange> findByDateRangeAndStatusAndClientId(
            @Param("startDate") LocalDate startDate,
            @Param("endDate") LocalDate endDate,
            @Param("clientId") Integer clientId,
            @Param("status") String status
    );
}