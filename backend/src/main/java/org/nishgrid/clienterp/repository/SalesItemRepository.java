package org.nishgrid.clienterp.repository;


import org.nishgrid.clienterp.model.SalesItem;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

import java.util.List;
import java.util.Optional;

public interface SalesItemRepository extends JpaRepository<SalesItem, Long> {


    List<SalesItem> findByInvoice_InvoiceIdAndInvoice_ClientId(Long invoiceId, Integer clientId);

    Optional<Object> findBySalesItemIdAndClientId(Long salesItemId, Integer clientId);
}