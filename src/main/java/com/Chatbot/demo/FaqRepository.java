package com.Chatbot.demo;


import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;
import java.util.List;

@Repository
public interface FaqRepository extends JpaRepository<FaqItem, Long> {

    /**
     * This is the magic method for your "suggestion" API.
     * Spring Data JPA automatically creates the SQL query:
     * "SELECT * FROM faq_item WHERE question LIKE '%query%' (ignoring case)"
     */
    List<FaqItem> findByQuestionContainingIgnoreCase(String query);

}