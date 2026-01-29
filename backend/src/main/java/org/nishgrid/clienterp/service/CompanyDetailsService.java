package org.nishgrid.clienterp.service;

import jakarta.persistence.EntityNotFoundException;
import org.nishgrid.clienterp.model.CompanyDetails;
import org.nishgrid.clienterp.repository.CompanyDetailsRepository;
import org.nishgrid.clienterp.security.AuthContext;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;
import java.util.Optional;

@Service
public class CompanyDetailsService {

    @Autowired
    private CompanyDetailsRepository companyDetailsRepository;

    @Transactional(readOnly = true)
    public Optional<CompanyDetails> getActiveCompanyDetails() {
        Integer clientId = AuthContext.getCurrentClientId();
        return companyDetailsRepository.findByActiveAndClientId(true, clientId);
    }

    @Transactional(readOnly = true)
    public List<CompanyDetails> getAllCompanyDetails() {
        Integer clientId = AuthContext.getCurrentClientId();
        return companyDetailsRepository.findAllByClientId(clientId);
    }

    @Transactional(readOnly = true)
    public CompanyDetails getCompanyDetailsById(Long id) {
        Integer clientId = AuthContext.getCurrentClientId();
        return companyDetailsRepository.findByIdAndClientId(id, clientId)
                .orElseThrow(() -> new EntityNotFoundException("CompanyDetails not found with id: " + id));
    }

    @Transactional
    public CompanyDetails createCompanyDetails(CompanyDetails companyDetails) {
        Integer clientId = AuthContext.getCurrentClientId();

        if (companyDetails.isActive()) {
            companyDetailsRepository.deactivateAllByClientId(clientId);
        }

        companyDetails.setId(null);
        companyDetails.setClientId(clientId);
        return companyDetailsRepository.save(companyDetails);
    }

    @Transactional
    public CompanyDetails updateCompanyDetails(Long id, CompanyDetails detailsToUpdate) {
        Integer clientId = AuthContext.getCurrentClientId();
        CompanyDetails existingDetails = companyDetailsRepository.findByIdAndClientId(id, clientId)
                .orElseThrow(() -> new EntityNotFoundException("CompanyDetails not found with id: " + id));

        if (detailsToUpdate.isActive()) {
            companyDetailsRepository.deactivateAllByClientId(clientId);
        }

        existingDetails.setCompanyName(detailsToUpdate.getCompanyName());
        existingDetails.setCompanyAddress(detailsToUpdate.getCompanyAddress());
        existingDetails.setCompanyContacts(detailsToUpdate.getCompanyContacts());
        existingDetails.setCompanyTagline(detailsToUpdate.getCompanyTagline());
        existingDetails.setActive(detailsToUpdate.isActive());

        return companyDetailsRepository.save(existingDetails);
    }

    @Transactional
    public void deleteCompanyDetails(Long id) {
        Integer clientId = AuthContext.getCurrentClientId();

        if (!companyDetailsRepository.existsByIdAndClientId(id, clientId)) {
            throw new EntityNotFoundException("CompanyDetails not found with id: " + id);
        }
        companyDetailsRepository.deleteById(id);
    }
}