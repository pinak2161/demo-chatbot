package com.Chatbot.demo; // Use your package name

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Modifying;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;
import org.springframework.transaction.annotation.Transactional;

@Repository
public interface FaqRepository extends JpaRepository<FaqItem, Long> {

    /**
     * The findSuggestions query is REMOVED from here
     * because the Spring JPA parser cannot handle it.
     * We will run it from the FaqService instead.
     */

    /**
     * This query is simple and works, so it stays.
     */
    @Modifying
    @Transactional
    @Query("UPDATE FaqItem f SET f.hitCount = f.hitCount + 1 WHERE f.id = :id")
    void incrementHitCount(@Param("id") Long id);
}