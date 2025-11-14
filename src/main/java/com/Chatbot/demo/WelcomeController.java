package com.Chatbot.demo; // Use your package name

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;

@Controller
public class WelcomeController {

    /**
     * This method tells Spring Boot that any request to the root URL "/"
     * should be forwarded to the "index.html" file in your /static folder.
     */
    @GetMapping("/")
    public String welcome() {
        return "forward:/index.html"; // "forward:" is the key
    }
}