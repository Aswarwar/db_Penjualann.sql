Nama : Aswar
Nim : D0224326


CREATE TABLE pelanggan (
  id_pelanggan INT AUTO_INCREMENT PRIMARY KEY,
  nama_pelanggan VARCHAR(255) ,
  alamat_pelanggan VARCHAR(255) ,
  telepon_pelanggan VARCHAR(20) 
);


CREATE TABLE produk (
  id_produk INT AUTO_INCREMENT PRIMARY KEY,
  nama_produk VARCHAR(255) ,
  harga_produk INT,
  stok_produk INT 
);


CREATE TABLE transaksi (
  id_transaksi INT AUTO_INCREMENT PRIMARY KEY,
  id_pelanggan INT,
  id_produk INT ,
  tanggal_transaksi DATE ,
  jumlah_transaksi INT ,
  FOREIGN KEY (id_pelanggan) REFERENCES pelanggan(id_pelanggan),
  FOREIGN KEY (id_produk) REFERENCES produk(id_produk)
);


INSERT INTO pelanggan (nama_pelanggan, alamat_pelanggan, telepon_pelanggan) VALUES
('John Doe', 'Jl. Raya No. 1', '081123456789'),
('Jane Doe', 'Jl. Raya No. 2', '081123456790'),
('Bob Smith', 'Jl. Raya No. 3', '081123456791'),
('Alice Johnson', 'Jl. Raya No. 4', '081123456792'),
('Mike Brown', 'Jl. Raya No. 5', '081123456793'),
('Emily Davis', 'Jl. Raya No. 6', '081123456794'),
('Tom Harris', 'Jl. Raya No. 7', '081123456795'),
('Linda Martin', 'Jl. Raya No. 8', '081123456796'),
('David Lee', 'Jl. Raya No. 9', '081123456797'),
('Sarah Taylor', 'Jl. Raya No. 10', '081123456798'),
('Kevin White', 'Jl. Raya No. 11', '081123456799'),
('Olivia Thompson', 'Jl. Raya No. 12', '081123456800'),
('Alexander Hall', 'Jl. Raya No. 13', '081123456801'),
('Ava Garcia', 'Jl. Raya No. 14', '081123456802'),
('Ethan Walker', 'Jl. Raya No. 15', '081123456803');


INSERT INTO produk (nama_produk, harga_produk, stok_produk) VALUES
('Produk A', 10000, 10),
('Produk B', 20000, 20),
('Produk C', 30000, 30),
('Produk D', 40000, 40),
('Produk E', 50000, 50),
('Produk F', 60000, 60),
('Produk G', 70000, 70),
('Produk H', 80000, 80),
('Produk I', 90000, 90),
('Produk J', 100000, 100),
('Produk K', 110000, 110),
('Produk L', 120000, 120),
('Produk M', 130000, 130),
('Produk N', 140000, 140),
('Produk O', 150000, 150);


INSERT INTO transaksi (id_pelanggan, id_produk, tanggal_transaksi, jumlah_transaksi) VALUES
(1, 1, '2022-01-01', 2),
(2, 2, '2022-01-02', 3),
(3, 3, '2022-01-03', 4),
(4, 4, '2022-01-04', 5),
(5, 5, '2022-01-05', 6),
(6, 6, '2022-01-06', 7),
(7, 7, '2022-01-07', 8),
(8, 8, '2022-01-08', 9),
(9, 9, '2022-01-09', 10),
(10, 10, '2022-01-10', 11),
(11, 11, '2022-01-11', 12),
(12, 12, '2022-01-12', 13),
(13, 13, '2022-01-13', 14),
(14, 14, '2022-01-14', 15),
(15, 15, '2022-01-15', 16);

MariaDB [aswar]> desc pelanggan;
+-------------------+--------------+------+-----+---------+----------------+
| Field             | Type         | Null | Key | Default | Extra          |
+-------------------+--------------+------+-----+---------+----------------+
| id_pelanggan      | int(11)      | NO   | PRI | NULL    | auto_increment |
| nama_pelanggan    | varchar(255) | YES  |     | NULL    |                |
| alamat_pelanggan  | varchar(255) | YES  |     | NULL    |                |
| telepon_pelanggan | varchar(20)  | YES  |     | NULL    |                |
+-------------------+--------------+------+-----+---------+----------------+
4 rows in set (0.033 sec)

MariaDB [aswar]> desc produk;
+--------------+--------------+------+-----+---------+----------------+
| Field        | Type         | Null | Key | Default | Extra          |
+--------------+--------------+------+-----+---------+----------------+
| id_produk    | int(11)      | NO   | PRI | NULL    | auto_increment |
| nama_produk  | varchar(255) | YES  |     | NULL    |                |
| harga_produk | int(11)      | YES  |     | NULL    |                |
| stok_produk  | int(11)      | YES  |     | NULL    |                |
+--------------+--------------+------+-----+---------+----------------+
4 rows in set (0.006 sec)

MariaDB [aswar]> desc transaksi;
+-------------------+---------+------+-----+---------+----------------+
| Field             | Type    | Null | Key | Default | Extra          |
+-------------------+---------+------+-----+---------+----------------+
| id_transaksi      | int(11) | NO   | PRI | NULL    | auto_increment |
| id_pelanggan      | int(11) | YES  | MUL | NULL    |                |
| id_produk         | int(11) | YES  | MUL | NULL    |                |
| tanggal_transaksi | date    | YES  |     | NULL    |                |
| jumlah_transaksi  | int(11) | YES  |     | NULL    |                |
+-------------------+---------+------+-----+---------+----------------+
5 rows in set (0.007 sec)

MariaDB [aswar]>

