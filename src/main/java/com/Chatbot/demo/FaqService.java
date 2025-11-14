package com.Chatbot.demo; // Use your package name

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.cache.annotation.Cacheable;
import org.springframework.stereotype.Service;

import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;

import java.util.List;
import java.util.Optional;

@Service
public class FaqService {

    @Autowired
    private FaqRepository faqRepository; // Still used for simple methods

    @PersistenceContext
    private EntityManager entityManager; // The "real" database tool

    @Cacheable("suggestions")
    public List<FaqItem> findSuggestions(String query) {
        
        // --- CHANGE 1: Format the query for BOOLEAN MODE ---
        // This turns "nsdl" into "nsdl*" or "t pin" into "t* pin*"
        // This is what allows 1 and 2-letter searches.
        String booleanQuery = query.replaceAll(" ", "* ") + "*";
        // ----------------------------------------------------


        String sql = 
           "SELECT id, question, response, hit_count " +
           "FROM ( " +
           "    SELECT id, question, response, hit_count, " +
           "           (MATCH(question) AGAINST(:query IN BOOLEAN MODE)) as relevance_score " +
           "    FROM faq_item " +
           "    WHERE MATCH(question) AGAINST(:query IN BOOLEAN MODE) " +
           ") as subquery " +
           "ORDER BY hit_count DESC, relevance_score DESC " +
           "LIMIT 10";

        @SuppressWarnings("unchecked")
        List<FaqItem> results = entityManager.createNativeQuery(sql, FaqItem.class)
                                             // --- CHANGE 3: Pass the new booleanQuery ---
                                             .setParameter("query", booleanQuery)
                                             .getResultList();
        
        return results;
    }

    // This part is correct and does not need to change
    public Optional<FaqItem> getAnswerAndIncrementHit(Long id) {
        faqRepository.incrementHitCount(id);
        return faqRepository.findById(id);
    }
}