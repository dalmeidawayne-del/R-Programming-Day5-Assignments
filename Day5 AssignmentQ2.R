#Q2)WAP in to create folowing data frame 

#a)Department :-Deptid (1,2,3),DeptName("Hr","Sales","Admin")
Department <- data.frame(
  Deptid = c(1, 2, 3),
  DeptName = c("Hr", "Sales", "Admin")
)

#b)Employees:-EmpId,EmpName,Salary,Deptid 

Employees <- data.frame(
EmpId = c(201, 202, 203, 204, 205),
EmpName = c("Anil", "Sunita", "Karan", "Priya", "Rohit"),
Salary = c(30000, 45000, 50000, 40000, 35000),
Deptid = c(1, 2, 1, 3, 2)
)


#Display employees details with their department detail
EmpDept <- merge(Employees, Department, by = "Deptid")
# To show the Employee details
EmpDept

#subset function which extracts only those rows or columns satisfying the
#given condition
#Display employees who is working in Hr Department

subset(EmpDept, DeptName == "Hr")
#Display employees who is working in Sales Department
subset(EmpDept, DeptName == "Sales")
#Display employees who is working in Admin Department
subset(EmpDept, DeptName == "Admin")

#Display department wise sum in salary
aggregate(Salary ~ DeptName, data =EmpDept, sum)
