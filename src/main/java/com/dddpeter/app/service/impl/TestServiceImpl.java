package com.dddpeter.app.service.impl;

import com.dddpeter.app.service.TestService;
import org.springframework.stereotype.Service;

@Service
public class TestServiceImpl implements TestService {

    @Override
    public String test(){
        return "Hello";
    }
}
