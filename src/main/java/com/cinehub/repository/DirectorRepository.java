package com.cinehub.repository;

import com.cinehub.model.Director;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.time.LocalDate;
import java.util.List;
import java.util.Optional;

@Repository
public interface DirectorRepository extends JpaRepository<Director, Long> {
    List<Director> findByFirstNameContainingIgnoreCase(String firstName);
    List<Director> findByLastNameContainingIgnoreCase(String lastName);
    Optional<Director> findByFirstNameAndLastName(String firstName, String lastName);
    boolean existsByFirstNameAndLastName(String firstName, String lastName);
    List<Director> findByNationalityContainingIgnoreCase(String nationality);
    List<Director> findByBirthDateBetween(LocalDate start, LocalDate end);
}
