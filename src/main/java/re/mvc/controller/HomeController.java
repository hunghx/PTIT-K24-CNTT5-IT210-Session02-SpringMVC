package re.mvc.controller;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

@Controller // đây là lớp tiếp nhận request
public class HomeController {
    // request gửi lên đường dẫn là gì và phuong thức là gì
    @GetMapping("/demo")
    public String handleDemo(Model model){ // luôn luôn trả về tên view
        // trả về 1 giao diện jsp
        // gửi 1 biến sang jsp
        model.addAttribute("age", 20);
        model.addAttribute("name", "Nguyen Van A");
        model.addAttribute("list", new int[]{1,3,5,7,8});
        return "demo";
    }

    @GetMapping("/submit")
    public String handleSubmit(@RequestParam int a){
        System.out.println(a);
        return "demo";
    }

}
