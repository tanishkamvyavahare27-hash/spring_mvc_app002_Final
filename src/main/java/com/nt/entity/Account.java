// Account.java (POJO class)
package com.nt.entity;


public class Account {
    private int id;
    private String name;
    private int bal;
    private String address;
    private int date_of_creation;
    private String accType;
    private int min_balance;
    private String status;
	

    public Account() {
		
	}
	public Account(int id, String name, int bal, String address, int date_of_creation, String accType,
			int min_balance, String status) {
		super();
		this.id = id;
		this.name = name;
		this.bal = bal;
		this.address = address;
		this.date_of_creation=date_of_creation;
		this.accType = accType;
		this.min_balance = min_balance;
		this.status = status;
	}
	
	public int getId() {
		return id;
	}
	public void setId(int id) {
		this.id = id;
	}
	public String getName() {
		return name;
	}
	public void setName(String name) {
		this.name = name;
	}
	public int getBal() {
		return bal;
	}
	public void setBal(int bal) {
		this.bal = bal;
	}
	public String getAddress() {
		return address;
	}
	public void setAddress(String address) {
		this.address = address;
	}
	public int getDate_Of_Creation() {
		return date_of_creation;
	}
	public void setDate_Of_Creation(int date_of_creation) {
		this.date_of_creation = date_of_creation;
	}
	public String getAcc_type() {
		return accType;
	}
	public void setAcc_type(String accType) {
		this.accType = accType;
	}
	public int getMin_balance() {
		return min_balance;
	}
	public void setMin_balance(int min_balance) {
		this.min_balance = min_balance;
	}
	public String getStatus() {
		return status;
	}
	public void setStatus(String status) {
		this.status = status;
	}
	
   
}