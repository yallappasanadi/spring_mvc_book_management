# Spring MVC Book Management System

This project is a Spring MVC application deployed on AWS using a custom VPC architecture.

## Technologies
- Java
- Spring MVC
- Maven
- MySQL
- AWS EC2
- AWS VPC
- Apache Tomcat

## AWS Deployment Architecture

The application is deployed using a secure AWS VPC setup.

### Infrastructure
- Custom VPC
- Public Subnet (Application Server)
- Private Subnet (Database Server)
- Internet Gateway
- NAT Gateway
- Route Tables

### EC2 Instances
1. App Server
   - Ubuntu
   - Apache Tomcat
   - Spring MVC WAR deployed

2. Database Server
   - Ubuntu
   - MySQL installed

### Deployment Steps
1. Created VPC
2. Created Public and Private Subnets
3. Attached Internet Gateway
4. Created NAT Gateway
5. Configured Route Tables
6. Launched EC2 instances
7. Installed Java, Maven, Tomcat
8. Built project using Maven
9. Deployed WAR file in Tomcat
10. Connected application to MySQL database

## Application URL

http://13.233.149.99:8080/springmvc_bookmanagementsystem
