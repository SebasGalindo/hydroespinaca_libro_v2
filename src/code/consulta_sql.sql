SELECT InvoiceDate, SUM(Total) as Ingresos
FROM Invoices
GROUP BY InvoiceDate
ORDER BY InvoiceDate;
