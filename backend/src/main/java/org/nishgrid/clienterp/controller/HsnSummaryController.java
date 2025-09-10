package org.nishgrid.clienterp.controller.api;

import org.nishgrid.clienterp.model.HsnSummary;
import org.nishgrid.clienterp.service.HsnSummaryService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;
import java.util.List;

@RestController
@RequestMapping("/api/hsn-summary")
public class HsnSummaryController {

    @Autowired
    private HsnSummaryService hsnSummaryService;

    @GetMapping
    public List<HsnSummary> getHsnSummary(@RequestParam(required = false) String month) {
        return hsnSummaryService.getSummaries(month);
    }
}