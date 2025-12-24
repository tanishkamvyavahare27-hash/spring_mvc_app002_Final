package com.nt.service;

import java.util.Arrays;
import java.util.List;
import java.util.concurrent.locks.ReentrantLock;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.core.ParameterizedTypeReference;
import org.springframework.http.HttpEntity;
import org.springframework.http.HttpHeaders;
import org.springframework.http.HttpMethod;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Component;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.client.RestTemplate;

import com.nt.dao.AccountDao;
import com.nt.dao.LoanDao;
import com.nt.dto.AccountRequestDto;
import com.nt.dto.AccountResponseDto;
import com.nt.entity.Account;
import com.nt.entity.Loan;

@Component
public class Service {

	@Autowired
	private AccountDao dao;

	public int minusBalance() {
		RestTemplate template = new RestTemplate();
		String url = "http://localhost:7171/accounts/minusbalance";

		ResponseEntity<Integer> response = template.exchange(url, HttpMethod.POST, null, Integer.class);

		return response.getBody();
	}

	public List<AccountResponseDto> inactive() {
		RestTemplate template = new RestTemplate();
		String url = "http://localhost:7171/accounts/Status/inactive";
		HttpHeaders headers = new HttpHeaders();
		HttpEntity<String> entity = new HttpEntity<String>("body", headers);
		ParameterizedTypeReference<List<AccountResponseDto>> responseType = new ParameterizedTypeReference<List<AccountResponseDto>>() {
		};
		ResponseEntity<List<AccountResponseDto>> temp = template.exchange(url, HttpMethod.GET, entity, responseType);
		return temp.getBody();
	}

	public List<AccountResponseDto> selectByArea(String address) {

		RestTemplate template = new RestTemplate();
		String url = "http://localhost:7171/accounts/address/" + address;
		HttpHeaders headers = new HttpHeaders();
		HttpEntity<String> entity = new HttpEntity<String>("body", headers);
		ParameterizedTypeReference<List<AccountResponseDto>> responseType = new ParameterizedTypeReference<List<AccountResponseDto>>() {
		};
		ResponseEntity<List<AccountResponseDto>> temp = template.exchange(url, HttpMethod.GET, entity, responseType);
		return temp.getBody();
	}

	public List<AccountResponseDto> selectByType(String accType) {
		// return dao.selectByType(accType);
		RestTemplate template = new RestTemplate();
		String url = "http://localhost:7171/accounts/accType/" + accType;
		HttpHeaders headers = new HttpHeaders();
		HttpEntity<String> entity = new HttpEntity<String>("body", headers);
		ParameterizedTypeReference<List<AccountResponseDto>> responseType = new ParameterizedTypeReference<List<AccountResponseDto>>() {
		};
		ResponseEntity<List<AccountResponseDto>> temp = template.exchange(url, HttpMethod.GET, entity, responseType);
		return temp.getBody();

	}

	public List<AccountResponseDto> selectAll() {
		RestTemplate template = new RestTemplate();
		String url = "http://localhost:7171/accounts/all-records";
		HttpHeaders headers = new HttpHeaders();
		HttpEntity<String> entity = new HttpEntity<String>("body", headers);
		ParameterizedTypeReference<List<AccountResponseDto>> responseType = new ParameterizedTypeReference<List<AccountResponseDto>>() {
		};
		ResponseEntity<List<AccountResponseDto>> temp = template.exchange(url, HttpMethod.GET, entity, responseType);
		return temp.getBody();

	}

	public AccountResponseDto selectById(int id) {
		RestTemplate template = new RestTemplate();
		String url = "http://localhost:7171/accounts/id/" + id;

		ResponseEntity<AccountResponseDto> res = template.exchange(url, HttpMethod.GET, null, AccountResponseDto.class);

		return res.getBody();
	}

	public boolean delete(int id) {

		RestTemplate template = new RestTemplate();
		String url = "http://localhost:7171/accounts/delete/" + id;
		HttpHeaders headers = new HttpHeaders();
		HttpEntity<AccountResponseDto> entity = new HttpEntity<AccountResponseDto>(headers);
		ResponseEntity<String> temp = template.exchange(url, HttpMethod.GET, entity, String.class);
		String res = temp.getBody();
		if (res.equals("deleted"))
			return true;
		return false;
	}

	public boolean update(AccountRequestDto a) {

		String url = "http://localhost:7171/accounts";
		RestTemplate template = new RestTemplate();
		HttpHeaders headers = new HttpHeaders();
		//headers.setAccept(Arrays.asList(MediaType.APPLICATION_JSON));
		HttpEntity<AccountRequestDto> entity = new HttpEntity<AccountRequestDto>(a, headers);

		ResponseEntity<String> temp = template.exchange(url, HttpMethod.PUT, entity, String.class);
		String res = temp.getBody();
		if (res.equals("added1"))
			return true;
		return false;
	}

	public boolean register(AccountRequestDto a) {

		String url = "http://localhost:7171/accounts";
		RestTemplate template = new RestTemplate();
		HttpHeaders headers = new HttpHeaders();
		headers.setAccept(Arrays.asList(MediaType.APPLICATION_JSON));
		HttpEntity<AccountRequestDto> entity = new HttpEntity<AccountRequestDto>(a, headers);
		ResponseEntity<String> temp = template.postForEntity(url, entity, String.class);
		String res = temp.getBody();
		if (res.equals("added"))
			return true;
		return false;
	}

	public String transferMoney(int senderId, int receiverId, int amount) {
		RestTemplate restTemplate = new RestTemplate();
		try {
			String url = "http://localhost:7171/accounts/transfer/" + senderId + "/" + receiverId + "/" + amount;
			return restTemplate.postForObject(url, null, String.class);
		} catch (Exception e) {
			return "Transfer failed: " + e.getMessage();
		}
	}

}
