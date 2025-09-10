package org.nishgrid.clienterp.repository;

import org.nishgrid.clienterp.model.HsnSummary;
import org.springframework.data.jpa.repository.JpaRepository;
import java.util.List;

public interface HsnSummaryRepository extends JpaRepository<HsnSummary, Long> {
    List<HsnSummary> findByMonth(String month);
}