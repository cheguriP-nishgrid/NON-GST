package org.nishgrid.clienterp.dto;

public class SalesItemSelectionDTO {
    private Long id;
    private String name;
    private int quantityRemaining; // NEW FIELD

    // getters and setters
    public Long getId() { return id; }
    public void setId(Long id) { this.id = id; }

    public String getName() { return name; }
    public void setName(String name) { this.name = name; }

    public int getQuantityRemaining() { return quantityRemaining; }
    public void setQuantityRemaining(int quantityRemaining) { this.quantityRemaining = quantityRemaining; }
}
