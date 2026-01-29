package org.nishgrid.clienterp.repository;

import org.nishgrid.clienterp.model.BackupLog;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.domain.Sort;

import java.util.List;

public interface BackupLogRepository extends JpaRepository<BackupLog, Long> {
    List<BackupLog> findAllByClientId(Integer clientId, Sort sort);
}