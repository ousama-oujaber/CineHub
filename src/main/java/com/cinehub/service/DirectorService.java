package com.cinehub.service;

import com.cinehub.model.Director;
import com.cinehub.repository.DirectorRepository;
import com.cinehub.repository.FilmRepository;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDate;
import java.util.List;

@Service
@Transactional
public class DirectorService {

    private final DirectorRepository repo;
    private final FilmRepository filmRepo;

    public DirectorService(DirectorRepository repo, FilmRepository filmRepo) {
        this.repo = repo;
        this.filmRepo = filmRepo;
    }

    public Director create(Director director) {
        validate(director);

        if (repo.findByFirstNameAndLastName(director.getFirstName(), director.getLastName()).isPresent())
            throw new IllegalArgumentException("Director already exists");

        return repo.save(director);
    }

    public List<Director> getAll() {
        return repo.findAll();
    }

    public Director getById(Long id) {
        return repo.findById(id)
                .orElseThrow(() -> new RuntimeException("Director not found"));
    }

    public Director update(Long id, Director updated) {
        Director director = getById(id);
        validate(updated);

        if (!director.getFullName().equals(updated.getFullName()) &&
                repo.existsByFirstNameAndLastName(updated.getFirstName(), updated.getLastName())) {
            throw new IllegalArgumentException("Director already exists");
        }

        director.setFirstName(updated.getFirstName());
        director.setLastName(updated.getLastName());
        director.setNationality(updated.getNationality());
        director.setBirthDate(updated.getBirthDate());
        director.setBiography(updated.getBiography());

        return repo.save(director);
    }

    public void delete(Long id) {
        Director d = getById(id);
        if (filmRepo.countByDirector_IdDirector(id) > 0)
            throw new IllegalStateException("Director has films, cannot delete");
        repo.deleteById(id);
    }

    private void validate(Director d) {
        if (d.getFirstName() == null || d.getFirstName().isBlank())
            throw new IllegalArgumentException("First name required");
        if (d.getLastName() == null || d.getLastName().isBlank())
            throw new IllegalArgumentException("Last name required");
        if (d.getBirthDate() != null && d.getBirthDate().isAfter(LocalDate.now()))
            throw new IllegalArgumentException("Invalid birth date");
    }

    public List<Director> getAllDirectors() {
        return getAll();
    }

    public Director getDirectorById(Long id) {
        return getById(id);
    }

    public Director createDirector(Director d) {
        return create(d);
    }

    public Director updateDirector(Long id, Director d) {
        return update(id, d);
    }

    public void deleteDirector(Long id) {
        delete(id);
    }

    public List<Director> searchDirectors(String term) {
        if (term == null || term.isBlank()) return getAll();
        var list = repo.findByFirstNameContainingIgnoreCase(term);
        list.addAll(repo.findByLastNameContainingIgnoreCase(term));
        return list.stream().distinct().toList();
    }

    public List<Director> getDirectorsByNationality(String nationality) {
        return repo.findByNationalityContainingIgnoreCase(nationality);
    }

    public List<Director> getDirectorsByBirthDateRange(LocalDate start, LocalDate end) {
        return repo.findByBirthDateBetween(start, end);
    }

    public List<Director> getDirectorsWithFilms() {
        return repo.findAll().stream().filter(d -> d.getFilms() != null && !d.getFilms().isEmpty()).toList();
    }

    public List<Director> getDirectorsWithoutFilms() {
        return repo.findAll().stream().filter(d -> d.getFilms() == null || d.getFilms().isEmpty()).toList();
    }

    public List<Director> getTopDirectors() {
        return repo.findAll().stream()
                .sorted((a,b) -> Integer.compare(b.getFilms() != null ? b.getFilms().size() : 0,
                                                  a.getFilms() != null ? a.getFilms().size() : 0))
                .toList();
    }

    public long getFilmCountByDirector(Long id) {
        return filmRepo.countByDirector_IdDirector(id);
    }

    public long getTotalCount() {
        return repo.count();
    }
}
