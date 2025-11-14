package com.Chatbot.demo;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Optional;

@RestController
@RequestMapping("/api/v1/faq")
public class FaqApiController {

    @Autowired
    private FaqService faqService; 

    /**
     * API 1: /suggestions
     * Calls the new CACHED service method.
     */
    @GetMapping("/suggestions")
    public List<FaqItem> getSuggestions(@RequestParam("q") String query) {
        return faqService.findSuggestions(query);
    }

    /**
     * API 2: /answer (This is now used!)
     * This endpoint gets the final answer AND logs the hit.
     */
    @GetMapping("/answer")
    public ResponseEntity<FaqItem> getAnswer(@RequestParam("id") Long id) {
        Optional<FaqItem> item = faqService.getAnswerAndIncrementHit(id);
        
        // Returns the item if found, or a 404 Not Found if not.
        return item.map(ResponseEntity::ok)
                   .orElse(ResponseEntity.notFound().build());
    }
}