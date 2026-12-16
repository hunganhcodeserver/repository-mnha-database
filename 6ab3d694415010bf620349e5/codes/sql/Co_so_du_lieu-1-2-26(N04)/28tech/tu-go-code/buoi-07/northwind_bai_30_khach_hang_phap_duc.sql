select CustID as ClientID, companyName as BusinessName, Country from Customer
where Country IN ('France', 'Germany');