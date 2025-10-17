-- phpMyAdmin SQL Dump
-- version 5.1.2
-- https://www.phpmyadmin.net/
--
-- Máy chủ: localhost:3306
-- Thời gian đã tạo: Th10 17, 2025 lúc 09:21 AM
-- Phiên bản máy phục vụ: 5.7.24
-- Phiên bản PHP: 8.3.1

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Cơ sở dữ liệu: `shop_vegetable`
--

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `beaches`
--

CREATE TABLE `beaches` (
  `id` int(11) NOT NULL,
  `name` varchar(100) DEFAULT NULL,
  `description` text,
  `image_url` varchar(255) DEFAULT NULL,
  `region_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `categories`
--

CREATE TABLE `categories` (
  `id` int(11) NOT NULL,
  `name` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Đang đổ dữ liệu cho bảng `categories`
--

INSERT INTO `categories` (`id`, `name`) VALUES
(1, 'Vegetable'),
(2, 'Juice'),
(3, 'Flower'),
(4, 'Meat');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `customers`
--

CREATE TABLE `customers` (
  `id` int(11) NOT NULL,
  `name` varchar(100) DEFAULT NULL,
  `telephone` varchar(20) DEFAULT NULL,
  `address` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Đang đổ dữ liệu cho bảng `customers`
--

INSERT INTO `customers` (`id`, `name`, `telephone`, `address`) VALUES
(1, '', '', '');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `galleries`
--

CREATE TABLE `galleries` (
  `id` int(11) NOT NULL,
  `beach_id` int(11) DEFAULT NULL,
  `image_url` varchar(255) DEFAULT NULL,
  `caption` varchar(255) DEFAULT NULL,
  `uploaded_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `hotels`
--

CREATE TABLE `hotels` (
  `id` int(11) NOT NULL,
  `name` varchar(100) DEFAULT NULL,
  `description` text,
  `address` varchar(255) DEFAULT NULL,
  `phone` varchar(50) DEFAULT NULL,
  `region_id` int(11) DEFAULT NULL,
  `price` varchar(50) DEFAULT NULL,
  `star` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `orders`
--

CREATE TABLE `orders` (
  `id` int(11) NOT NULL,
  `grand_total` decimal(12,4) DEFAULT NULL,
  `order_date` date DEFAULT NULL,
  `customer_id` int(11) DEFAULT NULL,
  `status` tinyint(4) NOT NULL DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `order_products`
--

CREATE TABLE `order_products` (
  `order_id` int(11) DEFAULT NULL,
  `product_id` int(11) DEFAULT NULL,
  `qty` int(11) DEFAULT NULL,
  `price` decimal(12,4) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `products`
--

CREATE TABLE `products` (
  `id` int(11) NOT NULL,
  `name` varchar(100) DEFAULT NULL,
  `price` decimal(12,4) DEFAULT NULL,
  `qty` int(11) DEFAULT NULL,
  `description` text,
  `thumbnail` varchar(255) DEFAULT NULL,
  `images` json DEFAULT NULL,
  `category_id` int(11) DEFAULT NULL,
  `is_featured` tinyint(1) NOT NULL DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Đang đổ dữ liệu cho bảng `products`
--

INSERT INTO `products` (`id`, `name`, `price`, `qty`, `description`, `thumbnail`, `images`, `category_id`, `is_featured`) VALUES
(1, 'Cabbage Bok Choy', '16.0000', 6, '<main>\n			<!-- Beach Info -->\n			<section class=\"section__beach\">\n				<div class=\"beach\">\n					<div class=\"beach__head\">\n						<!-- Prev -->\n						<a style=\"visibility:hidden;\" href=\"\" class=\"beach__nav\">\n							<button class=\"beach__nav-btn prev\">\n								<img src=\"../assets/images/beach/arrow.svg\" alt=\"prev arrow\">\n							</button>\n							<div class=\"beach__nav-info prev\">\n								<p class=\"beach__nav-info--num\">#0</p>\n								<p class=\"beach__nav-info--title\" style=\"text-transform: uppercase;\">\n																	</p>\n								<p class=\"beach__nav-info--text\" style=\"text-transform: uppercase;\"></p>\n							</div>\n						</a>\n\n						<!-- Header -->\n						<div class=\"beach__header\">\n							<p class=\"beach__header-title\" style=\"text-transform: uppercase;\" align=\"center\">Cala Goloritze</p>\n							<p class=\"beach__header-subtitle\" style=\"text-transform: uppercase;\">Italy</p>\n							<p class=\"beach__header-icon\">\n<img width=\"35\" src=\"../assets/images/beach/icon.png\" alt=\"icon\">\n							</p>\n							<p class=\"beach__header-text\">#1 IN THE WORLD</p>\n						</div>\n\n						<!-- Next -->\n						<a href=\"https://worlds50beaches.com/entalula-beach/\" class=\"beach__nav\">\n							<div class=\"beach__nav-info next\">\n								<p class=\"beach__nav-info--num\">#2</p>\n								<p class=\"beach__nav-info--title\" style=\"text-transform: uppercase;\">\n									Entalula Beach								</p>\n								<p class=\"beach__nav-info--text\" style=\"text-transform: uppercase;\">Philippines</p>\n							</div>\n							<button class=\"beach__nav-btn next\">\n								<img src=\"../assets/images/beach/arrow.svg\" alt=\"next arrow\">\n							</button>\n						</a>\n					</div>\n					<div class=\"container\">\n						<div class=\"beach__body\">\n							<div class=\"beach__about\">\n								<p class=\"beach__about-title\" style=\"text-transform: uppercase;\">\n									MYSTICAL BEACH AMPHITHEATRE IN ITALY								</p>\n								<p class=\"beach__about-text\">\n									Cala Goloritzé feels like more than just a beach - its raw beauty has a way of touching you emotionally the moment you lay eyes on it. Whether you\'re looking down from the viewpoint above or standing at the shore with your feet in the water, the scene is truly breathtaking. While the entire Baunei Coast is stunning, Cala Goloritzé stands out, thanks in part to its dramatic 143-metre limestone pinnacle, reminiscent of something out of a cathedral. The water here is unbelievably clear and perfect for swimming, but what truly sets this beach apart are the strong conservation efforts that protect it. Declared a natural monument in the 1990s, Cala Goloritzé remains remarkably preserved. Access is limited to those who hike in - with a restricted number of tickets sold daily - or to swimmers arriving from boats moored 200 metres away, behind a protective barrier that keeps the beach free from boat traffic. It\'s the perfect blend of unspoiled natural beauty and a beach experience unlike any other.	\n								</p>\n							</div>\n							<div class=\"beach__image\">\n								<img src=\"https://worlds50beaches.com/assets/images/maps/map-2025-01.jpg\" alt=\"map\">\n							</div>\n						</div>\n					</div>\n				</div>\n\n				<div class=\"container\">\n					<div class=\"pluses\">\n						<div class=\"pluses__item\">\n							<div class=\"pluses__image\">\n								<img src=\"https://worlds50beaches.com/assets/images/beach/f1.webp\" alt=\"plus image\">\n							</div>\n							<div class=\"pluses__info\">\n								<p class=\"pluses__title\">\n									UNIQUE								</p>\n								<p class=\"pluses__text\">\n									The surrounding landscape of Cala Goloritze makes it very unique.								</p>\n							</div>\n						</div>\n						<div class=\"pluses__item\">\n							<div class=\"pluses__image\">\n								<img src=\"https://worlds50beaches.com/assets/images/beach/f4.webp\" alt=\"plus image\">\n							</div>\n							<div class=\"pluses__info\">\n								<p class=\"pluses__title\">SOUNDTRACK OF NATURE</p>\n								<p class=\"pluses__text\">\n									At Cala Goloritze, the only thing you will hear are the sounds of the ocean and nature.								</p>\n							</div>\n						</div>\n						<div class=\"pluses__item\">\n							<div class=\"pluses__image\">\n								<img src=\"https://worlds50beaches.com/assets/images/beach/f8.webp\" alt=\"plus image\">\n							</div>\n							<div class=\"pluses__info\">\n								<p class=\"pluses__title\">FREQUENTLY IDYLLIC</p>\n								<p class=\"pluses__text\">\n									Your odds of perfect beach days are much higher than average at Cala Goloritze.								</p>\n							</div>\n						</div>\n					</div>\n				</div>\n			</section>\n\n			<!-- Images -->\n			<section class=\"section__images\">\n				<div class=\"images\">\n					<div class=\"images__item\">\n						<img src=\"https://worlds50beaches.com/assets/images/beaches-2025/012.webp\" alt=\"image\">\n						<!-- Add span element with text (see example) -->\n						<p class=\"images__item-text\"></p>\n					</div>\n					<div class=\"images__item\">\n						<img src=\"https://worlds50beaches.com/assets/images/beaches-2025/013.webp\" alt=\"image\">\n					</div>\n					<div class=\"images__item\">\n						<img src=\"https://worlds50beaches.com/assets/images/beaches-2025/014.webp\" alt=\"image\">\n						<!-- Add span element with text (see example) -->\n						<p class=\"images__item-text\"></p>\n					</div>\n				</div>\n			</section>\n\n			<!-- Hotel & Image BG -->\n			<section class=\"section__hotel\">\n				<div class=\"container\">\n					<div class=\"hotel__titles\">\n<p class=\"quote-letter\">\n<span>I</span>\n\"It is a wild cove, without bathing establishments and with a crystalline sea. It has been a national monument since 1995.\"\n</p>\n						<p>\n							-<a href=\"https://www.instagram.com/silviascano/\">\n								Silvia Scano							</a>\n						</p>\n					</div>\n				</div>\n\n\n				<div class=\"image__bg\">\n					<div class=\"images__item\">\n						<img src=\"https://worlds50beaches.com/assets/images/beaches-2025/015.webp\" alt=\"image\">\n					</div>\n				</div>\n			</section>\n\n			<!-- Weather & More -->\n			<section class=\"section__more\">\n				<div class=\"container\">\n					<div class=\"more\">\n						<div class=\"more__item\">\n							<p class=\"more__item-title\" style=\"text-transform: uppercase;\">\n								Cala Goloritze WEATHER AVERAGES\n							</p>\n							<table class=\"weather__table\">\n								<thead>\n									<tr>\n										<td class=\"first__cell\"></td>\n										<td>AVG. HIGH</td>\n										<td>AVG. LOW</td>\n										<td>RAINY DAYS</td>\n									</tr>\n								</thead>\n								<tbody>\n									<tr>\n										<td class=\"first__cell\">JANUARY</td>\n										<td>\n											<span>12</span>\n											°\n										</td>\n										<td>\n											<span>7</span>\n											°\n										</td>\n										<td>5.1</td>\n									</tr>\n									<tr>\n										<td class=\"first__cell\">FEBRUARY</td>\n										<td>\n											<span>13</span>\n											°\n										</td>\n										<td>\n											<span>7</span>\n											°\n										</td>\n										<td>4.7</td>\n									</tr>\n									<tr>\n										<td class=\"first__cell\">MARCH</td>\n										<td>\n											<span>14</span>\n											°\n										</td>\n										<td>\n											<span>8</span>\n											°\n										</td>\n										<td>4.4</td>\n									</tr>\n									<tr>\n										<td class=\"first__cell\">APRIL</td>\n										<td>\n											<span>17</span>\n											°\n										</td>\n										<td>\n											<span>10</span>\n											°\n										</td>\n										<td>4.8</td>\n									</tr>\n									<tr>\n										<td class=\"first__cell\">MAY</td>\n										<td>\n											<span>21</span>\n											°\n										</td>\n										<td>\n											<span>14</span>\n											°\n										</td>\n										<td>3.8</td>\n									</tr>\n									<tr>\n										<td class=\"first__cell\">JUNE</td>\n										<td>\n											<span>26</span>\n											°\n										</td>\n										<td>\n											<span>18</span>\n											°\n										</td>\n										<td>1.5</td>\n									</tr>\n									<tr>\n										<td class=\"first__cell\">JULY</td>\n										<td>\n											<span>29</span>\n											°\n										</td>\n										<td>\n											<span>21</span>\n											°\n										</td>\n										<td>0.9</td>\n									</tr>\n									<tr>\n										<td class=\"first__cell\">AUGUST</td>\n										<td>\n											<span>29</span>\n											°\n										</td>\n										<td>\n											<span>21</span>\n											°\n										</td>\n										<td>1.4</td>\n									</tr>\n									<tr>\n										<td class=\"first__cell\">SEPTEMBER</td>\n										<td>\n											<span>26</span>\n											°\n										</td>\n										<td>\n											<span>18</span>\n											°\n										</td>\n										<td>3.9</td>\n									</tr>\n									<tr>\n										<td class=\"first__cell\">OCTOBER</td>\n										<td>\n											<span>21</span>\n											°\n										</td>\n										<td>\n											<span>15</span>\n											°\n										</td>\n										<td>6.2</td>\n									</tr>\n									<tr>\n										<td class=\"first__cell\">NOVEMBER</td>\n										<td>\n											<span>16</span>\n											°\n										</td>\n										<td>\n											<span>11</span>\n											°\n										</td>\n										<td>7.7</td>\n									</tr>\n									<tr>\n										<td class=\"first__cell\">DECEMBER</td>\n										<td>\n											<span>13</span>\n											°\n										</td>\n										<td>\n											<span>8</span>\n											°\n										</td>\n										<td>6.2</td>\n									</tr>\n								</tbody>\n							</table>\n\n<a href=\"https://weatherspark.com/y/62093/Average-Weather-in-Baunei-Italy-Year-Round\" target=\"_blank\" class=\"slide__content-link more__item-link\">\n<span style=\"text-transform: uppercase;\">IN-DEPTH Cala Goloritze WEATHER DATA</span>\n<img src=\"../assets/images/link-icon-black.svg\" alt=\"icon\">\n</a>\n						</div>\n						<div class=\"more__item more__item-right\">\n							<div class=\"more__info\">\n								<p class=\"more__info-title\" style=\"text-transform: uppercase;\">\n									THE PERFECT DAY AT Cala Goloritze								</p>\n								<ul class=\"more__info-list\">\n									<li>\n										<p><b>WIND</b></p>\n										<p>\n											Look for days where the wind will be blowing from behind the beach towards the water, as well as days with little to no wind.										</p>\n									</li>\n									<li>\n										<p><b>HIGH SEASON</b></p>\n										<p>\n											High season peaks in July and August, and Cala Goloritze is much busier during those months than it is at other times of the year. June and September are a great compromise with less crowds and excellent weather.										</p>\n									</li>\n									<li>\n										<p><b>CALM SEAS</b></p>\n										<p>\n											The Mediterranean is much calmer from June through October, which is the best time of year to visit Cala Goloritze.										</p>\n									</li>\n									<li>\n										<p><b>TIME OF DAY</b></p>\n										<p>\n											Due to the popularity of European beaches in summer, we recommend visiting Cala Goloritze fairly early in the morning to enjoy it without it being very crowded.										</p>\n									</li>\n								</ul>\n							</div>\n						</div>\n					</div>\n				</div>\n			</section>\n		</main>\n', 'https://worlds50beaches.com/assets/images/beaches-2025/012.webp', NULL, 1, 0),
(2, 'Organic Strawberry', '18.0000', 2, 'Full of flavour but with palate cleansing acidity, our kiwifruit are rich in fibre and packed with the enzyme actinidin which are brilliant for digestion.', 'https://botanica.risingbamboo.com/wp-content/uploads/2022/10/1-19.jpg', NULL, 2, 0),
(3, 'Cabbage Bok Choy 2', '16.0000', 6, '<!DOCTYPE html>\n<html lang=\"en\">\n	<head>\n		<meta charset=\"UTF-8\" />\n		<meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\" />\n		<link rel=\"stylesheet\" href=\"../assets/css/main.css\" />\n		<link rel=\"preconnect\" href=\"https://fonts.googleapis.com\" />\n		<link rel=\"preconnect\" href=\"https://fonts.gstatic.com\" crossorigin />\n		<link href=\"https://fonts.googleapis.com/css2?family=Montserrat:wght@100..900&display=swap\" rel=\"stylesheet\" />\n\n				\n		\n				\n																																\n		\n		<link rel=\"canonical\" href=\"https://worlds50beaches.com/kuramathi-sand-bank/\" />\n\n\n		<title>Kuramathi Sand Bank, Voted One Of The World\'s Best Beaches</title>\n		<meta name=\"description\" content=\"Voted the #49 beach in the world in 2025 by leading travel experts and influencers, Kuramathi Sand Bank is pure Maldivian heaven.\" />\n\n\n\n				<link rel=\"apple-touch-icon\" sizes=\"180x180\" href=\"/apple-touch-icon.png\">\n		<link rel=\"icon\" type=\"image/png\" sizes=\"32x32\" href=\"/favicon-32x32.png\">\n		<link rel=\"icon\" type=\"image/png\" sizes=\"16x16\" href=\"/favicon-16x16.png\">\n		<link rel=\"manifest\" href=\"/site.webmanifest\">\n		<link rel=\"mask-icon\" href=\"/safari-pinned-tab.svg\" color=\"#5bbad5\">\n		<meta name=\"msapplication-TileColor\" content=\"#da532c\">\n		<meta name=\"theme-color\" content=\"#ffffff\">\n\n\n	<!-- Global site tag (gtag.js) - Google Analytics -->\n    <script async src=\"https://www.googletagmanager.com/gtag/js?id=UA-181908481-1\"></script>\n    <script>\n        window.dataLayer = window.dataLayer || []\n        function gtag() { dataLayer.push(arguments) }\n        gtag(\'js\', new Date())\n\n        gtag(\'config\', \'UA-181908481-1\');\n    </script>\n\n<script data-grow-initializer=\"\">!(function(){window.growMe||((window.growMe=function(e){window.growMe._.push(e);}),(window.growMe._=[]));var e=document.createElement(\"script\");(e.type=\"text/javascript\"),(e.src=\"https://faves.grow.me/main.js\"),(e.defer=!0),e.setAttribute(\"data-grow-faves-site-id\",\"U2l0ZTpkNzc0NmE3Ni01N2U5LTQ5ZTUtOTUxZS0xYzMyNDQxZmYzZGE=\");var t=document.getElementsByTagName(\"script\")[0];t.parentNode.insertBefore(e,t);})();</script>\n\n<script type=\"text/javascript\" async=\"async\" data-noptimize=\"1\" data-cfasync=\"false\" src=\"//scripts.scriptwrapper.com/tags/d7746a76-57e9-49e5-951e-1c32441ff3da.js\"></script>\n\n<!-- Meta Pixel Code -->\n<script>\n!function(f,b,e,v,n,t,s)\n{if(f.fbq)return;n=f.fbq=function(){n.callMethod?\nn.callMethod.apply(n,arguments):n.queue.push(arguments)};\nif(!f._fbq)f._fbq=n;n.push=n;n.loaded=!0;n.version=\'2.0\';\nn.queue=[];t=b.createElement(e);t.async=!0;\nt.src=v;s=b.getElementsByTagName(e)[0];\ns.parentNode.insertBefore(t,s)}(window, document,\'script\',\n\'https://connect.facebook.net/en_US/fbevents.js\');\nfbq(\'init\', \'966550965201094\');\nfbq(\'track\', \'PageView\');\n</script>\n<noscript><img height=\"1\" width=\"1\" style=\"display:none\"\nsrc=\"https://www.facebook.com/tr?id=966550965201094&ev=PageView&noscript=1\"\n/></noscript>\n<!-- End Meta Pixel Code -->\n\n	</head>\n	<body id=\"beach-page\">\n		<!-- Vedeo BG -->\n		<div class=\"video__wrapper\">\n			<img\n				class=\"country__bg\"\n				src=\"../assets/images/beaches-2025/491.webp\"\n				alt=\"bg\" />\n\n							<!-- Header -->\n			<header class=\"white__header gradient__header\">\n				<nav class=\"header\">\n					<button class=\"burger\">\n						<span></span>\n					</button>\n					<div class=\"mobile__logo\">\n						<img\n							width=\"161\"\n							class=\"mobile__logo-main mobile__logo-main--white\"\n							src=\"../assets/images/press/logo.png\"\n							alt=\"logo\" />\n						<img\n							width=\"168\"\n							class=\"mobile__logo-main--black\"\n							src=\"../assets/images/mobile__logo.png\"\n							alt=\"logo\" />\n						</div>\n					<!-- Menu -->\n					<ul class=\"menu\">\n						<li class=\"menu__item with__submenu\">\n							<a class=\"menu__link\" href=\"#\">\n								THE LISTS\n\n								<div class=\"submenu\">\n									<ul class=\"submenu__list\">\n										<li><a href=\"../top-50-worlds-best-beaches/\">THE WORLD</a></li>\n										<li><a href=\"../top-50-european-beaches/\">EUROPE</a></li>\n										<li><a href=\"../top-50-north-american-beaches/\">NORTH AMERICA</a></li>\n									</ul>\n								</div>\n							</a>\n						</li>\n						<li class=\"menu__item\">\n							<a class=\"menu__link\" href=\"../best-of-the-best/\">BEST OF THE BEST</a>\n						</li>\n						<li class=\"menu__item\">\n							<a class=\"menu__link\" href=\"../destinations/\">DESTINATIONS</a>\n						</li>\n						<li class=\"menu__item\">\n							<a class=\"menu__link with__logos\" href=\"../\">\n								<img\n									width=\"249\"\n									class=\"menu__logo-scroll\"\n									src=\"../assets/images/header__logo.png\"\n									alt=\"img\" />\n								<img\n									class=\"menu__logo\"\n									width=\"250\"\n									src=\"../assets/images/press/logo.png\"\n									alt=\"img\" />\n							</a>\n						</li>\n						<li class=\"menu__item\">\n							<a class=\"menu__link\" href=\"../beach-ambassadors/\">BEACH AMBASSADORS</a>\n						</li>\n						<li class=\"menu__item\">\n							<a class=\"menu__link\" href=\"../judges/\">JUDGES</a>\n						</li>\n						<li class=\"menu__item\">\n							<a class=\"menu__link\" href=\"../about/\">ABOUT</a>\n						</li>\n						<li class=\"menu__item\">\n							<a class=\"menu__link\" href=\"https://www.instagram.com/worlds50beaches/\">\n								<svg\n									width=\"20\"\n									height=\"20\"\n									viewBox=\"0 0 20 20\"\n									fill=\"none\"\n									xmlns=\"http://www.w3.org/2000/svg\">\n									<g clip-path=\"url(#clip0_2002_2)\">\n										<path\n											class=\"header__inst\"\n											d=\"M10 0C7.28625 0 6.945 0.0125 5.87875 0.06C4.8125 0.11 4.08625 0.2775 3.45 0.525C2.78231 0.775407 2.17768 1.16925 1.67875 1.67875C1.16925 2.17768 0.775407 2.78231 0.525 3.45C0.2775 4.085 0.10875 4.8125 0.06 5.875C0.0125 6.94375 0 7.28375 0 10.0013C0 12.7163 0.0125 13.0563 0.06 14.1225C0.11 15.1875 0.2775 15.9137 0.525 16.55C0.78125 17.2075 1.1225 17.765 1.67875 18.3212C2.23375 18.8775 2.79125 19.22 3.44875 19.475C4.08625 19.7225 4.81125 19.8912 5.87625 19.94C6.94375 19.9875 7.28375 20 10 20C12.7163 20 13.055 19.9875 14.1225 19.94C15.1863 19.89 15.915 19.7225 16.5513 19.475C17.2185 19.2244 17.8227 18.8306 18.3212 18.3212C18.8775 17.765 19.2187 17.2075 19.475 16.55C19.7212 15.9137 19.89 15.1875 19.94 14.1225C19.9875 13.0563 20 12.7163 20 10C20 7.28375 19.9875 6.94375 19.94 5.87625C19.89 4.8125 19.7212 4.085 19.475 3.45C19.2246 2.78231 18.8308 2.17768 18.3212 1.67875C17.8223 1.16925 17.2177 0.775407 16.55 0.525C15.9125 0.2775 15.185 0.10875 14.1212 0.06C13.0537 0.0125 12.715 0 9.9975 0H10ZM9.10375 1.8025H10.0013C12.6713 1.8025 12.9875 1.81125 14.0412 1.86C15.0162 1.90375 15.5462 2.0675 15.8987 2.20375C16.365 2.385 16.6987 2.6025 17.0487 2.9525C17.3987 3.3025 17.615 3.635 17.7963 4.1025C17.9338 4.45375 18.0963 4.98375 18.14 5.95875C18.1888 7.0125 18.1988 7.32875 18.1988 9.9975C18.1988 12.6663 18.1888 12.9837 18.14 14.0375C18.0963 15.0125 17.9325 15.5413 17.7963 15.8938C17.6348 16.3274 17.3791 16.7197 17.0475 17.0425C16.6975 17.3925 16.365 17.6088 15.8975 17.79C15.5475 17.9275 15.0175 18.09 14.0412 18.135C12.9875 18.1825 12.6713 18.1938 10.0013 18.1938C7.33125 18.1938 7.01375 18.1825 5.96 18.135C4.985 18.09 4.45625 17.9275 4.10375 17.79C3.66979 17.6291 3.277 17.3738 2.95375 17.0425C2.62159 16.7195 2.36541 16.3267 2.20375 15.8925C2.0675 15.5412 1.90375 15.0113 1.86 14.0363C1.8125 12.9825 1.8025 12.6662 1.8025 9.995C1.8025 7.32375 1.8125 7.01 1.86 5.95625C1.905 4.98125 2.0675 4.45125 2.205 4.09875C2.38625 3.6325 2.60375 3.29875 2.95375 2.94875C3.30375 2.59875 3.63625 2.3825 4.10375 2.20125C4.45625 2.06375 4.985 1.90125 5.96 1.85625C6.8825 1.81375 7.24 1.80125 9.10375 1.8V1.8025ZM15.3387 3.4625C15.1812 3.4625 15.0251 3.49354 14.8795 3.55384C14.7339 3.61415 14.6017 3.70254 14.4902 3.81397C14.3788 3.9254 14.2904 4.05769 14.2301 4.20328C14.1698 4.34887 14.1387 4.50491 14.1387 4.6625C14.1387 4.82009 14.1698 4.97613 14.2301 5.12172C14.2904 5.26731 14.3788 5.3996 14.4902 5.51103C14.6017 5.62246 14.7339 5.71085 14.8795 5.77116C15.0251 5.83146 15.1812 5.8625 15.3387 5.8625C15.657 5.8625 15.9622 5.73607 16.1873 5.51103C16.4123 5.28598 16.5387 4.98076 16.5387 4.6625C16.5387 4.34424 16.4123 4.03902 16.1873 3.81397C15.9622 3.58893 15.657 3.4625 15.3387 3.4625ZM10.0013 4.865C9.32009 4.85437 8.64362 4.97936 8.01122 5.23268C7.37883 5.486 6.80314 5.86259 6.31769 6.34053C5.83223 6.81847 5.44671 7.38821 5.18355 8.01657C4.9204 8.64494 4.78488 9.31938 4.78488 10.0006C4.78488 10.6819 4.9204 11.3563 5.18355 11.9847C5.44671 12.613 5.83223 13.1828 6.31769 13.6607C6.80314 14.1387 7.37883 14.5153 8.01122 14.7686C8.64362 15.0219 9.32009 15.1469 10.0013 15.1363C11.3494 15.1152 12.6353 14.5649 13.5812 13.6041C14.5272 12.6432 15.0574 11.349 15.0574 10.0006C15.0574 8.65228 14.5272 7.35802 13.5812 6.39719C12.6353 5.43636 11.3494 4.88603 10.0013 4.865ZM10.0013 6.66625C10.439 6.66625 10.8726 6.75248 11.277 6.92002C11.6815 7.08755 12.049 7.33312 12.3586 7.64268C12.6681 7.95225 12.9137 8.31976 13.0812 8.72423C13.2488 9.1287 13.335 9.56221 13.335 10C13.335 10.4378 13.2488 10.8713 13.0812 11.2758C12.9137 11.6802 12.6681 12.0477 12.3586 12.3573C12.049 12.6669 11.6815 12.9124 11.277 13.08C10.8726 13.2475 10.439 13.3337 10.0013 13.3337C9.11709 13.3337 8.26913 12.9825 7.64393 12.3573C7.01873 11.7321 6.6675 10.8842 6.6675 10C6.6675 9.11583 7.01873 8.26788 7.64393 7.64268C8.26913 7.01748 9.11709 6.66625 10.0013 6.66625Z\"\n											fill=\"white\" />\n									</g>\n								</svg>\n							</a>\n						</li>\n					</ul>\n\n					<!-- Mobile Menu -->\n					<div class=\"mobile__menu-wrapper\">\n						<div class=\"mobile__menu\">\n							<div class=\"mobile__menu-header\">\n								<img\n									width=\"168\"\n									src=\"../assets/images/mobile__logo.png\"\n									alt=\"logo\" />\n								<button class=\"mobile__menu-close\">\n									<svg\n										width=\"20\"\n										height=\"20\"\n										viewBox=\"0 0 20 20\"\n										fill=\"none\"\n										xmlns=\"http://www.w3.org/2000/svg\">\n										<path\n											d=\"M11.3257 9.99992L15.0366 6.28898C15.2128 6.11317 15.3118 5.8746 15.312 5.62575C15.3123 5.37689 15.2136 5.13815 15.0378 4.96203C14.862 4.78591 14.6234 4.68684 14.3746 4.68662C14.1257 4.6864 13.887 4.78505 13.7109 4.96085L9.99992 8.67179L6.28898 4.96085C6.11286 4.78473 5.87399 4.68579 5.62492 4.68579C5.37585 4.68579 5.13698 4.78473 4.96085 4.96085C4.78473 5.13698 4.68579 5.37585 4.68579 5.62492C4.68579 5.87399 4.78473 6.11286 4.96085 6.28898L8.67179 9.99992L4.96085 13.7109C4.78473 13.887 4.68579 14.1258 4.68579 14.3749C4.68579 14.624 4.78473 14.8629 4.96085 15.039C5.13698 15.2151 5.37585 15.314 5.62492 15.314C5.87399 15.314 6.11286 15.2151 6.28898 15.039L9.99992 11.328L13.7109 15.039C13.887 15.2151 14.1258 15.314 14.3749 15.314C14.624 15.314 14.8629 15.2151 15.039 15.039C15.2151 14.8629 15.314 14.624 15.314 14.3749C15.314 14.1258 15.2151 13.887 15.039 13.7109L11.3257 9.99992Z\"\n											fill=\"black\" />\n									</svg>\n								</button>\n							</div>\n							<div class=\"mobile__menu-content\">\n								<ul class=\"mobile__menu-list\">\n									<li>\n										<div class=\"mobile__dropdown-button\">\n											<span>THE LISTS</span>\n											<img\n												width=\"18\"\n												class=\"mobile__menu-arrow\"\n												src=\"../assets/images/dropdown-arrow.svg\"\n												alt=\"arrow\" />\n										</div>\n\n										<ul class=\"mobile__dropdown-content\">\n											<li><a href=\"../top-50-worlds-best-beaches/\">THE WORLD</a></li>\n											<li><a href=\"../top-50-european-beaches/\">EUROPE</a></li>\n											<li>\n												<a href=\"../top-50-north-american-beaches/\">NORTH AMERICA</a>\n											</li>\n										</ul>\n									</li>\n									<li><a href=\"../best-of-the-best/\">BEST OF THE BEST</a></li>\n									<li><a href=\"../destinations/\">DESTINATIONS</a></li>\n									<li><a href=\"../beach-ambassadors/\">BEACH AMBASSADORS</a></li>\n									<li><a href=\"../judges/\">JUDGES</a></li>\n									<li><a href=\"../about/\">ABOUT</a></li>\n								</ul>\n\n								<ul class=\"mobile__menu-list\">\n									<li><a href=\"../contact/\">CONTACT US</a></li>\n									<li><a href=\"../press/\">PRESS ROOM</a></li>\n								</ul>\n\n								<ul class=\"mobile__menu-social\">\n									<li>\n										<a href=\"https://www.instagram.com/worlds50beaches/\" target=\"_blank\">\n											<img\n												src=\"../assets/images/inst.svg\"\n												alt=\"icon\" />\n										</a>\n									</li>\n									<li>\n										<a href=\"https://www.youtube.com/@worlds50beaches\" target=\"_blank\">\n											<img\n												src=\"../assets/images/yt.svg\"\n												alt=\"icon\" />\n										</a>\n									</li>\n									<li>\n										<a href=\"https://twitter.com/worlds50beaches\" target=\"_blank\">\n											<img\n												src=\"../assets/images/tw.svg\"\n												alt=\"icon\" />\n										</a>\n									</li>\n									<li>\n										<a href=\"https://www.facebook.com/worlds50beaches\" target=\"_blank\">\n											<img\n												src=\"../assets/images/fb.svg\"\n												alt=\"icon\" />\n										</a>\n									</li>\n								</ul>\n							</div>\n						</div>\n					</div>\n				</nav>\n			</header>\n\n\n\n		</div>\n		<main>\n			<!-- Beach Info -->\n			<section class=\"section__beach\">\n				<div class=\"beach\">\n					<div class=\"beach__head\">\n						<!-- Prev -->\n						<a href=\"https://worlds50beaches.com/keem-beach/\" class=\"beach__nav\">\n							<button class=\"beach__nav-btn prev\">\n								<img\n									src=\"../assets/images/beach/arrow.svg\"\n									alt=\"prev arrow\" />\n							</button>\n							<div class=\"beach__nav-info prev\">\n								<p class=\"beach__nav-info--num\">#48</p>\n								<p class=\"beach__nav-info--title\" style=\"text-transform: uppercase;\">\n									Keem Beach								</p>\n								<p class=\"beach__nav-info--text\" style=\"text-transform: uppercase;\">Ireland</p>\n							</div>\n						</a>\n\n						<!-- Header -->\n						<div class=\"beach__header\">\n							<p class=\"beach__header-title\" style=\"text-transform: uppercase;\" align=\"center\">Kuramathi Sand Bank</p>\n							<p class=\"beach__header-subtitle\" style=\"text-transform: uppercase;\">Maldives</p>\n							<p class=\"beach__header-icon\">\n<img\nwidth=\"35\"\nsrc=\"../assets/images/beach/icon.png\"\nalt=\"icon\" />\n							</p>\n							<p class=\"beach__header-text\">#49 IN THE WORLD</p>\n						</div>\n\n						<!-- Next -->\n						<a href=\"https://worlds50beaches.com/la-pelosa/\" class=\"beach__nav\">\n							<div class=\"beach__nav-info next\">\n								<p class=\"beach__nav-info--num\">#50</p>\n								<p class=\"beach__nav-info--title\" style=\"text-transform: uppercase;\">\n									La Pelosa								</p>\n								<p class=\"beach__nav-info--text\" style=\"text-transform: uppercase;\">Italy</p>\n							</div>\n							<button class=\"beach__nav-btn next\">\n								<img\n									src=\"../assets/images/beach/arrow.svg\"\n									alt=\"next arrow\" />\n							</button>\n						</a>\n					</div>\n					<div class=\"container\">\n						<div class=\"beach__body\">\n							<div class=\"beach__about\">\n								<p class=\"beach__about-title\" style=\"text-transform: uppercase;\">\n									THE BEST THE MALDIVES HAS TO OFFER								</p>\n								<p class=\"beach__about-text\">\n									While the Maldives is known for its incredible beaches, Kuramathi Sand Bank stands out. Many beaches in the Maldives are artificial, but Kuramathi is an entirely natural island. Located in the beautiful Rasdhoo Atoll, it is more accessible from Malé by boat or seaplane. The surroundings feature all the quintessential elements of a perfect Maldivian beach—powder-soft sand and shallow waters—but the unique experience of entering the sand bank sets it apart from others. Depending on the tides, visitors can wander far out into the crystal-clear sea, often spotting amazing marine life, such as stingrays and nurse sharks. Kuramathi Sand Bank is also an ideal spot to catch a stunning sunset. Additionally, unlike the more expensive private islands in the region, Kuramathi is a more accessible option for travelers.	\n								</p>\n							</div>\n							<div class=\"beach__image\">\n								<img\n									src=\"../assets/images/maps/map-2025-49.jpg\"\n									alt=\"map\" />\n							</div>\n						</div>\n					</div>\n				</div>\n\n				<div class=\"container\">\n					<div class=\"pluses\">\n						<div class=\"pluses__item\">\n							<div class=\"pluses__image\">\n								<img\n									src=\"../assets/images/beach/f1.webp\"\n									alt=\"plus image\" />\n							</div>\n							<div class=\"pluses__info\">\n								<p class=\"pluses__title\">\n									UNIQUE								</p>\n								<p class=\"pluses__text\">\n									The surrounding landscape of Kuramathi Sand Bank makes it very unique.								</p>\n							</div>\n						</div>\n						<div class=\"pluses__item\">\n							<div class=\"pluses__image\">\n								<img\n									src=\"../assets/images/beach/f7.webp\"\n									alt=\"plus image\" />\n							</div>\n							<div class=\"pluses__info\">\n								<p class=\"pluses__title\">NOT TOO CROWDED</p>\n								<p class=\"pluses__text\">\n									This beach is never too crowded, making it very peaceful.								</p>\n							</div>\n						</div>\n						<div class=\"pluses__item\">\n							<div class=\"pluses__image\">\n								<img\n									src=\"../assets/images/beach/f8.webp\"\n									alt=\"plus image\" />\n							</div>\n							<div class=\"pluses__info\">\n								<p class=\"pluses__title\">FREQUENTLY IDYLLIC</p>\n								<p class=\"pluses__text\">\n									Your odds of perfect beach days are much higher than average at Kuramathi Sand Bank.								</p>\n							</div>\n						</div>\n					</div>\n				</div>\n			</section>\n\n			<!-- Images -->\n			<section class=\"section__images\">\n				<div class=\"images\">\n					<div class=\"images__item\">\n						<img\n							src=\"../assets/images/beaches-2025/492.webp\"\n							alt=\"image\" />\n						<!-- Add span element with text (see example) -->\n							</div>\n					<div class=\"images__item\">\n						<img\n							src=\"../assets/images/beaches-2025/493.webp\"\n							alt=\"image\" />\n								</div>\n					<div class=\"images__item\">\n						<img\n							src=\"../assets/images/beaches-2025/494.webp\"\n							alt=\"image\" />\n						<!-- Add span element with text (see example) -->\n							</div>\n				</div>\n			</section>\n\n			<!-- Hotel & Image BG -->\n			<section class=\"section__hotel\">\n				<div class=\"container\">\n					<div class=\"hotel__titles\">\n<p class=\"quote-letter\">\n<span>T</span>\n\"Teaming with marine life and the water is exceptionally clear.\"\n</p>\n						<p>\n							-<a href=\"\">\n								Bobby Heard							</a>\n						</p>\n					</div>\n				</div>\n\n					<div class=\"hotel\">\n						<div class=\"hotel__image\">\n							<p class=\"hotel__subtitle-mob\">FEATURED HOTEL</p>\n							<img\n								width=\"730\"\n								src=\"../assets/images/hotels/kuramathi.webp\"\n								alt=\"hotel image\" />\n						</div>\n						<div class=\"hotel__info\">\n							<p class=\"hotel__subtitle\">FEATURED HOTEL</p>\n							<p class=\"hotel__name\">KURAMATHI ISLAND RESORT</p>\n							<p class=\"hotel__text\">\nKuramathi Island Resort is one of the Maldives’ rare natural islands, offering a more grounded and authentic experience. It’s surrounded by lush greenery, vibrant flowers, and is home to many stunning beaches - most notably, the iconic Kuramathi sandbank.\n\n							<ul class=\"hotel__list\">\n								<li>\n									<p>The island’s famous sandbank is perfect for long walks, photos, or just soaking in the view</p>\n								</li>\n								<li>\n									<p>Incredible snorkeling and marine life right off the beach</p>\n								</li>\n								<li>\n									<p>Dense tropical greenery and colorful flowers create a unique and natural atmosphere</p>\n								</li>\n								<li>\n									<p>Subtle eco-conscious initiatives help preserve the island’s beauty and marine environment</p>\n								</li>\n								<li>\n									<p>A broad range of accommodation options for different styles and budgets, from beach rooms to overwater suites</p>\n								</li>\n								<li>\n									<p>Impressive buffet dining with something for every taste, served across multiple restaurant settings</p>\n								</li>\n								\n							</ul>\n\n							<a href=\"https://www.belmond.com/hotels/north-america/caribbean/anguilla/belmond-cap-juluca/\"  target=\"_blank\" class=\"hotel__btn\">\n								LEARN MORE AND BOOK\n							</a>\n						</div>\n					</div>\n					\n				<div class=\"image__bg\">\n					<div class=\"images__item\">\n						<img\n							src=\"../assets/images/beaches-2025/495.webp\"\n							alt=\"image\" />\n								</div>\n				</div>\n			</section>\n\n			<!-- Weather & More -->\n			<section class=\"section__more\">\n				<div class=\"container\">\n					<div class=\"more\">\n						<div class=\"more__item\">\n							<p class=\"more__item-title\" style=\"text-transform: uppercase;\">\n								Kuramathi Sand Bank WEATHER AVERAGES\n							</p>\n							<table class=\"weather__table\">\n								<thead>\n									<tr>\n										<td class=\"first__cell\"></td>\n										<td>AVG. HIGH</td>\n										<td>AVG. LOW</td>\n										<td>RAINY DAYS</td>\n									</tr>\n								</thead>\n								<tbody>\n									<tr>\n										<td class=\"first__cell\">JANUARY</td>\n										<td>\n											<span>30</span>\n											&#176;\n										</td>\n										<td>\n											<span>27</span>\n											&#176;\n										</td>\n										<td>6.1</td>\n									</tr>\n									<tr>\n										<td class=\"first__cell\">FEBRUARY</td>\n										<td>\n											<span>30</span>\n											&#176;\n										</td>\n										<td>\n											<span>27</span>\n											&#176;\n										</td>\n										<td>2.9</td>\n									</tr>\n									<tr>\n										<td class=\"first__cell\">MARCH</td>\n										<td>\n											<span>31</span>\n											&#176;\n										</td>\n										<td>\n											<span>27</span>\n											&#176;\n										</td>\n										<td>4.7</td>\n									</tr>\n									<tr>\n										<td class=\"first__cell\">APRIL</td>\n										<td>\n											<span>31</span>\n											&#176;\n										</td>\n										<td>\n											<span>28</span>\n											&#176;\n										</td>\n										<td>8.5</td>\n									</tr>\n									<tr>\n										<td class=\"first__cell\">MAY</td>\n										<td>\n											<span>31</span>\n											&#176;\n										</td>\n										<td>\n											<span>28</span>\n											&#176;\n										</td>\n										<td>14.7</td>\n									</tr>\n									<tr>\n										<td class=\"first__cell\">JUNE</td>\n										<td>\n											<span>31</span>\n											&#176;\n										</td>\n										<td>\n											<span>28</span>\n											&#176;\n										</td>\n										<td>13.6</td>\n									</tr>\n									<tr>\n										<td class=\"first__cell\">JULY</td>\n										<td>\n											<span>30</span>\n											&#176;\n										</td>\n										<td>\n											<span>27</span>\n											&#176;\n										</td>\n										<td>13.9</td>\n									</tr>\n									<tr>\n										<td class=\"first__cell\">AUGUST</td>\n										<td>\n											<span>30</span>\n											&#176;\n										</td>\n										<td>\n											<span>27</span>\n											&#176;\n										</td>\n										<td>15.2</td>\n									</tr>\n									<tr>\n										<td class=\"first__cell\">SEPTEMBER</td>\n										<td>\n											<span>30</span>\n											&#176;\n										</td>\n										<td>\n											<span>27</span>\n											&#176;\n										</td>\n										<td>14.9</td>\n									</tr>\n									<tr>\n										<td class=\"first__cell\">OCTOBER</td>\n										<td>\n											<span>30</span>\n											&#176;\n										</td>\n										<td>\n											<span>27</span>\n											&#176;\n										</td>\n										<td>14.2</td>\n									</tr>\n									<tr>\n										<td class=\"first__cell\">NOVEMBER</td>\n										<td>\n											<span>30</span>\n											&#176;\n										</td>\n										<td>\n											<span>27</span>\n											&#176;\n										</td>\n										<td>13.8</td>\n									</tr>\n									<tr>\n										<td class=\"first__cell\">DECEMBER</td>\n										<td>\n											<span>30</span>\n											&#176;\n										</td>\n										<td>\n											<span>27</span>\n											&#176;\n										</td>\n										<td>12.8</td>\n									</tr>\n								</tbody>\n							</table>\n\n<a\nhref=\"https://weatherspark.com/y/107507/Average-Weather-in-Male-Maldives-Year-Round\"\ntarget=\"_blank\"\nclass=\"slide__content-link more__item-link\">\n<span style=\"text-transform: uppercase;\">IN-DEPTH Kuramathi Sand Bank WEATHER DATA</span>\n<img\nsrc=\"../assets/images/link-icon-black.svg\"\nalt=\"icon\" />\n</a>\n						</div>\n						<div class=\"more__item more__item-right\">\n							<div class=\"more__info\">\n								<p class=\"more__info-title\" style=\"text-transform: uppercase;\">\n									THE PERFECT DAY AT Kuramathi Sand Bank								</p>\n								<ul class=\"more__info-list\">\n									<li>\n										<p><b>WIND</b></p>\n										<p>\n											Look for days where the wind will be blowing from behind the beach towards the water, as well as days with little to no wind.										</p>\n									</li>\n									<li>\n										<p><b>CLEAR SKIES</b></p>\n										<p>\n											Try to visit during the drier months of the year to maximize your chances at seeing Kuramathi Sand Bank at its best.										</p>\n									</li>\n									<li>\n										<p><b>CALM SEAS</b></p>\n										<p>\n											During the windier months of the year the ocean is more likely to be rough and wavey, creating less than idyllic conditions.										</p>\n									</li>\n									<li>\n										<p><b>TIME OF DAY</b></p>\n										<p>\n											Increase the chances of having a stretch of Kuramathi Sand Bank all to yourself by visiting early in the day.										</p>\n									</li>\n								</ul>\n							</div>\n						</div>\n					</div>\n				</div>\n			</section>\n		</main>\n		\n						<!-- Footer -->\n		<footer>\n			<div class=\"footer__container\">\n				<div class=\"footer\">\n					<div class=\"footer__left\">\n						<div class=\"footer__info\">\n							<a href=\"../\">\n								<img\n									width=\"197\"\n									src=\"../assets/images/footer-logo.png\"\n									alt=\"footer-logo\" />\n							</a>\n\n							<div class=\"footer__social\">\n								<p class=\"footer__title\">FOLLOW US</p>\n\n								<ul class=\"footer__social-list\">\n									<li>\n										<a target=\"_blank\" href=\"https://www.instagram.com/worlds50beaches/\">\n											<img\n												src=\"../assets/images/inst.svg\"\n												alt=\"icon\" />\n										</a>\n									</li>\n									<li>\n										<a target=\"_blank\" href=\"https://www.youtube.com/@worlds50beaches\">\n											<img\n												src=\"../assets/images/yt.svg\"\n												alt=\"icon\" />\n										</a>\n									</li>\n									<li>\n										<a target=\"_blank\" href=\"https://twitter.com/worlds50beaches\">\n											<img\n												src=\"../assets/images/tw.svg\"\n												alt=\"icon\" />\n										</a>\n									</li>\n									<li>\n										<a target=\"_blank\" href=\"https://www.facebook.com/worlds50beaches\">\n											<img\n												src=\"../assets/images/fb.svg\"\n												alt=\"icon\" />\n										</a>\n									</li>\n								</ul>\n							</div>\n						</div>\n						<div class=\"footer__links accordion\">\n							<div class=\"footer__links-column accordion__item\">\n								<p\n									class=\"footer__title accordion__item-trigger\">\n									THE WORLD’S BEST BEACHES\n									<img\n										width=\"18\"\n										class=\"accordion__item-arrow\"\n										src=\"../assets/images/dropdown-arrow.svg\"\n										alt=\"image\" />\n								</p>\n\n								<ul\n									class=\"footer__list accordion__item-content\">\n									<li>\n										<a target=\"_blank\" href=\"../top-50-worlds-best-beaches/\">\n											The World’s Best, 2025\n										</a>\n									</li>\n									<li>\n										<a target=\"_blank\" href=\"../top-50-north-american-beaches/\">\n											North America’s, Best 2025\n										</a>\n									</li>\n									<li>\n										<a target=\"_blank\" href=\"../top-50-european-beaches/\">\n											Europe’s Best, 2025\n										</a>\n									</li>\n									<li>\n										<a target=\"_blank\" href=\"../best-of-the-best/\">\n											Best of the Best\n										</a>\n									</li>\n									<li>\n										<a target=\"_blank\" href=\"../destinations/\">\n											Destinations\n										</a>\n									</li>\n									<li>\n										<a target=\"_blank\" href=\"../previous-lists/\">\n											Previous Lists\n										</a>\n									</li>\n					\n								</ul>\n							</div>\n\n							<div class=\"footer__links-column accordion__item\">\n								<p\n									class=\"footer__title accordion__item-trigger\">\n									ABOUT US\n									<img\n										width=\"18\"\n										class=\"accordion__item-arrow\"\n										src=\"../assets/images/dropdown-arrow.svg\"\n										alt=\"image\" />\n								</p>\n\n								<ul\n									class=\"footer__list accordion__item-content\">\n									<li>\n										<a target=\"_blank\" href=\"../beach-ambassadors/\">\n											Ambassadors\n										</a>\n									</li>\n									<li>\n										<a target=\"_blank\" href=\"../judges/\">Judges</a>\n									</li>\n									<li>\n										<a target=\"_blank\" href=\"../press/\">Press Room</a>\n									</li>\n									<li>\n										<a target=\"_blank\" href=\"../about/\">About Us</a>\n									</li>\n									<li>\n										<a target=\"_blank\" href=\"../contact/\">\n											Contact Us\n										</a>\n									</li>\n								</ul>\n							</div>\n\n							<div class=\"footer__links-column accordion__item\">\n								<p\n									class=\"footer__title accordion__item-trigger\">\n									LEGAL\n									<img\n										width=\"18\"\n										class=\"accordion__item-arrow\"\n										src=\"../assets/images/dropdown-arrow.svg\"\n										alt=\"image\" />\n								</p>\n\n								<ul\n									class=\"footer__list accordion__item-content\">\n									<li>\n										<a target=\"_blank\" href=\"../privacy/\">\n											Privacy & Cookies\n										</a>\n									</li>\n									<li>\n										<a target=\"_blank\" href=\"../terms/\">\n											Terms & Conditions\n										</a>\n									</li>\n									<li>\n										<a target=\"_blank\" href=\"../site-map/\">Site Map</a>\n									</li>\n								</ul>\n							</div>\n						</div>\n					</div>\n					<div class=\"footer__right\">\n						<p class=\"footer__title\">\n							BE THE FIRST TO HEAR ABOUT OUR NEW LISTS\n						</p>\n\n<form action=\"/includes/mailchimp-proxy.php\" method=\"POST\" class=\"footer__form\">\n    <input type=\"hidden\" name=\"MERGE7\" id=\"MERGE7\" value=\"Kuramathi Sand Bank\">\n\n    <!-- Honeypot field -->\n    <div style=\"position: absolute; left: -5000px;\" aria-hidden=\"true\">\n        <input class=\"footer__form-input\" type=\"text\" name=\"MERGE8\" id=\"MERGE8\" placeholder=\"Name\" autocomplete=\"off\" tabindex=\"-1\">\n    </div>\n\n    <input\n        class=\"footer__form-input\"\n        type=\"text\"\n        name=\"MERGE1\"\n        id=\"MERGE1\"\n        placeholder=\"First Name*\"\n        required\n    />\n    <input\n        class=\"footer__form-input\"\n        type=\"email\"\n        name=\"MERGE0\"\n        id=\"MERGE0\"\n        placeholder=\"Email Address*\"\n        required\n    />\n\n    <p class=\"footer__form-text\">\n        I would like to be kept updated on exclusive\n        news, travel inspiration and offers from The\n        World’s 50 Best Beaches. To learn more about how\n        we store and process your data, visit our\n        <a href=\"../privacy/\" target=\"_blank\">Privacy Policy</a>.\n    </p>\n\n    <button type=\"submit\" name=\"send\" value=\"Submit\" class=\"footer__form-btn\">\n        SIGN UP\n    </button>\n</form>\n\n					</div>\n				</div>\n\n				<div class=\"footer__copy\">\n					Copyright The World’s Best Inc, 2025.\n				</div>\n			</div>\n			<!-- Quantcast Tag -->\n<script type=\"text/javascript\">\nwindow._qevents = window._qevents || [];\n(function() {\nvar elem = document.createElement(\'script\');\nelem.src = (document.location.protocol == \"https:\" ? \"https://secure\" : \"http://edge\") + \".quantserve.com/quant.js\";\nelem.async = true;\nelem.type = \"text/javascript\";\nvar scpt = document.getElementsByTagName(\'script\')[0];\nscpt.parentNode.insertBefore(elem, scpt);\n})();\nwindow._qevents.push({\nqacct:\"p-wWcEh7jJWxV5T\",\nuid:\"__INSERT_EMAIL_HERE__\"\n});\n</script>\n<noscript>\n<div style=\"display:none;\">\n<img src=\"//pixel.quantserve.com/pixel/p-wWcEh7jJWxV5T.gif\" border=\"0\" height=\"1\" width=\"1\" alt=\"Quantcast\"/>\n</div>\n</noscript>\n<!-- End Quantcast tag -->\n		</footer>\n\n		<!-- Scripts -->\n		<script src=\"../assets/js/main.js\"></script>\n	</body>\n</html>\n', 'https://botanica.risingbamboo.com/wp-content/uploads/2022/10/2-38.jpg', NULL, 1, 0),
(4, 'Organic Strawberry 2', '18.0000', 2, 'Full of flavour but with palate cleansing acidity, our kiwifruit are rich in fibre and packed with the enzyme actinidin which are brilliant for digestion.', 'https://botanica.risingbamboo.com/wp-content/uploads/2022/10/1-19.jpg', NULL, 3, 1),
(5, 'Cabbage Bok Choy 3', '16.0000', 6, 'Full of flavour but with palate cleansing acidity, our kiwifruit are rich in fibre and packed with the enzyme actinidin which are brilliant for digestion.', 'https://botanica.risingbamboo.com/wp-content/uploads/2022/10/2-38.jpg', NULL, 4, 0),
(6, 'Organic Strawberry 3', '18.0000', 2, 'Full of flavour but with palate cleansing acidity, our kiwifruit are rich in fibre and packed with the enzyme actinidin which are brilliant for digestion.', 'https://botanica.risingbamboo.com/wp-content/uploads/2022/10/1-19.jpg', NULL, 3, 0),
(7, 'Cabbage Bok Choy 4', '16.0000', 6, 'Full of flavour but with palate cleansing acidity, our kiwifruit are rich in fibre and packed with the enzyme actinidin which are brilliant for digestion.', 'https://botanica.risingbamboo.com/wp-content/uploads/2022/10/2-38.jpg', NULL, 2, 1),
(8, 'Organic Strawberry 4', '18.0000', 2, 'Full of flavour but with palate cleansing acidity, our kiwifruit are rich in fibre and packed with the enzyme actinidin which are brilliant for digestion.', 'https://botanica.risingbamboo.com/wp-content/uploads/2022/10/1-19.jpg', NULL, 4, 1),
(9, 'Cabbage Bok Choy 9', '16.0000', 6, 'Full of flavour but with palate cleansing acidity, our kiwifruit are rich in fibre and packed with the enzyme actinidin which are brilliant for digestion.', 'https://botanica.risingbamboo.com/wp-content/uploads/2022/10/2-38.jpg', NULL, 1, 1),
(10, 'Organic Strawberry 10', '18.0000', 2, 'Full of flavour but with palate cleansing acidity, our kiwifruit are rich in fibre and packed with the enzyme actinidin which are brilliant for digestion.', 'https://botanica.risingbamboo.com/wp-content/uploads/2022/10/1-19.jpg', NULL, 2, 0),
(11, 'Cabbage Bok Choy 11', '16.0000', 6, 'Full of flavour but with palate cleansing acidity, our kiwifruit are rich in fibre and packed with the enzyme actinidin which are brilliant for digestion.', 'https://botanica.risingbamboo.com/wp-content/uploads/2022/10/2-38.jpg', NULL, 1, 0),
(12, 'Organic Strawberry 12', '18.0000', 2, 'Full of flavour but with palate cleansing acidity, our kiwifruit are rich in fibre and packed with the enzyme actinidin which are brilliant for digestion.', 'https://botanica.risingbamboo.com/wp-content/uploads/2022/10/1-19.jpg', NULL, 3, 1),
(13, 'Cabbage Bok Choy 13', '16.0000', 6, 'Full of flavour but with palate cleansing acidity, our kiwifruit are rich in fibre and packed with the enzyme actinidin which are brilliant for digestion.', 'https://botanica.risingbamboo.com/wp-content/uploads/2022/10/2-38.jpg', NULL, 4, 0),
(14, 'Organic Strawberry 14', '18.0000', 2, 'Full of flavour but with palate cleansing acidity, our kiwifruit are rich in fibre and packed with the enzyme actinidin which are brilliant for digestion.', 'https://botanica.risingbamboo.com/wp-content/uploads/2022/10/1-19.jpg', NULL, 3, 0),
(15, 'Cabbage Bok Choy 15', '16.0000', 6, 'Full of flavour but with palate cleansing acidity, our kiwifruit are rich in fibre and packed with the enzyme actinidin which are brilliant for digestion.', 'https://botanica.risingbamboo.com/wp-content/uploads/2022/10/2-38.jpg', NULL, 2, 1),
(16, 'Organic Strawberry 16', '18.0000', 2, 'Full of flavour but with palate cleansing acidity, our kiwifruit are rich in fibre and packed with the enzyme actinidin which are brilliant for digestion.', 'https://botanica.risingbamboo.com/wp-content/uploads/2022/10/1-19.jpg', NULL, 4, 0);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `regions`
--

CREATE TABLE `regions` (
  `id` int(11) NOT NULL,
  `name` varchar(100) DEFAULT NULL,
  `description` text,
  `city` varchar(100) DEFAULT NULL,
  `national` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `testermonitor`
--

CREATE TABLE `testermonitor` (
  `id` int(11) NOT NULL,
  `name` varchar(100) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `review` text
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `tipstricks`
--

CREATE TABLE `tipstricks` (
  `id` int(11) NOT NULL,
  `beach_id` int(11) DEFAULT NULL,
  `title` varchar(150) DEFAULT NULL,
  `content` text,
  `image_url` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `travels`
--

CREATE TABLE `travels` (
  `id` int(11) NOT NULL,
  `beach_id` int(11) DEFAULT NULL,
  `type_travels` enum('bus','plane','train','boat') DEFAULT NULL,
  `provider_name` varchar(100) DEFAULT NULL,
  `description` varchar(255) DEFAULT NULL,
  `contact_info` varchar(100) DEFAULT NULL,
  `image_url` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Chỉ mục cho các bảng đã đổ
--

--
-- Chỉ mục cho bảng `beaches`
--
ALTER TABLE `beaches`
  ADD PRIMARY KEY (`id`),
  ADD KEY `region_id` (`region_id`);

--
-- Chỉ mục cho bảng `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`);

--
-- Chỉ mục cho bảng `customers`
--
ALTER TABLE `customers`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `telephone` (`telephone`);

--
-- Chỉ mục cho bảng `galleries`
--
ALTER TABLE `galleries`
  ADD PRIMARY KEY (`id`),
  ADD KEY `beach_id` (`beach_id`);

--
-- Chỉ mục cho bảng `hotels`
--
ALTER TABLE `hotels`
  ADD PRIMARY KEY (`id`),
  ADD KEY `region_id` (`region_id`);

--
-- Chỉ mục cho bảng `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`id`),
  ADD KEY `customer_id` (`customer_id`);

--
-- Chỉ mục cho bảng `order_products`
--
ALTER TABLE `order_products`
  ADD KEY `order_id` (`order_id`),
  ADD KEY `product_id` (`product_id`);

--
-- Chỉ mục cho bảng `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`),
  ADD KEY `category_id` (`category_id`);

--
-- Chỉ mục cho bảng `regions`
--
ALTER TABLE `regions`
  ADD PRIMARY KEY (`id`);

--
-- Chỉ mục cho bảng `testermonitor`
--
ALTER TABLE `testermonitor`
  ADD PRIMARY KEY (`id`);

--
-- Chỉ mục cho bảng `tipstricks`
--
ALTER TABLE `tipstricks`
  ADD PRIMARY KEY (`id`),
  ADD KEY `beach_id` (`beach_id`);

--
-- Chỉ mục cho bảng `travels`
--
ALTER TABLE `travels`
  ADD PRIMARY KEY (`id`),
  ADD KEY `beach_id` (`beach_id`);

--
-- AUTO_INCREMENT cho các bảng đã đổ
--

--
-- AUTO_INCREMENT cho bảng `categories`
--
ALTER TABLE `categories`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT cho bảng `customers`
--
ALTER TABLE `customers`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT cho bảng `orders`
--
ALTER TABLE `orders`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `products`
--
ALTER TABLE `products`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- Các ràng buộc cho các bảng đã đổ
--

--
-- Các ràng buộc cho bảng `beaches`
--
ALTER TABLE `beaches`
  ADD CONSTRAINT `beaches_ibfk_1` FOREIGN KEY (`region_id`) REFERENCES `regions` (`id`);

--
-- Các ràng buộc cho bảng `galleries`
--
ALTER TABLE `galleries`
  ADD CONSTRAINT `galleries_ibfk_1` FOREIGN KEY (`beach_id`) REFERENCES `beaches` (`id`);

--
-- Các ràng buộc cho bảng `hotels`
--
ALTER TABLE `hotels`
  ADD CONSTRAINT `hotels_ibfk_1` FOREIGN KEY (`region_id`) REFERENCES `regions` (`id`);

--
-- Các ràng buộc cho bảng `orders`
--
ALTER TABLE `orders`
  ADD CONSTRAINT `orders_ibfk_1` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`id`);

--
-- Các ràng buộc cho bảng `order_products`
--
ALTER TABLE `order_products`
  ADD CONSTRAINT `order_products_ibfk_1` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`),
  ADD CONSTRAINT `order_products_ibfk_2` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`);

--
-- Các ràng buộc cho bảng `products`
--
ALTER TABLE `products`
  ADD CONSTRAINT `products_ibfk_1` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`);

--
-- Các ràng buộc cho bảng `tipstricks`
--
ALTER TABLE `tipstricks`
  ADD CONSTRAINT `tipstricks_ibfk_1` FOREIGN KEY (`beach_id`) REFERENCES `beaches` (`id`);

--
-- Các ràng buộc cho bảng `travels`
--
ALTER TABLE `travels`
  ADD CONSTRAINT `travels_ibfk_1` FOREIGN KEY (`beach_id`) REFERENCES `beaches` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
