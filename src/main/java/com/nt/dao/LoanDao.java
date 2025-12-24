package com.nt.dao;

import com.nt.entity.Loan;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.Statement;

import javax.sql.DataSource;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Component;

import com.nt.entity.Loan;

@Component
public class LoanDao {

	@Autowired
	private JdbcTemplate jdbcTemplate;

	public boolean insertLoan(Loan l) {
		  try {
		        Object[] args = {
		
		            l.getAccountId(),
		            l.getAmount(),
		            l.getTermMonths(),
		            l.getInterestRate(),
		            l.getLoanType(),
		            l.getStartDate(),
		            l.getEndDate(),
		            l.getRemainingBalance(),
		            l.getStatus()
		        };
		        int result = jdbcTemplate.update(
		            "INSERT INTO loan (account_id, amount, term_months, interest_rate, loan_type, start_date, end_date, remaining_balance, status) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)",
		            args
		        );
		        
		        if (result == 1) {
		            return true;
		        }
		    } catch (Exception e) {
		        e.printStackTrace();
		    }
		    return false;
	}

}
