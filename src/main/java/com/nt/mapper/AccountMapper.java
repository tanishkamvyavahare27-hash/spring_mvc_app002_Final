package com.nt.mapper;

import java.sql.ResultSet;
import java.sql.SQLException;

import org.springframework.jdbc.core.RowMapper;

import com.nt.entity.Account;


public class AccountMapper implements RowMapper<Account> {
	public Account mapRow(ResultSet rs, int rowNum) throws SQLException {
		int id=rs.getInt("id");
		String name=rs.getString("name");
		int bal=rs.getInt("bal");
		String address=rs.getString("address");
		int date=rs.getInt("date_Of_Creation");
		String acc_type=rs.getString("accType");
		int min_bal=rs.getInt("min_balance");
		String status=rs.getString("status");
		
		Account a=new Account(id, name, bal, address, date, acc_type, min_bal, status);
		return a;
	}
}
