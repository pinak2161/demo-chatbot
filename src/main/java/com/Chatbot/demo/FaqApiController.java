package com.Chatbot.demo;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;
import java.util.List;
import java.util.Optional;

@RestController
@RequestMapping("/api/v1/faq") // Base URL for both API endpoints
public class FaqApiController {

    @Autowired
    private FaqRepository faqRepository; // Connects the controller to the database

    /**
     * API 1: GET /api/v1/faq/suggestions
     * Example: http://localhost:8080/api/v1/faq/suggestions?q=java
     * * This is for the "suggestion" popup. It takes a user's typed query
     * and returns a list of all matching questions.
     */
    @GetMapping("/suggestions")
    public List<FaqItem> getSuggestions(@RequestParam("q") String query) {
        // Calls the custom method you defined in the repository
        return faqRepository.findByQuestionContainingIgnoreCase(query);
    }

    /**
     * API 2: GET /api/v1/faq/answer
     * Example: http://localhost:8080/api/v1/faq/answer?id=1
     * * This is called after the user clicks a suggestion. It takes the
     * unique ID of the question and returns the *single* full FaqItem.
     */
    @GetMapping("/answer")
    public FaqItem getAnswer(@RequestParam("id") Long id) {
        // Uses the built-in 'findById' method.
        // .orElse(null) gracefully returns null if the ID doesn't exist.
        return faqRepository.findById(id)
                .orElse(null);
    }
}