package com.model;

public class User {
    private String FullName;
    private int Age;
    private String Gender;
    private String BloodGroup;
    private String City;
    private long Phone;
    private String Email;
    private String Password;

    // Default constructor
    public User() {
    	
    }

    // Parameterized constructor
    public User(String fullname, int age, String gender, String blood_group, String city, long phone, String email, String password){
        FullName = fullname;
        Age = age;
        Gender = gender;
        BloodGroup = blood_group;
        City = city;
        Phone = phone;
        Email = email;
        Password = password;
    }
    
    // ===== Setters =====
    public void setFullName(String fullname) 
    {
    	FullName = fullname; 
    }
    public void setAge(int age) 
    { 
    	Age = age; 
    }
    public void setGender(String gender) 
    { 
    	Gender = gender;
    }
    public void setBloodGroup(String blood_group) 
    { 
    	BloodGroup = blood_group; 
    }
    public void setCity(String city) 
    { 
    	City = city; 
    }
    public void setPhoneNumber(long phone) 
    { 
    	Phone = phone; 
    }
    public void setEmail(String email) 
    { 
    	Email = email; 
    }
    public void setPassword(String password) 
    { 
    	Password = password; 
    }
      

    // ===== Getters =====
    public String getFullName() 
    { 
    	return FullName; 
    }
    public int getAge() 
    { 
    	return Age; 
    }
    public String getGender() 
    { 
    	return Gender; 
    }
    public String getBloodGroup() 
    { 
    	return BloodGroup; 
    }
    public String getCity() 
    { 
    	return City; 
    }
    public long getPhoneNumber() 
    { 
    	return Phone; 
    }
    public String getEmail() 
    { 
    	return Email; 
    }
    public String getPassword() 
    { 
    	return Password; 
    }

	// @override toString method
	public String toString() {
		return "User [fullname=" + FullName + ", age=" + Age + ", gender=" + Gender + ", bloodGroup=" + BloodGroup
				+ ", city=" + City + ", phone=" + Phone + ", email=" + Email + ", password=" + Password + "]";
	}

	
}
