package com.Chatbot.demo;


import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.Column;
import jakarta.persistence.Table;

@Entity
@Table(name = "faq_item") // This explicitly names your table 'faq_item'
public class FaqItem {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(nullable = false)
    private String question; 

    @Column(nullable = false, length = 2000) // Allows for long answers
    private String response;
    
    // --- Getters and Setters ---
    // JPA needs these to create the object from the database data.
    
    public Long getId() { 
        return id; 
    }
    public void setId(Long id) { 
        this.id = id; 
    }
    public String getQuestion() { 
        return question; 
    }
    public void setQuestion(String question) { 
        this.question = question; 
    }
    public String getResponse() { 
        return response; 
    }
    public void setResponse(String response) { 
        this.response = response; 
    }
}