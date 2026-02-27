-- ================================================
-- Bitcoin Custody & Liquidity Risk Simulator
-- Data Population Script
-- ================================================

-- Exchange Rates
INSERT INTO ExchangeRates VALUES (1, '2024-01-01', 42000.00, 2.30, 3.20);
INSERT INTO ExchangeRates VALUES (2, '2024-01-15', 43500.00, 1.80, 2.90);
INSERT INTO ExchangeRates VALUES (3, '2024-02-01', 47000.00, 3.50, 4.10);
INSERT INTO ExchangeRates VALUES (4, '2024-02-15', 52000.00, 4.20, 5.30);
INSERT INTO ExchangeRates VALUES (5, '2024-03-01', 62000.00, 5.80, 6.20);
INSERT INTO ExchangeRates VALUES (6, '2024-03-15', 68000.00, 3.20, 4.80);
INSERT INTO ExchangeRates VALUES (7, '2024-04-01', 65000.00, -2.10, 5.10);
INSERT INTO ExchangeRates VALUES (8, '2024-04-15', 61000.00, -3.40, 5.90);
INSERT INTO ExchangeRates VALUES (9, '2024-05-01', 57000.00, -2.80, 4.70);
INSERT INTO ExchangeRates VALUES (10, '2024-05-15', 63000.00, 2.50, 4.20);
INSERT INTO ExchangeRates VALUES (11, '2024-06-01', 67000.00, 1.90, 3.80);
INSERT INTO ExchangeRates VALUES (12, '2024-06-15', 64000.00, -1.50, 3.50);
INSERT INTO ExchangeRates VALUES (13, '2024-07-01', 60000.00, -2.20, 4.00);
INSERT INTO ExchangeRates VALUES (14, '2024-07-15', 57000.00, -1.80, 3.70);
INSERT INTO ExchangeRates VALUES (15, '2024-08-01', 59000.00, 1.20, 3.20);
INSERT INTO ExchangeRates VALUES (16, '2024-08-15', 61000.00, 0.90, 2.80);
INSERT INTO ExchangeRates VALUES (17, '2024-09-01', 58000.00, -1.10, 3.10);
INSERT INTO ExchangeRates VALUES (18, '2024-09-15', 63000.00, 2.30, 3.60);
INSERT INTO ExchangeRates VALUES (19, '2024-10-01', 66000.00, 1.70, 3.20);
INSERT INTO ExchangeRates VALUES (20, '2024-10-15', 68000.00, 1.20, 2.90);
INSERT INTO ExchangeRates VALUES (21, '2024-11-01', 72000.00, 3.80, 4.50);
INSERT INTO ExchangeRates VALUES (22, '2024-11-15', 88000.00, 6.20, 7.10);
INSERT INTO ExchangeRates VALUES (23, '2024-12-01', 95000.00, 4.50, 5.80);
INSERT INTO ExchangeRates VALUES (24, '2024-12-15', 102000.00, 3.20, 4.90);

-- Customers
INSERT INTO Customers VALUES (1, 'James Thornton', 'United States', 'Institutional', 'Low', '2022-03-15', 1);
INSERT INTO Customers VALUES (2, 'Sofia Mendes', 'Brazil', 'Retail', 'Medium', '2022-06-20', 1);
INSERT INTO Customers VALUES (3, 'Hiroshi Tanaka', 'Japan', 'Institutional', 'Low', '2021-11-10', 1);
INSERT INTO Customers VALUES (4, 'Elena Petrova', 'Russia', 'Retail', 'High', '2023-01-05', 1);
INSERT INTO Customers VALUES (5, 'Mohammed Al Rashid', 'UAE', 'Institutional', 'Low', '2021-08-22', 1);
INSERT INTO Customers VALUES (6, 'Priya Sharma', 'India', 'Retail', 'Medium', '2023-04-18', 1);
INSERT INTO Customers VALUES (7, 'Lucas Dubois', 'France', 'Institutional', 'Low', '2022-09-30', 1);
INSERT INTO Customers VALUES (8, 'Amara Okonkwo', 'Nigeria', 'Retail', 'High', '2023-07-12', 1);
INSERT INTO Customers VALUES (9, 'Chen Wei', 'Singapore', 'Institutional', 'Low', '2021-05-17', 1);
INSERT INTO Customers VALUES (10, 'Isabella Rossi', 'Italy', 'Retail', 'Medium', '2022-12-08', 1);
INSERT INTO Customers VALUES (11, 'David Kowalski', 'Poland', 'Retail', 'Medium', '2023-02-14', 1);
INSERT INTO Customers VALUES (12, 'Fatima Zahra', 'Morocco', 'Retail', 'High', '2023-08-25', 1);
INSERT INTO Customers VALUES (13, 'Alexander Schmidt', 'Germany', 'Institutional', 'Low', '2021-03-09', 1);
INSERT INTO Customers VALUES (14, 'Yuki Nakamura', 'Japan', 'Retail', 'Medium', '2022-07-19', 1);
INSERT INTO Customers VALUES (15, 'Carlos Rivera', 'Mexico', 'Retail', 'Medium', '2023-05-30', 1);
INSERT INTO Customers VALUES (16, 'Natasha Ivanova', 'Ukraine', 'Retail', 'High', '2023-09-11', 1);
INSERT INTO Customers VALUES (17, 'Benjamin Carter', 'UK', 'Institutional', 'Low', '2021-12-01', 1);
INSERT INTO Customers VALUES (18, 'Aisha Diallo', 'Senegal', 'Retail', 'High', '2024-01-20', 1);
INSERT INTO Customers VALUES (19, 'Patrick Murphy', 'Ireland', 'Retail', 'Medium', '2022-04-05', 1);
INSERT INTO Customers VALUES (20, 'Li Mei', 'Hong Kong', 'Institutional', 'Low', '2021-09-28', 1);

-- Bitcoin Wallets
INSERT INTO BitcoinWallets VALUES (1, 1, 'Cold Storage', '2022-03-15', 'Full Custody');
INSERT INTO BitcoinWallets VALUES (2, 2, 'Hot Wallet', '2022-06-20', 'Full Custody');
INSERT INTO BitcoinWallets VALUES (3, 3, 'Cold Storage', '2021-11-10', 'Full Custody');
INSERT INTO BitcoinWallets VALUES (4, 4, 'Hot Wallet', '2023-01-05', 'Partial Custody');
INSERT INTO BitcoinWallets VALUES (5, 5, 'Cold Storage', '2021-08-22', 'Full Custody');
INSERT INTO BitcoinWallets VALUES (6, 6, 'Hot Wallet', '2023-04-18', 'Partial Custody');
INSERT INTO BitcoinWallets VALUES (7, 7, 'Cold Storage', '2022-09-30', 'Full Custody');
INSERT INTO BitcoinWallets VALUES (8, 8, 'Hot Wallet', '2023-07-12', 'Partial Custody');
INSERT INTO BitcoinWallets VALUES (9, 9, 'Cold Storage', '2021-05-17', 'Full Custody');
INSERT INTO BitcoinWallets VALUES (10, 10, 'Hot Wallet', '2022-12-08', 'Full Custody');
INSERT INTO BitcoinWallets VALUES (11, 11, 'Hot Wallet', '2023-02-14', 'Partial Custody');
INSERT INTO BitcoinWallets VALUES (12, 12, 'Hot Wallet', '2023-08-25', 'Partial Custody');
INSERT INTO BitcoinWallets VALUES (13, 13, 'Cold Storage', '2021-03-09', 'Full Custody');
INSERT INTO BitcoinWallets VALUES (14, 14, 'Hot Wallet', '2022-07-19', 'Full Custody');
INSERT INTO BitcoinWallets VALUES (15, 15, 'Hot Wallet', '2023-05-30', 'Partial Custody');
INSERT INTO BitcoinWallets VALUES (16, 16, 'Hot Wallet', '2023-09-11', 'Partial Custody');
INSERT INTO BitcoinWallets VALUES (17, 17, 'Cold Storage', '2021-12-01', 'Full Custody');
INSERT INTO BitcoinWallets VALUES (18, 18, 'Hot Wallet', '2024-01-20', 'Partial Custody');
INSERT INTO BitcoinWallets VALUES (19, 19, 'Hot Wallet', '2022-04-05', 'Full Custody');
INSERT INTO BitcoinWallets VALUES (20, 20, 'Cold Storage', '2021-09-28', 'Full Custody');

-- Custody Holdings
INSERT INTO CustodyHoldings VALUES (1, 1, 15.50000000, '2024-12-15', 1581000.00, 'Active');
INSERT INTO CustodyHoldings VALUES (2, 2, 0.85000000, '2024-12-15', 86700.00, 'Active');
INSERT INTO CustodyHoldings VALUES (3, 3, 42.30000000, '2024-12-15', 4314600.00, 'Active');
INSERT INTO CustodyHoldings VALUES (4, 4, 0.25000000, '2024-12-15', 25500.00, 'Active');
INSERT INTO CustodyHoldings VALUES (5, 5, 88.75000000, '2024-12-15', 9052500.00, 'Active');
INSERT INTO CustodyHoldings VALUES (6, 6, 0.42000000, '2024-12-15', 42840.00, 'Active');
INSERT INTO CustodyHoldings VALUES (7, 7, 23.10000000, '2024-12-15', 2356200.00, 'Active');
INSERT INTO CustodyHoldings VALUES (8, 8, 0.18000000, '2024-12-15', 18360.00, 'Active');
INSERT INTO CustodyHoldings VALUES (9, 9, 56.90000000, '2024-12-15', 5803800.00, 'Active');
INSERT INTO CustodyHoldings VALUES (10, 10, 1.20000000, '2024-12-15', 122400.00, 'Active');
INSERT INTO CustodyHoldings VALUES (11, 11, 0.65000000, '2024-12-15', 66300.00, 'Active');
INSERT INTO CustodyHoldings VALUES (12, 12, 0.31000000, '2024-12-15', 31620.00, 'Active');
INSERT INTO CustodyHoldings VALUES (13, 13, 31.40000000, '2024-12-15', 3202800.00, 'Active');
INSERT INTO CustodyHoldings VALUES (14, 14, 0.95000000, '2024-12-15', 96900.00, 'Active');
INSERT INTO CustodyHoldings VALUES (15, 15, 0.55000000, '2024-12-15', 56100.00, 'Active');
INSERT INTO CustodyHoldings VALUES (16, 16, 0.22000000, '2024-12-15', 22440.00, 'Active');
INSERT INTO CustodyHoldings VALUES (17, 17, 19.80000000, '2024-12-15', 2019600.00, 'Active');
INSERT INTO CustodyHoldings VALUES (18, 18, 0.12000000, '2024-12-15', 12240.00, 'Active');
INSERT INTO CustodyHoldings VALUES (19, 19, 2.40000000, '2024-12-15', 244800.00, 'Active');
INSERT INTO CustodyHoldings VALUES (20, 20, 67.20000000, '2024-12-15', 6854400.00, 'Active');

-- Transactions
INSERT INTO Transactions VALUES (1, 1, 'Deposit', 5.00000000, 510000.00, '2024-11-01 10:30:00', 'Completed', 0.000100);
INSERT INTO Transactions VALUES (2, 2, 'Withdrawal', 0.10000000, 10200.00, '2024-11-05 14:20:00', 'Completed', 0.000050);
INSERT INTO Transactions VALUES (3, 3, 'Deposit', 10.00000000, 880000.00, '2024-11-10 09:15:00', 'Completed', 0.000100);
INSERT INTO Transactions VALUES (4, 4, 'Withdrawal', 0.05000000, 4400.00, '2024-11-12 16:45:00', 'Completed', 0.000050);
INSERT INTO Transactions VALUES (5, 5, 'Deposit', 20.00000000, 1760000.00, '2024-11-15 11:00:00', 'Completed', 0.000100);
INSERT INTO Transactions VALUES (6, 6, 'Withdrawal', 0.08000000, 7040.00, '2024-11-18 13:30:00', 'Completed', 0.000050);
INSERT INTO Transactions VALUES (7, 7, 'Deposit', 5.50000000, 484000.00, '2024-11-20 10:00:00', 'Completed', 0.000100);
INSERT INTO Transactions VALUES (8, 8, 'Withdrawal', 0.03000000, 2640.00, '2024-11-22 15:00:00', 'Completed', 0.000050);
INSERT INTO Transactions VALUES (9, 9, 'Deposit', 15.00000000, 1320000.00, '2024-11-25 08:45:00', 'Completed', 0.000100);
INSERT INTO Transactions VALUES (10, 10, 'Withdrawal', 0.20000000, 17600.00, '2024-11-28 12:00:00', 'Completed', 0.000050);
INSERT INTO Transactions VALUES (11, 11, 'Deposit', 0.30000000, 26400.00, '2024-12-01 09:30:00', 'Completed', 0.000050);
INSERT INTO Transactions VALUES (12, 12, 'Withdrawal', 0.05000000, 4400.00, '2024-12-03 14:00:00', 'Completed', 0.000050);
INSERT INTO Transactions VALUES (13, 13, 'Deposit', 8.00000000, 704000.00, '2024-12-05 10:15:00', 'Completed', 0.000100);
INSERT INTO Transactions VALUES (14, 14, 'Withdrawal', 0.15000000, 13200.00, '2024-12-07 11:30:00', 'Completed', 0.000050);
INSERT INTO Transactions VALUES (15, 15, 'Deposit', 0.25000000, 22000.00, '2024-12-09 13:00:00', 'Completed', 0.000050);
INSERT INTO Transactions VALUES (16, 16, 'Withdrawal', 0.04000000, 3520.00, '2024-12-10 16:00:00', 'Completed', 0.000050);
INSERT INTO Transactions VALUES (17, 17, 'Deposit', 4.00000000, 352000.00, '2024-12-11 09:00:00', 'Completed', 0.000100);
INSERT INTO Transactions VALUES (18, 18, 'Deposit', 0.12000000, 10560.00, '2024-12-12 10:30:00', 'Completed', 0.000050);
INSERT INTO Transactions VALUES (19, 19, 'Withdrawal', 0.50000000, 44000.00, '2024-12-13 14:15:00', 'Completed', 0.000050);
INSERT INTO Transactions VALUES (20, 20, 'Deposit', 12.00000000, 1056000.00, '2024-12-14 08:30:00', 'Completed', 0.000100);

-- Liquidity Pool
INSERT INTO LiquidityPool VALUES (1, '2024-10-01', 380.50, 25113000.00, 20.00, 24.50, 'Healthy');
INSERT INTO LiquidityPool VALUES (2, '2024-10-15', 375.20, 25513600.00, 20.00, 23.80, 'Healthy');
INSERT INTO LiquidityPool VALUES (3, '2024-11-01', 368.90, 26560800.00, 20.00, 22.10, 'Healthy');
INSERT INTO LiquidityPool VALUES (4, '2024-11-15', 355.40, 31275200.00, 20.00, 21.30, 'Healthy');
INSERT INTO LiquidityPool VALUES (5, '2024-12-01', 341.80, 32471000.00, 20.00, 20.50, 'Healthy');
INSERT INTO LiquidityPool VALUES (6, '2024-12-15', 352.09, 35913180.00, 20.00, 19.80, 'Warning');

-- Risk Metrics
INSERT INTO RiskMetrics VALUES (1, '2024-10-01', 0.3200, 0.1500, 0.3800, 0.2833, 'Low');
INSERT INTO RiskMetrics VALUES (2, '2024-10-15', 0.3350, 0.1620, 0.3950, 0.2973, 'Low');
INSERT INTO RiskMetrics VALUES (3, '2024-11-01', 0.3480, 0.1780, 0.4200, 0.3153, 'Medium');
INSERT INTO RiskMetrics VALUES (4, '2024-11-15', 0.3600, 0.1950, 0.5100, 0.3550, 'Medium');
INSERT INTO RiskMetrics VALUES (5, '2024-12-01', 0.3750, 0.2100, 0.5800, 0.3883, 'Medium');
INSERT INTO RiskMetrics VALUES (6, '2024-12-15', 0.3900, 0.2350, 0.6200, 0.4150, 'High');

-- Stress Test Scenarios
INSERT INTO StressTestScenarios VALUES (1, 'Mild Correction - 20% BTC Drop', 20.00, 10.00, -7165636.00, 'Solvent', '2024-12-15');
INSERT INTO StressTestScenarios VALUES (2, 'Moderate Crash - 40% BTC Drop', 40.00, 25.00, -17914090.00, 'Solvent', '2024-12-15');
INSERT INTO StressTestScenarios VALUES (3, 'Severe Crash - 60% BTC Drop', 60.00, 40.00, -28662544.00, 'Under Stress', '2024-12-15');
INSERT INTO StressTestScenarios VALUES (4, 'Black Swan - 80% BTC Drop', 80.00, 60.00, -39410998.00, 'Critical', '2024-12-15');
INSERT INTO StressTestScenarios VALUES (5, 'Flash Crash - 30% Drop in 24hrs', 30.00, 50.00, -23787272.00, 'Under Stress', '2024-12-15');
