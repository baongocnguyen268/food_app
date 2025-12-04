CREATE TABLE IF NOT EXISTS `user` (
    `user_id` INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
    
    `full_name` VARCHAR(255),
    `email` VARCHAR(255) NOT NULL UNIQUE,
    `password` VARCHAR(255),

    `isDeleted` TINYINT(1) NOT NULL DEFAULT 0,
    `createdAt` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `updatedAt` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP 
        ON UPDATE CURRENT_TIMESTAMP
);


CREATE TABLE IF NOT EXISTS `restaurant` (
    `res_id` INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
    
    `res_name` VARCHAR(255),
    `image` VARCHAR(255),
    `desc` VARCHAR(255),

    `isDeleted` TINYINT(1) NOT NULL DEFAULT 0,
    `createdAt` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `updatedAt` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP 
        ON UPDATE CURRENT_TIMESTAMP
);


CREATE TABLE IF NOT EXISTS `food_type` (
    `type_id` INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
    `type_name` VARCHAR(255),

    `isDeleted` TINYINT(1) NOT NULL DEFAULT 0,
    `createdAt` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `updatedAt` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP 
        ON UPDATE CURRENT_TIMESTAMP
);


CREATE TABLE IF NOT EXISTS `food` (
    `food_id` INT PRIMARY KEY NOT NULL AUTO_INCREMENT,

    `food_name` VARCHAR(255),
    `image` VARCHAR(255),
    `price` FLOAT,
    `desc` VARCHAR(255),

    `type_id` INT,

    `isDeleted` TINYINT(1) NOT NULL DEFAULT 0,
    `createdAt` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `updatedAt` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP 
        ON UPDATE CURRENT_TIMESTAMP,

    CONSTRAINT `fk_food_type`
        FOREIGN KEY (`type_id`) REFERENCES `food_type`(`type_id`)
);


CREATE TABLE IF NOT EXISTS `sub_food` (
    `sub_id` INT PRIMARY KEY NOT NULL AUTO_INCREMENT,

    `sub_name` VARCHAR(255),
    `sub_price` FLOAT,

    `food_id` INT,
    FOREIGN KEY (`food_id`) REFERENCES `food`(`food_id`),

    `isDeleted` TINYINT(1) NOT NULL DEFAULT 0,
    `createdAt` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `updatedAt` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP 
        ON UPDATE CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS `order` (
    `order_id` INT PRIMARY KEY NOT NULL AUTO_INCREMENT,

    `user_id` INT,
    `food_id` INT,
    `amount` INT,
    `code` VARCHAR(255),
    `arr_sub_id` VARCHAR(255),

    FOREIGN KEY (`user_id`) REFERENCES `user`(`user_id`),
    FOREIGN KEY (`food_id`) REFERENCES `food`(`food_id`),

    `isDeleted` TINYINT(1) NOT NULL DEFAULT 0,
    `createdAt` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `updatedAt` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP 
        ON UPDATE CURRENT_TIMESTAMP
);


CREATE TABLE IF NOT EXISTS `like_res` (
    `like_id` INT PRIMARY KEY NOT NULL AUTO_INCREMENT,

    `user_id` INT,
    `res_id` INT,
    `date_like` DATETIME,

    FOREIGN KEY (`user_id`) REFERENCES `user`(`user_id`),
    FOREIGN KEY (`res_id`) REFERENCES `restaurant`(`res_id`),

    `isDeleted` TINYINT(1) NOT NULL DEFAULT 0,
    `createdAt` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `updatedAt` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP 
        ON UPDATE CURRENT_TIMESTAMP
);


CREATE TABLE IF NOT EXISTS `rate_res` (
    `rate_id` INT PRIMARY KEY NOT NULL AUTO_INCREMENT,

    `user_id` INT,
    `res_id` INT,
    `amount` INT,
    `date_rate` DATETIME,

    FOREIGN KEY (`user_id`) REFERENCES `user`(`user_id`),
    FOREIGN KEY (`res_id`) REFERENCES `restaurant`(`res_id`),

    `isDeleted` TINYINT(1) NOT NULL DEFAULT 0,
    `createdAt` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `updatedAt` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP 
        ON UPDATE CURRENT_TIMESTAMP
);


INSERT INTO `user` (full_name, email, password)
VALUES
('Nguyễn Văn A', 'a@gmail.com', '123'),
('Nguyễn Văn B', 'b@gmail.com', '123'),
('Nguyễn Văn C', 'c@gmail.com', '123'),
('Nguyễn Văn D', 'd@gmail.com', '123'),
('Nguyễn Văn E', 'e@gmail.com', '123'),
('Nguyễn Văn F', 'f@gmail.com', '123');


INSERT INTO `restaurant` (res_name, image, `desc`)
VALUES
('KFC', 'kfc.png', 'Gà rán '),
('Pizza Hut', 'pizza.png', 'Thương hiệu pizza'),
('Lotteria', 'lotteria.png', 'Đồ ăn nhanh'),
('Highlands Coffee', 'highlands.png', 'Chuỗi cà phê'),
('Texas Chicken', 'texas.png', 'Gà rán'),
('Gong Cha', 'gongcha.png', 'Trà sữa');


INSERT INTO `food_type` (type_name)
VALUES
('Đồ ăn nhanh'),
('Thức uống'),
('Tráng miệng'),
('Món nước'),
('Cơm'),
('Món ăn healthy');


INSERT INTO `food` (food_name, image, price, `desc`, type_id)
VALUES
('Gà rán phần 1', 'ga_ran.png', 55000, 'Gà rán', 1),
('Coca-Cola', 'coca.png', 12000, 'Nước ngọt', 2),
('Kem vani', 'kem_vani.png', 20000, 'Kem vị vani', 3),
('Phở bò tái', 'pho_bo.png', 35000, 'Phở bò', 4),
('Cơm tấm sườn', 'com_tam.png', 30000, 'Cơm tấm', 5),
('Salad rau xanh', 'salad.png', 42000, 'Rau trộn', 6);



INSERT INTO `sub_food` (sub_name, sub_price, food_id)
VALUES
('Thêm cay', 5000, 1),
('Size lớn', 7000, 2),
('Thêm chocolate', 3000, 3),
('Thêm thịt bò', 10000, 4),
('Thêm sườn', 12000, 5),
('Không sốt', 0, 6);
            

INSERT INTO `order` (user_id, food_id, amount, code, arr_sub_id)
VALUES
(1, 1, 2, 'DH001', '1'),
(2, 2, 1, 'DH002', '2'),
(3, 3, 3, 'DH003', '3'),
(4, 4, 1, 'DH004', '4'),
(5, 5, 2, 'DH005', '5'),
(6, 6, 1, 'DH006', '6');

INSERT INTO `like_res` (user_id, res_id, date_like)
VALUES
(1, 2, NOW()),
(1, 3, NOW()),
(1, 4, NOW()),
(2, 1, NOW()),
(2, 5, NOW()),
(3, 1, NOW()),
(3, 2, NOW());


INSERT INTO `rate_res` (user_id, res_id, amount, date_rate)
VALUES
(1, 1, 5, NOW()),
(2, 2, 4, NOW()),
(3, 3, 5, NOW()),
(4, 4, 3, NOW()),
(5, 5, 4, NOW()),
(6, 6, 5, NOW());


--Tìm 5 người đã like nhà hàng nhiều nhất

SELECT 
    `user`.user_id,
    `user`.full_name,
    COUNT(like_res.res_id) AS total_like
FROM `user`
LEFT JOIN like_res
    ON `user`.user_id = like_res.user_id
GROUP BY 
    `user`.user_id,
    `user`.full_name
ORDER BY total_like DESC
LIMIT 5;

--Tìm 2 nhà hàng có lượt like nhiều nhất

SELECT 
    restaurant.res_id,
    restaurant.res_name,
    COUNT(like_res.user_id) AS total_like
FROM restaurant
LEFT JOIN like_res
    ON restaurant.res_id = like_res.res_id
GROUP BY 
    restaurant.res_id,
    restaurant.res_name
ORDER BY total_like DESC
LIMIT 2;

--Tìm người đã đặt hàng nhiều nhất
SELECT 
    `user`.user_id,
    `user`.full_name,
    SUM(`order`.amount) AS total_items
FROM `user`
LEFT JOIN `order`
    ON `user`.user_id = `order`.user_id
GROUP BY 
    `user`.user_id,
    `user`.full_name
ORDER BY total_items DESC
LIMIT 1;

--Tìm người dùng không hoạt động trong hệ thống 
SELECT 
    `user`.user_id,
    `user`.full_name
FROM `user`
LEFT JOIN `order`
    ON `user`.user_id = `order`.user_id
LEFT JOIN like_res
    ON `user`.user_id = like_res.user_id
LEFT JOIN rate_res
    ON `user`.user_id = rate_res.user_id
WHERE 
    `order`.user_id IS NULL
    AND like_res.user_id IS NULL
    AND rate_res.user_id IS NULL;



