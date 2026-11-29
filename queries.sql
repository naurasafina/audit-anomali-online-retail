-- 1. Indikasi transaksi ganda
SELECT InvoiceNo, StockCode, Quantity, InvoiceDate, UnitPrice, CustomerID, COUNT(*) AS jumlah
FROM retail
GROUP BY InvoiceNo, StockCode, Quantity, InvoiceDate, UnitPrice, CustomerID
HAVING COUNT(*) > 1
ORDER BY jumlah DESC LIMIT 20;

-- 2. Harga nol atau negatif
SELECT InvoiceNo, StockCode, Description, Quantity, UnitPrice
FROM retail WHERE UnitPrice <= 0 LIMIT 20;

-- 3. Jumlah negatif/nol yang bukan pembatalan
SELECT InvoiceNo, StockCode, Description, Quantity, InvoiceDate
FROM retail WHERE Quantity <= 0 AND InvoiceNo NOT LIKE 'C%' LIMIT 20;

-- 4. Nilai per negara
SELECT Country, COUNT(*) AS n, ROUND(SUM(Total), 2) AS nilai
FROM retail GROUP BY Country ORDER BY nilai DESC;

-- 5. Transaksi tanpa ID pelanggan per bulan
SELECT Bulan, COUNT(*) AS n
FROM retail WHERE CustomerID IS NULL GROUP BY Bulan ORDER BY Bulan;

-- 6. Entri manual (StockCode M)
SELECT Description, COUNT(*) AS n, ROUND(SUM(Total), 2) AS nilai
FROM retail WHERE StockCode = 'M' GROUP BY Description ORDER BY n DESC;

