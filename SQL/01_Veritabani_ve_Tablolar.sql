CREATE DATABASE KozmetikMagazaDB;
GO

USE KozmetikMagazaDB;
GO

-- 1. Kategoriler Tablosu
CREATE TABLE Kategoriler (
    KategoriID INT IDENTITY(1,1) PRIMARY KEY,
    KategoriAdi NVARCHAR(50) NOT NULL
);

-- 2. Markalar Tablosu
CREATE TABLE Markalar (
    MarkaID INT IDENTITY(1,1) PRIMARY KEY,
    MarkaAdi NVARCHAR(50) NOT NULL,
    Ulke NVARCHAR(50) NULL
);

-- 3. Müşteriler Tablosu
CREATE TABLE Musteriler (
    MusteriID INT IDENTITY(1,1) PRIMARY KEY,
    Ad NVARCHAR(50) NOT NULL,
    Soyad NVARCHAR(50) NOT NULL,
    Telefon NVARCHAR(15) NULL,
    Email NVARCHAR(100) NULL,
    Sehir NVARCHAR(50) NULL,
    KayitTarihi DATETIME NOT NULL DEFAULT GETDATE()
);

-- 4. Ürünler Tablosu
CREATE TABLE Urunler (
    UrunID INT IDENTITY(1,1) PRIMARY KEY,
    UrunAdi NVARCHAR(100) NOT NULL,
    KategoriID INT NOT NULL FOREIGN KEY REFERENCES Kategoriler(KategoriID),
    MarkaID INT NOT NULL FOREIGN KEY REFERENCES Markalar(MarkaID),
    Fiyat DECIMAL(10,2) NOT NULL,
    Stok INT NOT NULL,
    Barkod NVARCHAR(30) NULL
);

-- 5. Siparişler Tablosu
CREATE TABLE Siparisler (
    SiparisID INT IDENTITY(1,1) PRIMARY KEY,
    MusteriID INT NOT NULL FOREIGN KEY REFERENCES Musteriler(MusteriID),
    SiparisTarihi DATETIME NOT NULL DEFAULT GETDATE(),
    ToplamTutar DECIMAL(10,2) NOT NULL DEFAULT 0
);

-- 6. Sipariş Detayları Tablosu
CREATE TABLE SiparisDetaylari (
    DetayID INT IDENTITY(1,1) PRIMARY KEY,
    SiparisID INT NOT NULL FOREIGN KEY REFERENCES Siparisler(SiparisID),
    UrunID INT NOT NULL FOREIGN KEY REFERENCES Urunler(UrunID),
    Adet INT NOT NULL,
    BirimFiyat DECIMAL(10,2) NOT NULL
);
GO