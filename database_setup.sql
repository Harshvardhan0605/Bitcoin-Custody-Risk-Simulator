-- ================================================
-- Bitcoin Custody & Liquidity Risk Simulator
-- Author: Harshvardhan Rathore
-- Database: Azure SQL
-- Description: Complete database setup script
-- ================================================

-- TABLE 1: Customers
CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    FullName VARCHAR(100),
    Country VARCHAR(50),
    AccountType VARCHAR(50),
    RiskTier VARCHAR(20),
    OnboardingDate DATE,
    IsActive BIT
);

-- TABLE 2: Bitcoin Wallets
CREATE TABLE BitcoinWallets (
    WalletID INT PRIMARY KEY,
    CustomerID INT FOREIGN KEY REFERENCES Customers(CustomerID),
    WalletType VARCHAR(50),
    CreatedDate DATE,
    CustodyType VARCHAR(50)
);

-- TABLE 3: Custody Holdings
CREATE TABLE CustodyHoldings (
    HoldingID INT PRIMARY KEY,
    WalletID INT FOREIGN KEY REFERENCES BitcoinWallets(WalletID),
    BTCAmount DECIMAL(18,8),
    HoldingDate DATE,
    USDValueAtDate DECIMAL(18,2),
    HoldingStatus VARCHAR(30)
);

-- TABLE 4: Transactions
CREATE TABLE Transactions (
    TransactionID INT PRIMARY KEY,
    WalletID INT FOREIGN KEY REFERENCES BitcoinWallets(WalletID),
    TransactionType VARCHAR(30),
    BTCAmount DECIMAL(18,8),
    USDAmount DECIMAL(18,2),
    TransactionDate DATETIME,
    Status VARCHAR(20),
    Fee DECIMAL(10,6)
);

-- TABLE 5: Liquidity Pool
CREATE TABLE LiquidityPool (
    PoolID INT PRIMARY KEY,
    PoolDate DATE,
    TotalBTCReserve DECIMAL(18,8),
    TotalUSDReserve DECIMAL(18,2),
    MinReserveRatio DECIMAL(5,2),
    ActualReserveRatio DECIMAL(5,2),
    LiquidityStatus VARCHAR(30)
);

-- TABLE 6: Exchange Rates
CREATE TABLE ExchangeRates (
    RateID INT PRIMARY KEY,
    RateDate DATE,
    BTCUSD DECIMAL(18,2),
    DailyChange DECIMAL(8,4),
    Volatility DECIMAL(8,4)
);

-- TABLE 7: Risk Metrics
CREATE TABLE RiskMetrics (
    RiskID INT PRIMARY KEY,
    MetricDate DATE,
    ConcentrationRisk DECIMAL(8,4),
    LiquidityRisk DECIMAL(8,4),
    VolatilityRisk DECIMAL(8,4),
    OverallRiskScore DECIMAL(8,4),
    RiskLevel VARCHAR(20)
);

-- TABLE 8: Stress Test Scenarios
CREATE TABLE StressTestScenarios (
    ScenarioID INT PRIMARY KEY,
    ScenarioName VARCHAR(100),
    BTCPriceDrop DECIMAL(5,2),
    WithdrawalSurge DECIMAL(5,2),
    LiquidityImpact DECIMAL(18,2),
    BankSolvencyStatus VARCHAR(30),
    TestedDate DATE
);

-- ================================================
-- VIEWS: FP&A Risk Calculations
-- ================================================

-- VIEW 1: Customer Custody Summary
CREATE VIEW vw_CustomerCustodySummary AS
SELECT 
    c.CustomerID,
    c.FullName,
    c.Country,
    c.AccountType,
    c.RiskTier,
    w.WalletType,
    w.CustodyType,
    ch.BTCAmount,
    ch.USDValueAtDate,
    ch.HoldingStatus,
    ROUND((ch.BTCAmount / SUM(ch.BTCAmount) OVER()) * 100, 2) AS PortfolioSharePct
FROM Customers c
JOIN BitcoinWallets w ON c.CustomerID = w.CustomerID
JOIN CustodyHoldings ch ON w.WalletID = ch.WalletID;
GO

-- VIEW 2: Liquidity Risk Monitor
CREATE VIEW vw_LiquidityRiskMonitor AS
SELECT
    lp.PoolDate,
    lp.TotalBTCReserve,
    lp.TotalUSDReserve,
    lp.MinReserveRatio,
    lp.ActualReserveRatio,
    lp.LiquidityStatus,
    ROUND(lp.ActualReserveRatio - lp.MinReserveRatio, 2) AS ReserveBuffer,
    CASE 
        WHEN lp.ActualReserveRatio < lp.MinReserveRatio THEN 'BREACH'
        WHEN lp.ActualReserveRatio < lp.MinReserveRatio + 2 THEN 'WARNING'
        ELSE 'HEALTHY'
    END AS RegulatoryStatus,
    er.BTCUSD,
    ROUND(lp.TotalBTCReserve * er.BTCUSD, 2) AS TotalPortfolioUSD
FROM LiquidityPool lp
JOIN ExchangeRates er ON lp.PoolDate = er.RateDate;
GO

-- VIEW 3: Transaction Analysis
CREATE VIEW vw_TransactionAnalysis AS
SELECT
    t.TransactionID,
    t.TransactionType,
    t.BTCAmount,
    t.USDAmount,
    t.TransactionDate,
    t.Status,
    t.Fee,
    c.FullName,
    c.Country,
    c.RiskTier,
    w.WalletType,
    ROUND(t.Fee * t.BTCAmount * er.BTCUSD, 2) AS FeeUSDValue,
    DATENAME(MONTH, t.TransactionDate) AS TransactionMonth
FROM Transactions t
JOIN BitcoinWallets w ON t.WalletID = w.WalletID
JOIN Customers c ON w.CustomerID = c.CustomerID
CROSS JOIN (SELECT TOP 1 BTCUSD FROM ExchangeRates ORDER BY RateDate DESC) er;
GO

-- VIEW 4: Concentration Risk
CREATE VIEW vw_ConcentrationRisk AS
SELECT
    c.FullName,
    c.Country,
    c.AccountType,
    c.RiskTier,
    ch.BTCAmount,
    ch.USDValueAtDate,
    ROUND((ch.USDValueAtDate / SUM(ch.USDValueAtDate) OVER()) * 100, 2) AS ConcentrationPct,
    CASE
        WHEN (ch.USDValueAtDate / SUM(ch.USDValueAtDate) OVER()) * 100 > 15 THEN 'High Concentration'
        WHEN (ch.USDValueAtDate / SUM(ch.USDValueAtDate) OVER()) * 100 > 8 THEN 'Medium Concentration'
        ELSE 'Low Concentration'
    END AS ConcentrationFlag
FROM Customers c
JOIN BitcoinWallets w ON c.CustomerID = w.CustomerID
JOIN CustodyHoldings ch ON w.WalletID = ch.WalletID;
GO

-- VIEW 5: Stress Test Summary
CREATE VIEW vw_StressTestSummary AS
SELECT
    s.ScenarioName,
    s.BTCPriceDrop,
    s.WithdrawalSurge,
    s.LiquidityImpact,
    s.BankSolvencyStatus,
    s.TestedDate,
    lp.TotalUSDReserve,
    ROUND(lp.TotalUSDReserve + s.LiquidityImpact, 2) AS PostStressUSDReserve,
    ROUND((s.LiquidityImpact / lp.TotalUSDReserve) * 100, 2) AS ImpactPct
FROM StressTestScenarios s
CROSS JOIN (SELECT TOP 1 * FROM LiquidityPool ORDER BY PoolDate DESC) lp;
GO

-- VIEW 6: Risk Dashboard
CREATE VIEW vw_RiskDashboard AS
SELECT
    rm.MetricDate,
    rm.ConcentrationRisk,
    rm.LiquidityRisk,
    rm.VolatilityRisk,
    rm.OverallRiskScore,
    rm.RiskLevel,
    er.BTCUSD,
    er.DailyChange,
    er.Volatility,
    lp.ActualReserveRatio,
    lp.LiquidityStatus
FROM RiskMetrics rm
LEFT JOIN ExchangeRates er ON rm.MetricDate = er.RateDate
LEFT JOIN LiquidityPool lp ON rm.MetricDate = lp.PoolDate;
GO
