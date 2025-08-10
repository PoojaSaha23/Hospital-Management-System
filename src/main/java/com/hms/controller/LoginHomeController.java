package com.hms.controller;

import java.io.File;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;

import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

@Controller
public class LoginHomeController {

    @Value("${image.folder.path}")
    private String imageFolderPath;  // Loaded from location.properties

    @GetMapping("/")
    public String loadHomePage(Model model) {
        // 1. Get current date & time
        String dateTime = LocalDateTime.now()
                .format(DateTimeFormatter.ofPattern("dd-MM-yyyy HH:mm:ss"));
        model.addAttribute("dateTime", dateTime);

        // 2. Get images from local folder
        File folder = new File(imageFolderPath);
        List<String> imageList = new ArrayList<>();

        if (folder.exists() && folder.isDirectory()) {
            File[] files = folder.listFiles((dir, name) -> {
                String lowercase = name.toLowerCase();
                return lowercase.endsWith(".jpg") ||
                       lowercase.endsWith(".jpeg") ||
                       lowercase.endsWith(".png") ||
                       lowercase.endsWith(".gif");
            });

            if (files != null) {
                Arrays.sort(files); // Optional: sort alphabetically
                for (File file : files) {
                    // Skip logo and key icon from slideshow
                    if (!file.getName().equalsIgnoreCase("logo.png") &&
                        !file.getName().equalsIgnoreCase("key.jpg")) {
                        imageList.add(file.getName());
                    }
                }
            }
        }

        // 3. Pass only file names
        model.addAttribute("images", imageList);

        return "LoginHome";  // JSP file name
    }
}
