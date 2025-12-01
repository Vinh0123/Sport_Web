-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Máy chủ: 127.0.0.1
-- Thời gian đã tạo: Th12 01, 2025 lúc 02:55 PM
-- Phiên bản máy phục vụ: 10.4.32-MariaDB
-- Phiên bản PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Cơ sở dữ liệu: `sportsshop`
--

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `cartitem`
--

CREATE TABLE `cartitem` (
  `cart_item_id` int(11) NOT NULL,
  `cart_id` int(11) DEFAULT NULL,
  `product_id` int(11) DEFAULT NULL,
  `quantity` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `cartitem`
--

INSERT INTO `cartitem` (`cart_item_id`, `cart_id`, `product_id`, `quantity`) VALUES
(1, 7, 2, 1);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `category`
--

CREATE TABLE `category` (
  `category_id` int(11) NOT NULL,
  `name` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `category`
--

INSERT INTO `category` (`category_id`, `name`) VALUES
(1, 'Trang phục Bóng chày'),
(2, 'Thiết bị & Phụ kiện'),
(3, 'Phụ kiện Khác');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `favorite`
--

CREATE TABLE `favorite` (
  `favorite_id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `product_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `order`
--

CREATE TABLE `order` (
  `order_id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `order_date` datetime DEFAULT NULL,
  `status` varchar(255) DEFAULT NULL,
  `total_amount` decimal(10,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `orderitem`
--

CREATE TABLE `orderitem` (
  `order_item_id` int(11) NOT NULL,
  `order_id` int(11) DEFAULT NULL,
  `product_id` int(11) DEFAULT NULL,
  `quantity` int(11) DEFAULT NULL,
  `price` decimal(10,3) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `paymentmethod`
--

CREATE TABLE `paymentmethod` (
  `payment_id` int(11) NOT NULL,
  `method` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `paymentorder`
--

CREATE TABLE `paymentorder` (
  `order_id` int(11) NOT NULL,
  `payment_id` int(11) NOT NULL,
  `payment_date` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `product`
--

CREATE TABLE `product` (
  `product_id` int(11) NOT NULL,
  `name` varchar(255) DEFAULT NULL,
  `size` int(11) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `price` decimal(10,3) DEFAULT NULL,
  `old_price` decimal(10,3) DEFAULT NULL,
  `discount` int(11) DEFAULT NULL,
  `stock` int(11) DEFAULT NULL,
  `color` varchar(255) DEFAULT NULL,
  `category_id` int(11) DEFAULT NULL,
  `image_url` varchar(255) DEFAULT NULL,
  `is_best_seller` tinyint(1) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `product`
--

INSERT INTO `product` (`product_id`, `name`, `size`, `description`, `price`, `old_price`, `discount`, `stock`, `color`, `category_id`, `image_url`, `is_best_seller`) VALUES
(1, 'Áo Jersey MLB Yankees Sọc Vintage', 0, 'Áo đấu bóng chày form rộng với sọc đen/trắng, logo Yankees thêu. Vải polyester thoáng khí, thấm hút mồ hôi tốt.', 1000000.000, 1200000.000, 0, 50, 'Black/White', 1, 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQJeP41c37UH_EKjGe2YE5h7d7Spvw-MNdDpw&s', 1),
(2, 'Áo Jersey MLB Dodgers Xanh Navy', 0, 'Áo đấu chính thức của đội Dodgers, màu xanh navy cổ điển. Chất liệu Dry-Fit co giãn, thích hợp cho thi đấu.', 1200000.000, 1400000.000, 0, 45, 'Navy Blue', 1, 'https://product.hstatic.net/200000642007/product/07bll_3atsv0334_1_e6f6651667824c679b026944f2c3bf7c_7a57b5081a8b41149a8de48082801393.jpg', 1),
(3, 'Mũ 9Forty New Era Red Sox', 0, 'Mũ New Era 9Forty điều chỉnh được, màu đỏ thẫm. Logo Red Sox thêu nổi.', 1900000.000, 2000000.000, 0, 30, 'Deep Red', 1, 'https://genkorea.com.vn/img_data/images/mu_luoi_trai/mu_co_chu/mu_mlb_lettering_unstructured_ball_cap_boston_red_sox_navy.png', 1),
(4, 'Quần Game Day Elite Grey', 0, 'Quần dài thi đấu chuyên dụng, có đệm ở đầu gối, chất liệu chống rách. Phù hợp cho cầu thủ chuyên nghiệp.', 1350000.000, 1550000.000, 0, 40, 'Grey', 1, 'https://cdn.vuahanghieu.com/unsafe/0x0/left/top/smart/filters:quality(90)/https://admin.vuahanghieu.com/upload/news/content/2023/08/quan-jogger-nu-mlb-basic-small-logo-boston-red-sox-3aptb0134-43mgs-mau-xam-2-jpg-1692954690-25082023161130.jpg', 1),
(5, 'Áo Khoác Varsity Bóng Bàn Premium', 0, 'Áo khoác phong cách bóng chày (Varsity Jacket) cao cấp, thân len tay da, họa tiết thêu lớn sau lưng.', 3200000.000, 3420000.000, 0, 25, 'Cream/Green', 1, 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTVeEG3YRgkKfeestn63i2gmKSH22dS7gWPJw&s', 1),
(6, 'Vợt Bóng Bàn Stiga Carbon Pro', 34, 'Vợt thi đấu chuyên nghiệp, cốt vợt 7 lớp (5 gỗ + 2 Carbon), sử dụng mút cao su ITTF approved.', 6300000.000, 7000000.000, 0, 20, 'Natural Wood', 2, 'https://thethaonamviet.vn/wp-content/uploads/2021/10/vot-bong-ban-stiga-5.jpg', 1),
(7, 'Vợt Bóng Bàn Butterfly Timo Boll ALC', 32, 'Cốt vợt Arylate-Carbon cao cấp, tốc độ và kiểm soát tuyệt vời, được các VĐV hàng đầu sử dụng.', 3000000.000, 3500000.000, 0, 35, 'Silver/Blue', 2, 'https://bongban.fanciko.com/wp-content/uploads/2021/03/butterfly-timo-boll-alc.jpg', 1),
(9, 'Bóng bàn Da Cứng (Hộp 12 quả)', 9, 'Hộp 12 quả bóng bàn thi đấu chính thức, vỏ da thật, ruột cork và cao su nén.', 4400000.000, 4800000.000, 0, 20, 'White', 2, 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRZqxfUnRuQQWksOb3wVEwBYIRpZlQ0njInkw&s', 0),
(12, 'Túi Đựng Vợt (Bat Bag) Cao Cấp', 0, 'Túi đựng thiết bị lớn, chứa được 4 vợt, 2 găng tay và mũ. Có ngăn riêng cho giày.', 2200000.000, 2500000.000, 0, 40, 'Black', 3, 'https://product.hstatic.net/1000007560/product/tui_gay_golf_jet_black_premium_stand_bag_tb20sxsf-01_titleist__1__07a0252d213149788fefcf79acc10b8f_1024x1024.jpg', 1),
(13, 'Mũ Drip FOG Essentials', 0, 'Mũ lưỡi trai phong cách tối giản, màu trắng kem (Parley Edition).', 2700000.000, 3000000.000, 0, 28, 'Cream', 3, 'https://img.lazcdn.com/g/p/6880153a9fcd10f26fc6360d3191e61a.jpg_960x960q80.jpg_.webp', 1),
(14, 'Tất Bóng Chày Cao Cổ Sọc Đỏ', 0, 'Tất cao cổ chuyên dụng, chất liệu thoáng khí, sọc đỏ/trắng nổi bật. Giúp giảm ma sát.', 2100000.000, 2500000.000, 0, 35, 'White/Red', 3, 'https://cdn.vuahanghieu.com/unsafe/0x900/left/top/smart/filters:quality(90)/https://admin.vuahanghieu.com/upload/product/2022/08/tat-mlb-cao-co-diamond-monogram-knee-socks-boston-red-sox-3asokm12n-43wis-mau-do-62feee4b26e3c-19082022085835.jpg', 0),
(15, 'Túi Đeo Chéo MLB Mini Logo', 0, 'Túi nhỏ gọn đựng vật dụng cá nhân, logo đội bóng (Yankees) thêu nhỏ.', 2700000.000, 3000000.000, 0, 25, 'Navy Blue', 3, 'https://bizweb.dktcdn.net/100/034/995/products/mlb-monogram-ny-mini-bag-1.jpg?v=1653631663033', 0),
(16, 'Mũ Vành Rộng (Bucket Hat) MLB', 0, 'Mũ vành tròn (Bucket Hat) với logo đội bóng thêu nhỏ. Phong cách thời trang.', 4010000.000, 3590000.000, 0, 50, 'Grey', 3, 'https://cdn.vuahanghieu.com/unsafe/0x0/left/top/smart/filters:quality(90)/https://admin.vuahanghieu.com/upload/news/content/2024/06/mu-mlb-diamond-monogram-bucket-hat-new-york-yankees-32cp38111-50l-mau-den-jpg-1718599731-17062024114851.jpg', 0),
(17, 'Áo Sơ Mi (Casual) Kẻ Sọc', 0, 'Áo sơ mi cài khuy, phong cách bóng chày (Jersey Casual), họa tiết kẻ sọc.', 590000.000, 413000.000, 0, 100, 'Black/White', 1, 'https://dongphucbonmua.com/wp-content/uploads/2024/11/51.jpg', 0),
(18, 'Áo Phông In Hình Cầu Thủ', 0, 'Áo phông cotton 100%, in hình cầu thủ hoặc biểu tượng đội bóng nổi tiếng.', 490000.000, 343000.000, 0, 150, 'Light Navy', 1, 'https://dongphuchaianh.com/wp-content/uploads/2022/02/ao-dong-phuc-lop-bong-chay-miami.jpg', 1),
(19, 'Túi Đựng Bóng Lưới (Mesh Ball Bag)', 0, 'Túi lưới chuyên dụng để đựng 2-3 tá bóng luyện tập. Nhẹ và dễ mang theo.', 1250000.000, 875000.000, 0, 120, 'Black', 3, 'https://image.made-in-china.com/202f0j00UiyckVfFEpbK/Football-Mesh-Ball-Bag-Black-Mesh-Bag-Logo-Support-Sports-Travel-Backpack.webp', 1),
(21, 'Mũ Snapback Yankees Đen (Unstructured)', 0, 'Mũ Yankees dạng không cấu trúc (Unstructured), vải Coolfield nhẹ, thoải mái.', 1250000.000, 875000.000, 0, 200, 'Black', 3, 'https://cdn.vuahanghieu.com/unsafe/0x900/left/top/smart/filters:quality(90)/https://admin.vuahanghieu.com/upload/product/2020/06/mu-mlb-unisex-new-york-yankees-cp77-mau-den-5efab8434f811-30062020105755.jpg', 0),
(25, 'Áo Hoodie Baseball Logo Lớn', 0, 'Áo hoodie có mũ, in logo đội bóng chày lớn. Chất liệu nỉ dày dặn, ấm áp.', 490000.000, 343000.000, 0, 60, 'Corduroy', 1, 'https://cdn.vuahanghieu.com/unsafe/0x900/left/top/smart/filters:quality(90)/https://admin.vuahanghieu.com/upload/product/2022/09/ao-hoodie-mlb-logo-basic-overfit-hoodie-la-dodgers-3ahdb0114-07ldd-mau-tim-6316f68727845-06092022142807.jpg', 0),
(26, 'Tất Luyện Tập Compression (Đôi)', 0, 'Tất bó cơ (Compression Socks) cao cấp, giúp cải thiện tuần hoàn máu khi tập luyện.', 450000.000, 315000.000, 0, 150, 'Multicolor', 3, 'https://ycb.vn/wp-content/uploads/2022/05/compressport-run-training-socks-2-pack-003-800x800.jpg', 1),
(27, 'Tất Bóng Bàn Sọc Ngang', 0, 'Tất cao cổ sọc ngang (Zebra stripes), thiết kế fun và nổi bật.', 450000.000, 315000.000, 0, 120, 'Zebra', 3, 'https://pos.nvncdn.com/05ffa2-86815/ps/20231004_JyLjygccNr.jpeg?v=1696401848', 1),
(28, 'Băng Cổ Tay Thấm Mồ Hôi (Wrist Band)', 0, 'Bộ 2 băng cổ tay cotton, thấm mồ hôi hiệu quả khi thi đấu.', 450000.000, 315000.000, 0, 110, 'Diamond', 3, 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTxWDeR22DURxE4IY9j69lov1UsFsyE57AN8g&s', 0),
(29, 'Túi Đựng Giày (Shoe Bag) Vải Bố', 0, 'Túi vải bố nhỏ gọn, chuyên đựng giày thi đấu, giúp giữ vệ sinh cho túi đựng gậy.', 3999000.000, 3890000.000, 0, 200, 'Stripe', 3, 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTcNscuHodl9q_-UfAC_d50asEUHSHsC_oF9A&s', 0),
(30, 'Áo Polo Thể Thao Màu Trơn', 0, 'Áo polo cổ bẻ, chất liệu thể thao (sport fabric), phù hợp mặc ngoài sân.', 3500000.000, 3200000.000, 0, 100, 'String', 1, 'https://product.hstatic.net/200000690725/product/fstp027-20_53596787031_o_1b08c3c515734eac8d6e53be85e3e6cc_master.jpg', 1),
(31, 'Áo Len Cổ Cao (Mockneck) Team Logo', 0, 'Áo len dệt kim cổ cao, thêu logo đội bóng nhỏ, giữ ấm trong thời tiết lạnh.', 4800000.000, 4200000.000, 0, 150, 'Dark Heather Oatmeal', 1, 'https://4men.com.vn/thumbs/2022/11/ao-len-co-lo-tron-al008-mau-reu-21964-p.JPG', 1),
(32, 'Quần Jogger Fleece (Tập Luyện)', 0, 'Quần jogger chất liệu fleece (nỉ) mềm mại, cạp chun co giãn, dùng cho luyện tập.', 2500000.000, 2200000.000, 0, 200, 'Black', 1, 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcT9Ulz4ho3M-q1iaWfypbrdDIYbdb0lIfIXqQ&s', 0),
(33, 'Quần Short Nỉ Tập Luyện', 0, 'Quần short nỉ (sweatshorts) thoải mái, thích hợp cho các buổi tập nhẹ.', 2700000.000, 2400000.000, 0, 120, 'Dark Heather Oatmeal', 1, 'https://bizweb.dktcdn.net/100/340/361/products/imgi-34-jw2495-01-laydown.jpg?v=1756429925630', 0),
(34, 'Áo Phông Graphic Slogan Baseball', 0, 'Áo phông cotton in họa tiết hoặc slogan liên quan đến bóng chày.', 3200000.000, 2900000.000, 0, 180, 'White Ice Cream', 1, 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSo4aX9RN08Ce6IobTT6Wm91AIYa8XOGB9n9g&s', 0),
(35, 'Áo Polo Lacoste Vận Động', 0, 'Áo polo Lacoste chuyên dụng cho vận động viên, thoáng khí.', 2800000.000, 2400000.000, 0, 250, 'Color Matching', 1, 'https://cdn.vuahanghieu.com/unsafe/0x900/left/top/smart/filters:quality(90)/https://admin.vuahanghieu.com/upload/product/2023/06/ao-polo-nam-lacoste-active-movement-3d-signature-polo-shirt-ph5526-mau-do-649166338bb95-20062023154123.jpg', 1);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `shoppingcart`
--

CREATE TABLE `shoppingcart` (
  `cart_id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `shoppingcart`
--

INSERT INTO `shoppingcart` (`cart_id`, `user_id`) VALUES
(8, NULL),
(9, NULL),
(10, NULL),
(11, NULL),
(12, NULL),
(13, NULL),
(14, NULL),
(15, NULL),
(16, NULL),
(17, NULL),
(18, NULL),
(19, NULL),
(20, NULL),
(21, NULL),
(22, NULL),
(23, NULL),
(24, NULL),
(25, NULL),
(26, NULL),
(27, NULL),
(28, NULL),
(29, NULL),
(30, NULL),
(31, NULL),
(32, NULL),
(33, NULL),
(34, NULL),
(35, NULL),
(36, NULL),
(37, NULL),
(38, NULL),
(39, NULL),
(40, NULL),
(41, NULL),
(42, NULL),
(43, NULL),
(44, NULL),
(45, NULL),
(46, NULL),
(47, NULL),
(48, NULL),
(49, NULL),
(50, NULL),
(51, NULL),
(52, NULL),
(53, NULL),
(54, NULL),
(55, NULL),
(56, NULL),
(57, NULL),
(58, NULL),
(59, NULL),
(60, NULL),
(7, 1);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `user`
--

CREATE TABLE `user` (
  `user_id` int(11) NOT NULL,
  `name` varchar(255) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `password` varchar(255) DEFAULT NULL,
  `role` varchar(255) DEFAULT 'user'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `user`
--

INSERT INTO `user` (`user_id`, `name`, `email`, `password`, `role`) VALUES
(1, 'Admin Cửa Hàng', 'admin@.com', '$2y$10$YtjmJyZZ0LTCX5.dknWFIOODW2HjnM/TbmZLDMG0moQD5gdYXavRa', 'admin'),
(2, 'Admin Cửa Hàng', 'admin@gmail.com', '123123', 'admin');

--
-- Chỉ mục cho các bảng đã đổ
--

--
-- Chỉ mục cho bảng `cartitem`
--
ALTER TABLE `cartitem`
  ADD PRIMARY KEY (`cart_item_id`),
  ADD KEY `cart_id` (`cart_id`),
  ADD KEY `product_id` (`product_id`);

--
-- Chỉ mục cho bảng `category`
--
ALTER TABLE `category`
  ADD PRIMARY KEY (`category_id`);

--
-- Chỉ mục cho bảng `favorite`
--
ALTER TABLE `favorite`
  ADD PRIMARY KEY (`favorite_id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `product_id` (`product_id`);

--
-- Chỉ mục cho bảng `order`
--
ALTER TABLE `order`
  ADD PRIMARY KEY (`order_id`),
  ADD KEY `user_id` (`user_id`);

--
-- Chỉ mục cho bảng `orderitem`
--
ALTER TABLE `orderitem`
  ADD PRIMARY KEY (`order_item_id`),
  ADD KEY `order_id` (`order_id`),
  ADD KEY `product_id` (`product_id`);

--
-- Chỉ mục cho bảng `paymentmethod`
--
ALTER TABLE `paymentmethod`
  ADD PRIMARY KEY (`payment_id`);

--
-- Chỉ mục cho bảng `paymentorder`
--
ALTER TABLE `paymentorder`
  ADD PRIMARY KEY (`order_id`,`payment_id`),
  ADD KEY `payment_id` (`payment_id`);

--
-- Chỉ mục cho bảng `product`
--
ALTER TABLE `product`
  ADD PRIMARY KEY (`product_id`),
  ADD KEY `category_id` (`category_id`);

--
-- Chỉ mục cho bảng `shoppingcart`
--
ALTER TABLE `shoppingcart`
  ADD PRIMARY KEY (`cart_id`),
  ADD UNIQUE KEY `user_id` (`user_id`);

--
-- Chỉ mục cho bảng `user`
--
ALTER TABLE `user`
  ADD PRIMARY KEY (`user_id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT cho các bảng đã đổ
--

--
-- AUTO_INCREMENT cho bảng `cartitem`
--
ALTER TABLE `cartitem`
  MODIFY `cart_item_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT cho bảng `category`
--
ALTER TABLE `category`
  MODIFY `category_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT cho bảng `favorite`
--
ALTER TABLE `favorite`
  MODIFY `favorite_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `order`
--
ALTER TABLE `order`
  MODIFY `order_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `orderitem`
--
ALTER TABLE `orderitem`
  MODIFY `order_item_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `paymentmethod`
--
ALTER TABLE `paymentmethod`
  MODIFY `payment_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `product`
--
ALTER TABLE `product`
  MODIFY `product_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=45;

--
-- AUTO_INCREMENT cho bảng `shoppingcart`
--
ALTER TABLE `shoppingcart`
  MODIFY `cart_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=61;

--
-- AUTO_INCREMENT cho bảng `user`
--
ALTER TABLE `user`
  MODIFY `user_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- Các ràng buộc cho các bảng đã đổ
--

--
-- Các ràng buộc cho bảng `cartitem`
--
ALTER TABLE `cartitem`
  ADD CONSTRAINT `cartitem_ibfk_1` FOREIGN KEY (`cart_id`) REFERENCES `shoppingcart` (`cart_id`),
  ADD CONSTRAINT `cartitem_ibfk_2` FOREIGN KEY (`product_id`) REFERENCES `product` (`product_id`);

--
-- Các ràng buộc cho bảng `favorite`
--
ALTER TABLE `favorite`
  ADD CONSTRAINT `favorite_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `user` (`user_id`),
  ADD CONSTRAINT `favorite_ibfk_2` FOREIGN KEY (`product_id`) REFERENCES `product` (`product_id`);

--
-- Các ràng buộc cho bảng `order`
--
ALTER TABLE `order`
  ADD CONSTRAINT `order_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `user` (`user_id`);

--
-- Các ràng buộc cho bảng `orderitem`
--
ALTER TABLE `orderitem`
  ADD CONSTRAINT `orderitem_ibfk_1` FOREIGN KEY (`order_id`) REFERENCES `order` (`order_id`),
  ADD CONSTRAINT `orderitem_ibfk_2` FOREIGN KEY (`product_id`) REFERENCES `product` (`product_id`);

--
-- Các ràng buộc cho bảng `paymentorder`
--
ALTER TABLE `paymentorder`
  ADD CONSTRAINT `paymentorder_ibfk_1` FOREIGN KEY (`order_id`) REFERENCES `order` (`order_id`),
  ADD CONSTRAINT `paymentorder_ibfk_2` FOREIGN KEY (`payment_id`) REFERENCES `paymentmethod` (`payment_id`);

--
-- Các ràng buộc cho bảng `product`
--
ALTER TABLE `product`
  ADD CONSTRAINT `product_ibfk_1` FOREIGN KEY (`category_id`) REFERENCES `category` (`category_id`);

--
-- Các ràng buộc cho bảng `shoppingcart`
--
ALTER TABLE `shoppingcart`
  ADD CONSTRAINT `shoppingcart_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `user` (`user_id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
