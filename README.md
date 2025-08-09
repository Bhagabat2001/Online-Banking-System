# Online Banking System

A dynamic, full-stack Java web application that simulates core banking functionalities such as user registration, login, money transfer, balance inquiry, transaction history, fixed deposits, withdrawals, and deposits via simulated UPI integration. Built using **Java Servlets**, **JSP**, and **MySQL**, the project follows the MVC architecture for clean separation of concerns and maintainability.



## 🚀 Features

- **User Registration & Login** with secure password handling  
- **Email-based OTP Verification** for password reset (JavaMail API)  
- **Balance Check** and **Transaction History**  
- **Money Transfer** between accounts with real-time transaction reflection  
- **Deposit & Withdrawal** via simulated UPI flow  
- **Fixed Deposit Module** with multiple schemes and premature withdrawal  
- **Logout with Confirmation Prompt**  
- Professional UI with dashboard tiles, icons, and hover effects  



## 🛠️ Technologies Used

- **Frontend:** HTML, CSS, JSP  
- **Backend:** Java Servlets (JDBC), MVC Architecture  
- **Database:** MySQL  
- **Server:** Apache Tomcat  
- **Email Service:** JavaMail API  


## 📦 Installation & Setup

1. Clone the repository  
   ```bash
   git clone https://github.com/your-username/online-banking-system.git

2. Import into Eclipse as a Dynamic Web Project

3. Configure Tomcat Server and MySQL Database

4. Import SQL schema from:

   database/onlinebanking.sql

5. Configure database credentials in:

   src/com/banking/DBConnection.java

6. Configure JavaMail SMTP settings in:

   src/com/banking/EmailUtility.java

7. Run the project on Tomcat and open in your browser:

   http://localhost:8080/OnlineBankingSystem




🔮 Future Enhancements-

*Two-factor authentication
*Admin panel for account and transaction management
*Real payment gateway integration for deposits & withdrawals
*Analytics dashboard for account statistics
