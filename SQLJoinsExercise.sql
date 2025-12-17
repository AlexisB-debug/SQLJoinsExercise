/* joins: select all the computers from the products table:

using the products table and the categories table, return the product name and the category name */
SELECT 
    bestbuy.products.Name, bestbuy.categories.Name
FROM
    bestbuy.products
        LEFT JOIN
    bestbuy.categories ON bestbuy.products.CategoryID = bestbuy.categories.CategoryID
WHERE
    bestbuy.categories.Name LIKE '%computer%';
/* joins: find all product names, product prices, and products ratings that have a rating of 5 */
SELECT 
    bestbuy.products.Name,
    bestbuy.products.Price,
    bestbuy.reviews.Rating
FROM
    bestbuy.products
        LEFT JOIN
    bestbuy.reviews ON bestbuy.products.ProductID = bestbuy.reviews.ProductID
WHERE
    bestbuy.reviews.Rating = 5;
/* joins: find the employee with the most total quantity sold.  use the sum() function and group by */
SELECT 
    bestbuy.employees.FirstName,
    bestbuy.employees.MiddleInitial,
    bestbuy.employees.LastName,
    SUM(bestbuy.sales.Quantity) AS EmployeeTotalQuantitySold
FROM
    bestbuy.employees
        LEFT JOIN
    bestbuy.sales ON bestbuy.employees.EmployeeID = bestbuy.sales.EmployeeID
GROUP BY bestbuy.employees.EmployeeID
HAVING SUM(bestbuy.sales.Quantity) = (SELECT 
        MAX(EmployeeTotalQuantitySold)
    FROM
        (SELECT 
            SUM(bestbuy.sales.Quantity) AS EmployeeTotalQuantitySold
        FROM
            bestbuy.sales
        GROUP BY bestbuy.sales.EmployeeID) AS SalesByEmployee);

/* joins: find the name of the department, and the name of the category for Appliances and Games */
SELECT 
    bestbuy.categories.Name, bestbuy.departments.Name
FROM
    bestbuy.categories
        LEFT JOIN
    bestbuy.departments ON bestbuy.categories.DepartmentID = bestbuy.departments.DepartmentID
WHERE
    bestbuy.categories.Name = 'Appliances'
        OR bestbuy.categories.Name = 'Games';
/* joins: find the product name, total # sold, and total price sold,

 for Eagles: Hotel California --You may need to use SUM() */
SELECT 
    bestbuy.products.Name,
    SUM(bestbuy.sales.Quantity) AS TotalNumberSold,
    SUM(bestbuy.sales.Quantity * bestbuy.sales.PricePerUnit) AS TotalPriceSold
FROM
    bestbuy.products
        LEFT JOIN
    bestbuy.sales ON bestbuy.products.ProductID = bestbuy.sales.ProductID
WHERE
    bestbuy.products.Name = 'Eagles: Hotel California'
GROUP BY bestbuy.products.Name , bestbuy.sales.PricePerUnit;
/* joins: find Product name, reviewer name, rating, and comment on the Visio TV. (only return for the lowest rating!) */
SELECT 
    bestbuy.products.Name,
    bestbuy.reviews.Reviewer,
    bestbuy.reviews.Rating,
    bestbuy.reviews.Comment
FROM
    bestbuy.products
        LEFT JOIN
    bestbuy.reviews ON bestbuy.products.ProductID = bestbuy.reviews.ProductID
WHERE
    bestbuy.products.ProductID = 857
        AND bestbuy.reviews.Rating = (SELECT 
            MIN(bestbuy.reviews.Rating)
        FROM
            bestbuy.reviews
        WHERE
            bestbuy.products.ProductID = 857);
-- ------------------------------------------ Extra - May be difficultProductID
/* Your goal is to write a query that serves as an employee sales report.

This query should return the employeeID, the employee's first and last name, the name of each product, how many of that product they sold */

SELECT 
    bestbuy.employees.EmployeeID,
    bestbuy.employees.FirstName,
    bestbuy.employees.LastName,
    bestbuy.products.Name,
    SUM(bestbuy.sales.Quantity) AS QuantityEmployeeSold
FROM
    bestbuy.employees
        LEFT JOIN
    bestbuy.sales ON bestbuy.employees.EmployeeID = bestbuy.sales.EmployeeID
        LEFT JOIN
    bestbuy.products ON bestbuy.sales.ProductID = bestbuy.products.ProductID
GROUP BY bestbuy.employees.EmployeeID , bestbuy.employees.FirstName , bestbuy.employees.LastName , bestbuy.products.Name
ORDER BY bestbuy.employees.LastName , bestbuy.employees.FirstName , bestbuy.products.Name;