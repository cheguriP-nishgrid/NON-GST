package org.nishgrid.clienterp.repository;

import org.nishgrid.clienterp.model.BankDetails;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;
import java.util.Optional;

public interface BankDetailsRepository extends JpaRepository<BankDetails, Long> {
    List<BankDetails> findByStatusAndClientId(BankDetails.Status status, Integer clientId);

    List<BankDetails> findAllByClientId(Integer clientId);

    Optional<BankDetails> findByBankIdAndClientId(Long bankId, Integer clientId);

    boolean existsByBankIdAndClientId(Long bankId, Integer clientId);
}