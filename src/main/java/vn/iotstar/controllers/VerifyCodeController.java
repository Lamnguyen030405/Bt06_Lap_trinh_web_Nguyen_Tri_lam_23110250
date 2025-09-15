package vn.iotstar.controllers;

import java.util.Random;

import org.springframework.stereotype.Controller;
import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.*;

import jakarta.servlet.http.HttpSession;

@Controller
@RequestMapping("/verify")
public class VerifyCodeController {

    @GetMapping
    public String showForm(HttpSession session, ModelMap model) {
        String email = (String) session.getAttribute("register_email");
        if (email == null) {
            email = (String) session.getAttribute("reset_email");
        }

        if (email == null) {
            return "redirect:/login";
        }

        // Simulate sending code
        String code = String.format("%06d", new Random().nextInt(999999));
        session.setAttribute("verify_code", code);
        model.addAttribute("message", "Mã xác thực đã được gửi tới email: " + email);

        return "verify"; // /views/verify.jsp
    }

    @PostMapping
    public String verifyCode(
            @RequestParam("code") String inputCode,
            HttpSession session,
            ModelMap model) {

        String sessionCode = (String) session.getAttribute("verify_code");

        if (sessionCode != null && sessionCode.equals(inputCode)) {
            String email = (String) session.getAttribute("register_email");
            if (email != null) {
                session.removeAttribute("register_email");
                return "redirect:/login";
            }

            email = (String) session.getAttribute("reset_email");
            if (email != null) {
                return "redirect:/reset-password";
            }
        }

        model.addAttribute("alert", "Mã xác thực không đúng.");
        return "verify";
    }
}
