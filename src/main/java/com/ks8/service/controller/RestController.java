package com.ks8.service.controller;


import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;

@org.springframework.web.bind.annotation.RestController
@RequestMapping("/first-service")
public class RestController {

    @GetMapping("/health")
    public String healthCheck(String name){
        return  "first service running ....";
    }
}
