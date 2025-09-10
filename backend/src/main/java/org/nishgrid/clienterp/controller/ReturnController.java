package org.nishgrid.clienterp.controller.api; // Use a different package than your JavaFX controller

import org.nishgrid.clienterp.dto.ReturnRequestDTO;
import org.nishgrid.clienterp.model.SalesReturn;
import org.nishgrid.clienterp.service.ReturnService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/api/returns")
public class ReturnController {

    @Autowired
    private ReturnService returnService;

    @PostMapping
    public ResponseEntity<SalesReturn> createReturn(@RequestBody ReturnRequestDTO returnRequestDTO) {
        SalesReturn createdReturn = returnService.processReturn(returnRequestDTO);
        return new ResponseEntity<>(createdReturn, HttpStatus.CREATED);
    }
}