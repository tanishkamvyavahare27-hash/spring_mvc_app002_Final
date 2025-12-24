package com.nt;

import java.util.List;

import javax.servlet.http.HttpSession;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.RequestParam;

import com.nt.dto.AccountRequestDto;
import com.nt.dto.AccountResponseDto;
import com.nt.entity.Loan;
import com.nt.service.LoanService;
import com.nt.service.Service;

@Controller
public class HomeController {

    @Autowired
    private Service service;

    @Autowired
    private LoanService s1;
    
    
    @RequestMapping("/logout")
    public String logout(HttpSession session) {
        session.invalidate();
        return "login"; // or redirect to login.jsp
    }

    /* ================== LOAN ================== */

    // Show loan form
    @RequestMapping("/loanForm")
    public String showLoanForm() {
        return "loan";   // /WEB-INF/jsp/loan.jsp
    }

    // Loan form by ID
    @RequestMapping("/IdLoan")
    public String showById() {
        return "loanForm";   // /WEB-INF/private/loanForm.jsp
    }

    // Get loan by ID
    @RequestMapping("/loanById")
    public String getLoanById(@RequestParam("id") Integer id, Model model) {
        Loan loan = s1.getLoanById(id);
        model.addAttribute("loan", loan);
        return "LoanById";
    }

    // Create loan
    @RequestMapping(value = "/createLoan", method = RequestMethod.POST)
    public String registerLoan(@ModelAttribute Loan l, Model model) {
        boolean isAdded = s1.registerLoan(l);

        if (isAdded) {
            model.addAttribute("msg", "Loan Apply Successfully");
            return "success";
        } else {
            model.addAttribute("errormsg", "Loan Creation Failed");
            return "error";
        }
    }

    /* ================== INDEX ================== */

    @RequestMapping("/")
    public String indexPage() {
        return "index";
    }

    /* ================== MONEY TRANSFER ================== */

    // Show transfer form
    @RequestMapping("/transfer-form")
    public String showTransferForm() {
        return "transfer";
    }

    // Process money transfer
    @RequestMapping("/transfer")
    public String processTransfer(@RequestParam int senderId,
                                  @RequestParam int receiverId,
                                  @RequestParam int amount,
                                  Model model) {

        String result = service.transferMoney(senderId, receiverId, amount);
        model.addAttribute("msg", result);

        return "success";
    }

    /* ================== BALANCE MINUS ================== */

    @RequestMapping("/minus")
    public String minusBalance(Model model) {
        int result = service.minusBalance();
        model.addAttribute("msg", result + " Balance Minus Successfully");
        return "success";
    }

    /* ================== INACTIVE ================== */

    @RequestMapping("/inactive")
    public String inactiveRecord(Model model) {
        List<AccountResponseDto> list = service.inactive();
        model.addAttribute("account", list);
        return "display1";
    }

    /* ================== SELECT AREA ================== */

    @RequestMapping("/selectArea-form")
    public String selectArea_form() {
        return "selectArea";
    }

    @RequestMapping("/area")
    public String selectByArea(@RequestParam String address, Model model) {
        List<AccountResponseDto> a = service.selectByArea(address);
        model.addAttribute("account", a);
        return "display1";
    }

    /* ================== SELECT TYPE ================== */

    @RequestMapping("/selectType-form")
    public String selectType_form() {
        return "selectType";
    }

    @RequestMapping("/type")
    public String selectByType(@RequestParam String accType, Model model) {
        List<AccountResponseDto> a = service.selectByType(accType);
        model.addAttribute("account", a);
        return "display1";
    }

    /* ================== SELECT ALL ================== */

    @RequestMapping("/selectAll")
    public String selectAllRecords(Model model) {
        List<AccountResponseDto> list = service.selectAll();
        model.addAttribute("account", list);
        return "display1";
    }

    /* ================== SELECT BY ID ================== */

    @RequestMapping("/select-form")
    public String select_form() {
        return "select";
    }

    @RequestMapping("/select")
    public String selectById(@RequestParam int id, Model model, HttpSession session) {
        AccountResponseDto a = service.selectById(id);

        if (a == null) {
            model.addAttribute("msg", "Account not found!");
            return "error";
        }

        model.addAttribute("a", a);
        return "display";
    }

    /* ================== DELETE ================== */

    @RequestMapping("/delete-form")
    public String delete_form() {
        return "delete";
    }

    @RequestMapping("/deleteAccount")
    public String delete(@RequestParam int id, Model model) {
        boolean isdelete = service.delete(id);

        if (isdelete) {
            model.addAttribute("msg", "Delete Account Successfully");
            return "success";
        } else {
            model.addAttribute("errormsg", "Delete Account Failed");
            return "error";
        }
    }

    /* ================== UPDATE ================== */

    @RequestMapping("/update-form")
    public String update_form(@RequestParam int id, Model model) {
        AccountResponseDto a = service.selectById(id);
        model.addAttribute("acc", a);
        return "update";
    }

    @RequestMapping("/updateAccount")
    public String update(@ModelAttribute AccountRequestDto a, Model model) {
        boolean isupdate = service.update(a);

        if (isupdate) {
            model.addAttribute("msg", "Data Updated Successfully");
            return "success";
        } else {
            model.addAttribute("errormsg", "Data Update Failed");
            return "error";
        }
    }

    /* ================== REGISTER ================== */

    @RequestMapping("/register-form")
    public String register_form() {
        return "register";
    }

    @RequestMapping(value = "/create_Account", method = RequestMethod.POST)
    public String register(@ModelAttribute AccountRequestDto a, Model model) {
        boolean isAdded = service.register(a);

        if (isAdded) {
            model.addAttribute("msg", "Account Created Successfully");
            return "success";
        } else {
            model.addAttribute("errormsg", "Account Creation Failed");
            return "error";
        }
    }
}
