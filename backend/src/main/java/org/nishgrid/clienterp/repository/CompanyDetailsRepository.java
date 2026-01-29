package org.nishgrid.clienterp.repository;

import org.nishgrid.clienterp.model.CompanyDetails;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Modifying;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;

@Repository
public interface CompanyDetailsRepository extends JpaRepository<CompanyDetails, Long> {

    Optional<CompanyDetails> findByActiveAndClientId(boolean active, Integer clientId);

    List<CompanyDetails> findAllByClientId(Integer clientId);

    Optional<CompanyDetails> findByIdAndClientId(Long id, Integer clientId);

    boolean existsByIdAndClientId(Long id, Integer clientId);

    @Modifying
    @Query("UPDATE CompanyDetails c SET c.active = false WHERE c.clientId = :clientId")
    void deactivateAllByClientId(@Param("clientId") Integer clientId);
}