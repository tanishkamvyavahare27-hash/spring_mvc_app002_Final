package com.nt.service;

import java.util.Arrays;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpEntity;
import org.springframework.http.HttpHeaders;
import org.springframework.http.HttpMethod;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Component;
import org.springframework.web.client.RestTemplate;

import com.nt.dao.LoanDao;
import com.nt.dto.AccountRequestDto;
import com.nt.dto.AccountResponseDto;
import com.nt.entity.Loan;
@Component
public class LoanService {
	@Autowired
	private LoanDao dao1;
	/*public boolean registerLoan(Loan l) {
		return dao1.insertLoan(l);
	}*/

	
	public boolean registerLoan(Loan l) {
	
		String url = "http://localhost:7171/loan";
		RestTemplate template = new RestTemplate();
		HttpHeaders headers = new HttpHeaders();
		headers.setAccept(Arrays.asList(MediaType.APPLICATION_JSON));
		HttpEntity<Loan> entity = new HttpEntity<Loan>(l, headers);
		ResponseEntity<String> temp = template.postForEntity(url, entity, String.class);
		String res = temp.getBody();
		if (res.equals("LoanApply"))
			return true;
		return false;
	}


	public Loan getLoanById(Integer id) {
		RestTemplate template = new RestTemplate();
		String url = "http://localhost:7171/loan/" + id;

		ResponseEntity<Loan> res = template.exchange(url, HttpMethod.GET, null, Loan.class);

		return res.getBody();
	}
}
