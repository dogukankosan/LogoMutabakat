-- Local settings database (Database\Settings.db)
-- Created automatically on first run by DatabaseInitializer when the file is missing.

CREATE TABLE IF NOT EXISTS "AdminLogin" (
    "ID"            INTEGER NOT NULL UNIQUE,
    "UserName"      TEXT NOT NULL UNIQUE,
    "UserPassword"  TEXT NOT NULL,
    PRIMARY KEY("ID" AUTOINCREMENT)
);

CREATE TABLE IF NOT EXISTS "SqlConnectionString" (
    "SQLConnectString" VARCHAR(500) NOT NULL
);

CREATE TABLE IF NOT EXISTS "CompanySettings" (
    "LogoCompanyCode" TEXT NOT NULL,
    "LogoPeriod"      TEXT NOT NULL,
    "CompanyName"     TEXT NOT NULL,
    "IsConMonth"      INTEGER,
    "ISTL"            INTEGER
);

CREATE TABLE IF NOT EXISTS "MailSettings" (
    "MailAdress" TEXT NOT NULL,
    "Password"   TEXT NOT NULL,
    "ServerName" TEXT NOT NULL,
    "Port"       INTEGER NOT NULL,
    "SSL"        INTEGER NOT NULL
);

CREATE TABLE IF NOT EXISTS "MailSettingsError" (
    "MailAdress"  TEXT NOT NULL,
    "Password"    TEXT NOT NULL,
    "ServerName"  TEXT NOT NULL,
    "Port"        INTEGER NOT NULL,
    "SSL"         INTEGER NOT NULL,
    "CompanyName" TEXT NOT NULL
);

CREATE TABLE IF NOT EXISTS "MailSignature" (
    "CompanyName"    TEXT NOT NULL,
    "Phone"          TEXT NOT NULL,
    "Adress"         TEXT NOT NULL,
    "CompanyImage"   TEXT NOT NULL,
    "CompanyWebSite" TEXT NOT NULL
);

CREATE TABLE IF NOT EXISTS "CompanyPDF" (
    "CompanyName"    TEXT NOT NULL,
    "CompanyAdress"  TEXT NOT NULL,
    "CompanyVKN"     TEXT NOT NULL,
    "CompanyPhone"   TEXT NOT NULL,
    "CompanyMail"    TEXT NOT NULL,
    "CompanyPicture" TEXT NOT NULL
);

CREATE TABLE IF NOT EXISTS "WhatsappSettings" (
    "WpClientID"  TEXT NOT NULL,
    "WpToken"     TEXT NOT NULL,
    "WpServiceID" TEXT NOT NULL,
    "TemplateID"  TEXT NOT NULL
);

CREATE TABLE IF NOT EXISTS "WebSettings" (
    "WebToken"         TEXT NOT NULL,
    "WebPassword"      TEXT NOT NULL,
    "SQLConnectString" TEXT NOT NULL,
    "WebAdres"         TEXT,
    "CompanyName"      TEXT
);

CREATE TABLE IF NOT EXISTS "ConsensusLog" (
    "MemoDescp" TEXT
);

CREATE TABLE IF NOT EXISTS "Consensus" (
    "ID"         INTEGER NOT NULL UNIQUE,
    "CustomerID" INTEGER NOT NULL,
    "SendType"   INTEGER NOT NULL,
    "SendDate"   TEXT NOT NULL DEFAULT (datetime('now', 'localtime')),
    "ConMonth"   INTEGER NOT NULL,
    "ConYear"    INTEGER NOT NULL,
    "Read"       INTEGER DEFAULT 0,
    "PDFFile"    BLOB,
    PRIMARY KEY("ID" AUTOINCREMENT)
);

-- Settings tables are single-row: the application only runs UPDATE on them.
INSERT INTO "SqlConnectionString" VALUES ('');
INSERT INTO "CompanySettings"     VALUES ('', '', '', 0, 1);
INSERT INTO "MailSettings"        VALUES ('', '', '', 587, 1);
INSERT INTO "MailSettingsError"   VALUES ('', '', '', 587, 1, '');
INSERT INTO "MailSignature"       VALUES ('', '', '', '', '');
INSERT INTO "CompanyPDF"          VALUES ('', '', '', '', '', '');
INSERT INTO "WhatsappSettings"    VALUES ('', '', '', '');
INSERT INTO "WebSettings"         VALUES ('', '', '', '', '');
INSERT INTO "ConsensusLog"        VALUES ('');
