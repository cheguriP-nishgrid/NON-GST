package org.nishgrid.clienterp.controller.api;

import org.nishgrid.clienterp.dto.ExchangeRequestDTO;
import org.nishgrid.clienterp.model.SalesExchange;
import org.nishgrid.clienterp.service.ExchangeService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/api/exchanges")
public class ExchangeController {

    @Autowired
    private ExchangeService exchangeService;

    @PostMapping
    public ResponseEntity<SalesExchange> createExchange(@RequestBody ExchangeRequestDTO exchangeRequestDTO) {
        SalesExchange createdExchange = exchangeService.processExchange(exchangeRequestDTO);
        return new ResponseEntity<>(createdExchange, HttpStatus.CREATED);
    }
}