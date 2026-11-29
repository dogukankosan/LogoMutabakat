-- Web service database (MS SQL Server)
-- Used by the desktop app through the connection saved in "Web Servis Ayarları".
-- Column list is derived from the queries in the application; adjust sizes if needed.

IF OBJECT_ID(N'dbo.CustomersConsensus', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.CustomersConsensus
    (
        ID               INT IDENTITY(1,1) NOT NULL CONSTRAINT PK_CustomersConsensus PRIMARY KEY,
        CustomerName     NVARCHAR(250) NOT NULL,
        CustomerToken    NVARCHAR(64)  NOT NULL,
        CustomerPassword NVARCHAR(64)  NOT NULL,
        -- Counters are stored encrypted (AES, base64) by the application
        WpCount          NVARCHAR(200) NULL,
        MailCount        NVARCHAR(200) NULL,
        WpStartCount     NVARCHAR(200) NULL,
        MailStartCount   NVARCHAR(200) NULL,
        CONSTRAINT UQ_CustomersConsensus_Name  UNIQUE (CustomerName),
        CONSTRAINT UQ_CustomersConsensus_Token UNIQUE (CustomerToken, CustomerPassword)
    );
END
GO

IF OBJECT_ID(N'dbo.Conseus', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.Conseus
    (
        ID              INT IDENTITY(1,1) NOT NULL CONSTRAINT PK_Conseus PRIMARY KEY,
        SourceRef       INT            NOT NULL,          -- ID of the row in local SQLite "Consensus" table
        CustomerID      INT            NOT NULL,          -- dbo.CustomersConsensus.ID
        PDFFile         VARBINARY(MAX) NULL,
        SendDate        DATETIME       NOT NULL CONSTRAINT DF_Conseus_SendDate DEFAULT (GETDATE()),
        SendType        NVARCHAR(20)   NOT NULL,          -- 1 = WhatsApp, 2 = Mail
        ResponseMessage NVARCHAR(500)  NULL,              -- e.g. 'Onaylandı' / rejection reason
        ResponseDate    DATETIME       NULL,
        ResponsePerson  NVARCHAR(150)  NULL,
        ResponsePhone   NVARCHAR(30)   NULL,
        CONSTRAINT FK_Conseus_Customer FOREIGN KEY (CustomerID) REFERENCES dbo.CustomersConsensus (ID)
    );

    CREATE INDEX IX_Conseus_CustomerID ON dbo.Conseus (CustomerID) INCLUDE (SourceRef, ResponseMessage);
END
GO
