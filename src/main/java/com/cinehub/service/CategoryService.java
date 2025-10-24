package com.cinehub.service;

import com.cinehub.model.Category;
import com.cinehub.repository.CategoryRepository;
import com.cinehub.repository.FilmRepository;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

@Service
@Transactional
public class CategoryService {

    private final CategoryRepository repo;
    private final FilmRepository filmRepo;

    public CategoryService(CategoryRepository repo, FilmRepository filmRepo) {
        this.repo = repo;
        this.filmRepo = filmRepo;
    }

    public Category create(Category category) {
        if (category.getName() == null || category.getName().isBlank())
            throw new IllegalArgumentException("Category name required");
        if (repo.existsByName(category.getName()))
            throw new IllegalArgumentException("Category already exists");
        return repo.save(category);
    }

    public List<Category> getAll() {
        return repo.findAll();
    }

    public Category getById(Long id) {
        return repo.findById(id)
                .orElseThrow(() -> new RuntimeException("Category not found"));
    }

    public Category update(Long id, Category updated) {
        Category category = getById(id);
        if (!category.getName().equals(updated.getName()) && repo.existsByName(updated.getName()))
            throw new IllegalArgumentException("Category already exists");

        category.setName(updated.getName());
        category.setDescription(updated.getDescription());
        return repo.save(category);
    }

    public void delete(Long id) {
        Category category = getById(id);
        if (filmRepo.countByCategory_IdCategory(id) > 0)
            throw new IllegalStateException("Category has films, cannot delete");
        repo.deleteById(id);
    }

    public List<Category> search(String term) {
        return (term == null || term.isBlank()) ? getAll() : repo.findByNameContainingIgnoreCase(term);
    }

    public List<Category> getAllCategories() {
        return getAll();
    }

    public Category getCategoryById(Long id) {
        return getById(id);
    }

    public Category createCategory(Category c) {
        return create(c);
    }

    public Category updateCategory(Long id, Category c) {
        return update(id, c);
    }

    public void deleteCategory(Long id) {
        delete(id);
    }

    public List<Category> searchCategories(String term) {
        return search(term);
    }

    public List<Category> getCategoriesWithFilms() {
        return repo.findAll().stream().filter(c -> c.getFilms() != null && !c.getFilms().isEmpty()).toList();
    }

    public List<Category> getEmptyCategories() {
        return repo.findAll().stream().filter(c -> c.getFilms() == null || c.getFilms().isEmpty()).toList();
    }

    public long getFilmCountInCategory(Long id) {
        return filmRepo.countByCategory_IdCategory(id);
    }

    public long getTotalCount() {
        return repo.count();
    }
}
