package com.cinehub.repository;

import com.cinehub.model.Film;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface FilmRepository extends JpaRepository<Film, Long> {
    List<Film> findByTitleContainingIgnoreCase(String title);
    List<Film> findByReleaseYear(Integer releaseYear);
    List<Film> findByReleaseYearBetween(Integer start, Integer end);
    List<Film> findByDirector_IdDirector(Long directorId);
    List<Film> findByCategory_IdCategory(Long categoryId);

    boolean existsByTitleAndReleaseYear(String title, Integer releaseYear);
    long countByDirector_IdDirector(Long directorId);
    long countByCategory_IdCategory(Long categoryId);

    @Query("select f from Film f where lower(f.title) like lower(concat('%', :term, '%')) or lower(f.synopsis) like lower(concat('%', :term, '%'))")
    List<Film> searchFilms(@Param("term") String term);
    List<Film> findByRatingBetween(Double min, Double max);
    List<Film> findByRatingGreaterThanEqual(Double min);
    List<Film> findByRatingIsNull();
    List<Film> findAllByOrderByReleaseYearAsc();
    List<Film> findByReleaseYearGreaterThanEqual(Integer year);
    List<Film> findByCategory_NameContainingIgnoreCase(String name);
    List<Film> findByDirector_IdDirectorAndCategory_IdCategory(Long directorId, Long categoryId);

    @Query("select avg(f.rating) from Film f")
    Double findAverageRating();

    @Query("select avg(f.rating) from Film f where f.category.idCategory = :categoryId")
    Double findAverageRatingByCategory(@Param("categoryId") Long categoryId);
}
