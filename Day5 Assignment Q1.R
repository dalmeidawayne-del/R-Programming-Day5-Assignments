#Q1)WAP in R to create following data frame for customers  with shopping date: 

# To Create or assign a Data frame for the Customer with Customer id,First Name,
#Last Name, Amount, Gender and Date 

Customers <- data.frame(
  Customerid = c(101, 102, 103, 104, 105),
  FirstName  = c("Amit", "Riya", "Suresh", "Neha", "Rahul"),
  LastName   = c("Shah", "Patel", "Mehta", "Joshi", "Verma"),
  Amount     = c(450, 800, 1200, 300, 650),
  Gender     = c("Male", "Female", "Male", "Female", "Male"),
  ShoppingDate = as.Date(c("2019-03-15", "2020-07-10", "2019-11-25",
                           "2021-01-05", "2020-09-18"))
)


#Display all Customers
Customers

#Display Customer FirstName, LastName and Amount
Customers[, c("Customerid", "FirstName", "Amount")]

#Display Customerid, FirstName and Date of Shopping 

Customers[, c("Customerid", "FirstName","ShoppingDate")]

#Display customer details without gender column
Customers[, !(names(Customers) %in% "Gender")]

#Add Fullname column
Customers$FullName <- paste(Customers$FirstName, Customers$LastName)
#To Display the Additional Column with the data
Customers

#Calculate total amount Column(2% GST on Existing amount column) 
Customers$TotalAmount <- Customers$Amount + (Customers$Amount * 0.02)
#To Display the Total Amount Along with the GST of 2%
Customers

#subset function which extracts only those rows or columns satisfying the
#given condition

#Display all the customers whose salary amount is greater than Rs500 using the

subset(Customers, Amount > 500)

#Display all the customers whose gender is male  and the salary
#amount is greater than Rs 500
subset(Customers, Gender == "Male" & Amount > 500)

#Display all the customer whose date of shopping is between 2019 to 2020

subset(Customers,
       ShoppingDate >= as.Date("2019-01-01") &
         ShoppingDate <= as.Date("2020-12-31"))

