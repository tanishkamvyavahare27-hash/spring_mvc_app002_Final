package com.nt.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Statement;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Component;
import org.springframework.transaction.annotation.Transactional;

import com.nt.entity.Account;
import com.nt.mapper.AccountMapper;

@Component
public class AccountDao {

	@Autowired
	private JdbcTemplate jdbcTemplate;

	public boolean register(Account a) {
		try {
			Object[] args = { a.getId(), a.getName(), a.getBal(), a.getAddress(), a.getDate_Of_Creation(),
					a.getAcc_type(), a.getMin_balance(), a.getStatus() };
			int result = jdbcTemplate.update("insert into account_table values(?,?,?,?,?,?,?,?)", args);
			if (result == 1) {
				return true;
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
		return false;
	}

	public boolean update(int id, String name, int bal, String address, int date_Of_Creation, String acc_type,
			int min_balance, String status) {
		try {
			Object[] args = { name, bal, address, date_Of_Creation, acc_type, min_balance, status, id };
			int result = jdbcTemplate.update(
					"update account_table set name=?, bal=?,address=?,date_Of_Creation=?,acc_type=?,min_balance=?,status=? where id=?",
					args);
			if (result == 1) {
				return true;
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
		return false;
	}

	public boolean delete(int id) {
		try {

			Object[] args = { id };
			int result = jdbcTemplate.update("delete from account_table where id=?", args);
			if (result == 1) {
				return true;
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
		return false;
	}

	public Account selectById(int id) {
		Object[] args = { id };
		Account a = jdbcTemplate.queryForObject("select * from account_table where id=?", new AccountMapper(), args);
		return a;

	}

	public List<Account> selectAll() {
		List<Account> list = jdbcTemplate.query("select * from account_table", new AccountMapper());
		return list;
	}

	public List<Account> selectByType(String accType) {
		Object[] args = { accType };
		List<Account> list = jdbcTemplate.query("select * from account_table where accType=?", new AccountMapper(),
				args);
		return list;
	}

	public List<Account> selectByArea(String address) {
		Object[] args = { address };
		List<Account> list = jdbcTemplate.query("select * from account_table where address=?", new AccountMapper(),
				args);
		return list;
	}

	public List<Account> inactive() {
		List<Account> list = jdbcTemplate.query("select * from account_table where status='inactive'",
				new AccountMapper());
		return list;
	}

	public int minusBalance() {
		int list = jdbcTemplate.update("update account_table set bal=bal-500 where min_balance<200");
		return list;
	}

}
