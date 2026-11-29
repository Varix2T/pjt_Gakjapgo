-- MySQL dump 10.13  Distrib 8.0.46, for Linux (x86_64)
--
-- Host: localhost    Database: protractor_prod
-- ------------------------------------------------------
-- Server version	8.0.46

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `calibrations`
--

DROP TABLE IF EXISTS `calibrations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `calibrations` (
  `calibration_id` bigint NOT NULL AUTO_INCREMENT,
  `member_id` bigint NOT NULL,
  `baseline_data` json NOT NULL,
  `capture_url` varchar(1000) DEFAULT NULL,
  `confidence` decimal(5,2) DEFAULT NULL,
  `calibrated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`calibration_id`),
  UNIQUE KEY `uk_calibrations_member_id` (`member_id`),
  KEY `idx_calibrations_calibrated_at` (`calibrated_at`),
  CONSTRAINT `fk_calibrations_member` FOREIGN KEY (`member_id`) REFERENCES `members` (`member_id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `chk_calibrations_confidence` CHECK (((`confidence` is null) or (`confidence` between 0 and 100)))
) ENGINE=InnoDB AUTO_INCREMENT=32 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `calibrations`
--

LOCK TABLES `calibrations` WRITE;
/*!40000 ALTER TABLE `calibrations` DISABLE KEYS */;
-- (data removed for porting: calibrations)
/*!40000 ALTER TABLE `calibrations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `comments`
--

DROP TABLE IF EXISTS `comments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `comments` (
  `comment_id` bigint NOT NULL AUTO_INCREMENT,
  `post_id` bigint NOT NULL,
  `author_member_id` bigint NOT NULL,
  `content` text NOT NULL,
  `status` varchar(30) NOT NULL DEFAULT 'PUBLISHED',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `deleted_at` datetime DEFAULT NULL,
  PRIMARY KEY (`comment_id`),
  KEY `idx_comments_post_id` (`post_id`),
  KEY `idx_comments_author_member_id` (`author_member_id`),
  KEY `idx_comments_post_created_at` (`post_id`,`created_at`),
  KEY `idx_comments_deleted_at` (`deleted_at`),
  KEY `idx_comments_status_created_at` (`status`,`created_at`),
  CONSTRAINT `fk_comments_author_member` FOREIGN KEY (`author_member_id`) REFERENCES `members` (`member_id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `fk_comments_post` FOREIGN KEY (`post_id`) REFERENCES `posts` (`post_id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `chk_comments_content_not_blank` CHECK ((char_length(trim(`content`)) > 0)),
  CONSTRAINT `chk_comments_status_not_blank` CHECK ((char_length(trim(`status`)) > 0))
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `comments`
--

LOCK TABLES `comments` WRITE;
/*!40000 ALTER TABLE `comments` DISABLE KEYS */;
/*!40000 ALTER TABLE `comments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `dm_messages`
--

DROP TABLE IF EXISTS `dm_messages`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `dm_messages` (
  `dm_message_id` bigint NOT NULL AUTO_INCREMENT,
  `dm_room_id` bigint NOT NULL,
  `sender_member_id` bigint NOT NULL,
  `content` text NOT NULL,
  `read_at` datetime DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`dm_message_id`),
  KEY `idx_dm_messages_room_created` (`dm_room_id`,`created_at`,`dm_message_id`),
  KEY `idx_dm_messages_room_unread` (`dm_room_id`,`sender_member_id`,`read_at`),
  KEY `fk_dm_messages_sender` (`sender_member_id`),
  CONSTRAINT `fk_dm_messages_room` FOREIGN KEY (`dm_room_id`) REFERENCES `dm_rooms` (`dm_room_id`) ON DELETE CASCADE ON UPDATE RESTRICT,
  CONSTRAINT `fk_dm_messages_sender` FOREIGN KEY (`sender_member_id`) REFERENCES `members` (`member_id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `chk_dm_messages_content_not_blank` CHECK ((char_length(trim(`content`)) > 0))
) ENGINE=InnoDB AUTO_INCREMENT=154 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `dm_messages`
--

LOCK TABLES `dm_messages` WRITE;
/*!40000 ALTER TABLE `dm_messages` DISABLE KEYS */;
-- (data removed for porting: dm_messages)
/*!40000 ALTER TABLE `dm_messages` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `dm_rooms`
--

DROP TABLE IF EXISTS `dm_rooms`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `dm_rooms` (
  `dm_room_id` bigint NOT NULL AUTO_INCREMENT,
  `member_id_low` bigint NOT NULL,
  `member_id_high` bigint NOT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`dm_room_id`),
  UNIQUE KEY `uk_dm_rooms_member_pair` (`member_id_low`,`member_id_high`),
  KEY `idx_dm_rooms_member_low` (`member_id_low`),
  KEY `idx_dm_rooms_member_high` (`member_id_high`),
  CONSTRAINT `fk_dm_rooms_member_high` FOREIGN KEY (`member_id_high`) REFERENCES `members` (`member_id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `fk_dm_rooms_member_low` FOREIGN KEY (`member_id_low`) REFERENCES `members` (`member_id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `chk_dm_rooms_member_order` CHECK ((`member_id_low` < `member_id_high`))
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `dm_rooms`
--

LOCK TABLES `dm_rooms` WRITE;
/*!40000 ALTER TABLE `dm_rooms` DISABLE KEYS */;
-- (data removed for porting: dm_rooms)
/*!40000 ALTER TABLE `dm_rooms` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `events`
--

DROP TABLE IF EXISTS `events`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `events` (
  `event_id` bigint NOT NULL AUTO_INCREMENT,
  `study_record_id` bigint NOT NULL,
  `study_room_phase_record_id` bigint DEFAULT NULL,
  `stretching_id` bigint DEFAULT NULL,
  `event_type` varchar(30) NOT NULL,
  `detail` varchar(50) DEFAULT NULL,
  `body_part` varchar(30) DEFAULT NULL,
  `deviation_degrees` decimal(6,2) DEFAULT NULL,
  `alert_channel` varchar(30) DEFAULT NULL,
  `resolved_by` varchar(30) DEFAULT NULL,
  `severity` tinyint DEFAULT NULL,
  `started_at` datetime NOT NULL,
  `ended_at` datetime DEFAULT NULL,
  `duration_seconds` int DEFAULT NULL,
  `completion_rate` decimal(5,2) DEFAULT NULL,
  `capture_url` varchar(1000) DEFAULT NULL,
  `metadata` json DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`event_id`),
  KEY `idx_events_study_record_id` (`study_record_id`),
  KEY `idx_events_study_room_phase_record_id` (`study_room_phase_record_id`),
  KEY `idx_events_stretching_id` (`stretching_id`),
  KEY `idx_events_event_type` (`event_type`),
  KEY `idx_events_started_at` (`started_at`),
  KEY `idx_events_record_started_at` (`study_record_id`,`started_at`),
  KEY `idx_events_record_type_started_at` (`study_record_id`,`event_type`,`started_at`),
  KEY `idx_events_capture_url` (`capture_url`(255)),
  CONSTRAINT `fk_events_stretching` FOREIGN KEY (`stretching_id`) REFERENCES `stretchings` (`stretching_id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `fk_events_study_record` FOREIGN KEY (`study_record_id`) REFERENCES `study_records` (`study_record_id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `fk_events_study_room_phase_record` FOREIGN KEY (`study_room_phase_record_id`) REFERENCES `study_room_phase_records` (`study_room_phase_record_id`) ON DELETE SET NULL ON UPDATE RESTRICT,
  CONSTRAINT `chk_events_completion_rate` CHECK (((`completion_rate` is null) or (`completion_rate` between 0 and 100))),
  CONSTRAINT `chk_events_deviation_degrees` CHECK (((`deviation_degrees` is null) or (`deviation_degrees` >= 0))),
  CONSTRAINT `chk_events_duration` CHECK (((`duration_seconds` is null) or (`duration_seconds` >= 0))),
  CONSTRAINT `chk_events_severity` CHECK (((`severity` is null) or (`severity` between 1 and 5))),
  CONSTRAINT `chk_events_time_order` CHECK (((`ended_at` is null) or (`ended_at` >= `started_at`)))
) ENGINE=InnoDB AUTO_INCREMENT=1001 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `events`
--

LOCK TABLES `events` WRITE;
/*!40000 ALTER TABLE `events` DISABLE KEYS */;
-- (data removed for porting: events)
/*!40000 ALTER TABLE `events` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `friendships`
--

DROP TABLE IF EXISTS `friendships`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `friendships` (
  `friendship_id` bigint NOT NULL AUTO_INCREMENT,
  `requester_member_id` bigint NOT NULL,
  `addressee_member_id` bigint NOT NULL,
  `status` enum('PENDING','ACCEPTED','REJECTED','BLOCKED') NOT NULL DEFAULT 'PENDING',
  `requested_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `responded_at` datetime DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `pair_member_id_low` bigint GENERATED ALWAYS AS (least(`requester_member_id`,`addressee_member_id`)) STORED,
  `pair_member_id_high` bigint GENERATED ALWAYS AS (greatest(`requester_member_id`,`addressee_member_id`)) STORED,
  PRIMARY KEY (`friendship_id`),
  UNIQUE KEY `uk_friendships_member_pair` (`pair_member_id_low`,`pair_member_id_high`),
  KEY `idx_friendships_requester_member_id` (`requester_member_id`),
  KEY `idx_friendships_addressee_member_id` (`addressee_member_id`),
  KEY `idx_friendships_status` (`status`),
  CONSTRAINT `fk_friendships_addressee_member` FOREIGN KEY (`addressee_member_id`) REFERENCES `members` (`member_id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `fk_friendships_requester_member` FOREIGN KEY (`requester_member_id`) REFERENCES `members` (`member_id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `chk_friendships_not_self` CHECK ((`requester_member_id` <> `addressee_member_id`)),
  CONSTRAINT `chk_friendships_response_time` CHECK ((((`status` = _utf8mb4'PENDING') and (`responded_at` is null)) or ((`status` <> _utf8mb4'PENDING') and (`responded_at` is not null)))),
  CONSTRAINT `chk_friendships_time_order` CHECK (((`responded_at` is null) or (`responded_at` >= `requested_at`)))
) ENGINE=InnoDB AUTO_INCREMENT=29 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `friendships`
--

LOCK TABLES `friendships` WRITE;
/*!40000 ALTER TABLE `friendships` DISABLE KEYS */;
/*!40000 ALTER TABLE `friendships` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `member_notification_settings`
--

DROP TABLE IF EXISTS `member_notification_settings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `member_notification_settings` (
  `member_id` bigint NOT NULL,
  `friend_enabled` tinyint(1) NOT NULL DEFAULT '1',
  `dm_enabled` tinyint(1) NOT NULL DEFAULT '1',
  `community_enabled` tinyint(1) NOT NULL DEFAULT '1',
  `inquiry_enabled` tinyint(1) NOT NULL DEFAULT '1',
  `notice_enabled` tinyint(1) NOT NULL DEFAULT '1',
  `report_enabled` tinyint(1) NOT NULL DEFAULT '1',
  `ranking_enabled` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`member_id`),
  CONSTRAINT `fk_member_notification_settings_member` FOREIGN KEY (`member_id`) REFERENCES `members` (`member_id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `member_notification_settings`
--

LOCK TABLES `member_notification_settings` WRITE;
/*!40000 ALTER TABLE `member_notification_settings` DISABLE KEYS */;
/*!40000 ALTER TABLE `member_notification_settings` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `member_preferences`
--

DROP TABLE IF EXISTS `member_preferences`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `member_preferences` (
  `member_id` bigint NOT NULL,
  `study_purpose` varchar(100) DEFAULT NULL,
  `goal_text` varchar(255) DEFAULT NULL,
  `goal_minutes` int DEFAULT NULL,
  `posture_detection_consent` tinyint(1) NOT NULL DEFAULT '0',
  `drowsiness_detection_consent` tinyint(1) NOT NULL DEFAULT '0',
  `posture_capture_consent` tinyint(1) NOT NULL DEFAULT '0',
  `consent_updated_at` datetime DEFAULT NULL,
  `onboarding_completed_at` datetime DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`member_id`),
  CONSTRAINT `fk_member_preferences_member` FOREIGN KEY (`member_id`) REFERENCES `members` (`member_id`) ON DELETE CASCADE ON UPDATE RESTRICT,
  CONSTRAINT `chk_member_preferences_goal_minutes` CHECK (((`goal_minutes` is null) or (`goal_minutes` >= 1)))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `member_preferences`
--

LOCK TABLES `member_preferences` WRITE;
/*!40000 ALTER TABLE `member_preferences` DISABLE KEYS */;
-- (data removed for porting: member_preferences)
/*!40000 ALTER TABLE `member_preferences` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `member_purposes`
--

DROP TABLE IF EXISTS `member_purposes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `member_purposes` (
  `member_id` bigint NOT NULL,
  `purpose` varchar(50) NOT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`member_id`,`purpose`),
  CONSTRAINT `fk_member_purposes_member` FOREIGN KEY (`member_id`) REFERENCES `members` (`member_id`) ON DELETE CASCADE ON UPDATE RESTRICT,
  CONSTRAINT `chk_member_purposes_purpose_not_blank` CHECK ((char_length(trim(`purpose`)) > 0))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `member_purposes`
--

LOCK TABLES `member_purposes` WRITE;
/*!40000 ALTER TABLE `member_purposes` DISABLE KEYS */;
-- (data removed for porting: member_purposes)
/*!40000 ALTER TABLE `member_purposes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `member_study_tags`
--

DROP TABLE IF EXISTS `member_study_tags`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `member_study_tags` (
  `member_id` bigint NOT NULL,
  `study_tag_id` bigint NOT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`member_id`,`study_tag_id`),
  KEY `idx_member_study_tags_tag_member` (`study_tag_id`,`member_id`),
  CONSTRAINT `fk_member_study_tags_member` FOREIGN KEY (`member_id`) REFERENCES `members` (`member_id`) ON DELETE CASCADE ON UPDATE RESTRICT,
  CONSTRAINT `fk_member_study_tags_study_tag` FOREIGN KEY (`study_tag_id`) REFERENCES `study_tags` (`study_tag_id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `member_study_tags`
--

LOCK TABLES `member_study_tags` WRITE;
/*!40000 ALTER TABLE `member_study_tags` DISABLE KEYS */;
-- (data removed for porting: member_study_tags)
/*!40000 ALTER TABLE `member_study_tags` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `members`
--

DROP TABLE IF EXISTS `members`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `members` (
  `member_id` bigint NOT NULL AUTO_INCREMENT,
  `email` varchar(100) DEFAULT NULL,
  `password` varchar(255) DEFAULT NULL,
  `nickname` varchar(50) NOT NULL,
  `provider` varchar(20) NOT NULL DEFAULT 'LOCAL',
  `provider_id` varchar(100) DEFAULT NULL,
  `profile_image_url` varchar(1000) DEFAULT NULL,
  `role` enum('MEMBER','ADMIN') NOT NULL DEFAULT 'MEMBER',
  `account_status` varchar(30) NOT NULL DEFAULT 'ACTIVE',
  `deleted_at` datetime DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`member_id`),
  UNIQUE KEY `uk_members_email` (`email`),
  UNIQUE KEY `uk_members_provider` (`provider`,`provider_id`),
  KEY `idx_members_deleted_at` (`deleted_at`),
  KEY `idx_members_account_status` (`account_status`),
  CONSTRAINT `chk_members_account_status_not_blank` CHECK ((char_length(trim(`account_status`)) > 0))
) ENGINE=InnoDB AUTO_INCREMENT=41 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `members`
--

LOCK TABLES `members` WRITE;
/*!40000 ALTER TABLE `members` DISABLE KEYS */;
/*!40000 ALTER TABLE `members` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `notifications`
--

DROP TABLE IF EXISTS `notifications`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `notifications` (
  `notification_id` bigint NOT NULL AUTO_INCREMENT,
  `receiver_member_id` bigint NOT NULL,
  `sender_member_id` bigint DEFAULT NULL,
  `type` varchar(50) NOT NULL,
  `title` varchar(200) NOT NULL,
  `message` varchar(500) DEFAULT NULL,
  `reference_type` varchar(50) DEFAULT NULL,
  `reference_id` bigint DEFAULT NULL,
  `read_at` datetime DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`notification_id`),
  KEY `idx_notifications_receiver_created_at` (`receiver_member_id`,`created_at`),
  KEY `idx_notifications_receiver_read_at` (`receiver_member_id`,`read_at`),
  KEY `idx_notifications_type` (`type`),
  KEY `idx_notifications_reference` (`reference_type`,`reference_id`),
  KEY `idx_notifications_sender_member_id` (`sender_member_id`),
  CONSTRAINT `fk_notifications_receiver_member` FOREIGN KEY (`receiver_member_id`) REFERENCES `members` (`member_id`) ON DELETE CASCADE ON UPDATE RESTRICT,
  CONSTRAINT `fk_notifications_sender_member` FOREIGN KEY (`sender_member_id`) REFERENCES `members` (`member_id`) ON DELETE SET NULL ON UPDATE RESTRICT,
  CONSTRAINT `chk_notifications_title_not_blank` CHECK ((char_length(trim(`title`)) > 0)),
  CONSTRAINT `chk_notifications_type_not_blank` CHECK ((char_length(trim(`type`)) > 0))
) ENGINE=InnoDB AUTO_INCREMENT=157 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `notifications`
--

LOCK TABLES `notifications` WRITE;
/*!40000 ALTER TABLE `notifications` DISABLE KEYS */;
-- (data removed for porting: notifications)
/*!40000 ALTER TABLE `notifications` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `post_attachments`
--

DROP TABLE IF EXISTS `post_attachments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `post_attachments` (
  `attachment_id` bigint NOT NULL AUTO_INCREMENT,
  `post_id` bigint NOT NULL,
  `original_name` varchar(255) NOT NULL,
  `stored_name` varchar(100) NOT NULL,
  `content_type` varchar(100) DEFAULT NULL,
  `file_size` bigint NOT NULL DEFAULT '0',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`attachment_id`),
  UNIQUE KEY `uk_post_attachments_stored_name` (`stored_name`),
  KEY `idx_post_attachments_post_id` (`post_id`),
  CONSTRAINT `fk_post_attachments_post` FOREIGN KEY (`post_id`) REFERENCES `posts` (`post_id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `chk_post_attachments_file_size` CHECK ((`file_size` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `post_attachments`
--

LOCK TABLES `post_attachments` WRITE;
/*!40000 ALTER TABLE `post_attachments` DISABLE KEYS */;
/*!40000 ALTER TABLE `post_attachments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `posts`
--

DROP TABLE IF EXISTS `posts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `posts` (
  `post_id` bigint NOT NULL AUTO_INCREMENT,
  `author_member_id` bigint NOT NULL,
  `category` varchar(50) DEFAULT NULL,
  `title` varchar(200) NOT NULL,
  `content` text NOT NULL,
  `status` enum('PUBLISHED','HIDDEN') NOT NULL DEFAULT 'PUBLISHED',
  `view_count` int NOT NULL DEFAULT '0',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `deleted_at` datetime DEFAULT NULL,
  PRIMARY KEY (`post_id`),
  KEY `idx_posts_author_member_id` (`author_member_id`),
  KEY `idx_posts_status_created_at` (`status`,`created_at`),
  KEY `idx_posts_created_at` (`created_at`),
  KEY `idx_posts_deleted_at` (`deleted_at`),
  KEY `idx_posts_category_created_at` (`category`,`created_at`),
  CONSTRAINT `fk_posts_author_member` FOREIGN KEY (`author_member_id`) REFERENCES `members` (`member_id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `chk_posts_content_not_blank` CHECK ((char_length(trim(`content`)) > 0)),
  CONSTRAINT `chk_posts_title_not_blank` CHECK ((char_length(trim(`title`)) > 0)),
  CONSTRAINT `chk_posts_view_count` CHECK ((`view_count` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=37 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `posts`
--

LOCK TABLES `posts` WRITE;
/*!40000 ALTER TABLE `posts` DISABLE KEYS */;
-- (data removed for porting: posts)
/*!40000 ALTER TABLE `posts` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `reports`
--

DROP TABLE IF EXISTS `reports`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `reports` (
  `report_id` bigint NOT NULL AUTO_INCREMENT,
  `member_id` bigint NOT NULL,
  `report_title` varchar(200) DEFAULT NULL,
  `period_start_date` date NOT NULL,
  `period_end_date` date NOT NULL,
  `status` enum('PENDING','RUNNING','COMPLETED','FAILED') NOT NULL DEFAULT 'PENDING',
  `input_data` json DEFAULT NULL,
  `summary_metrics` json DEFAULT NULL,
  `summary_text` text,
  `pdf_url` varchar(1000) DEFAULT NULL,
  `pdf_url_expires_at` datetime DEFAULT NULL,
  `pdf_deleted_at` datetime DEFAULT NULL,
  `model_name` varchar(100) DEFAULT NULL,
  `prompt_version` varchar(50) DEFAULT NULL,
  `error_message` varchar(1000) DEFAULT NULL,
  `requested_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `started_at` datetime DEFAULT NULL,
  `completed_at` datetime DEFAULT NULL,
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`report_id`),
  KEY `idx_reports_member_id` (`member_id`),
  KEY `idx_reports_member_period` (`member_id`,`period_start_date`,`period_end_date`),
  KEY `idx_reports_status_requested_at` (`status`,`requested_at`),
  KEY `idx_reports_pdf_url_expires_at` (`pdf_url_expires_at`),
  CONSTRAINT `fk_reports_member` FOREIGN KEY (`member_id`) REFERENCES `members` (`member_id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `chk_reports_completed_at` CHECK (((`completed_at` is null) or (`started_at` is null) or (`completed_at` >= `started_at`))),
  CONSTRAINT `chk_reports_pdf_deleted_after_completed` CHECK (((`pdf_deleted_at` is null) or (`completed_at` is null) or (`pdf_deleted_at` >= `completed_at`))),
  CONSTRAINT `chk_reports_period` CHECK ((`period_end_date` >= `period_start_date`)),
  CONSTRAINT `chk_reports_started_at` CHECK (((`started_at` is null) or (`started_at` >= `requested_at`)))
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `reports`
--

LOCK TABLES `reports` WRITE;
/*!40000 ALTER TABLE `reports` DISABLE KEYS */;
-- (data removed for porting: reports)
/*!40000 ALTER TABLE `reports` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `schedules`
--

DROP TABLE IF EXISTS `schedules`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `schedules` (
  `schedule_id` bigint NOT NULL AUTO_INCREMENT,
  `member_id` bigint NOT NULL,
  `title` varchar(100) NOT NULL,
  `target_date` date NOT NULL,
  `color` varchar(20) DEFAULT NULL,
  `d_day_enabled` tinyint(1) NOT NULL DEFAULT '0',
  `memo` varchar(500) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`schedule_id`),
  KEY `idx_schedules_member_target_date` (`member_id`,`target_date`),
  KEY `idx_schedules_member_dday` (`member_id`,`d_day_enabled`,`target_date`),
  CONSTRAINT `fk_schedules_member` FOREIGN KEY (`member_id`) REFERENCES `members` (`member_id`) ON DELETE CASCADE ON UPDATE RESTRICT,
  CONSTRAINT `chk_schedules_title_not_blank` CHECK ((char_length(trim(`title`)) > 0))
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `schedules`
--

LOCK TABLES `schedules` WRITE;
/*!40000 ALTER TABLE `schedules` DISABLE KEYS */;
-- (data removed for porting: schedules)
/*!40000 ALTER TABLE `schedules` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `stretchings`
--

DROP TABLE IF EXISTS `stretchings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `stretchings` (
  `stretching_id` bigint NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `target_part` varchar(50) NOT NULL,
  `guide_text` text NOT NULL,
  `highlight_landmarks` json DEFAULT NULL,
  `hold_seconds` int NOT NULL DEFAULT '30',
  `enabled` tinyint(1) NOT NULL DEFAULT '1',
  `sort_order` int NOT NULL DEFAULT '0',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`stretching_id`),
  UNIQUE KEY `uk_stretchings_name` (`name`),
  KEY `idx_stretchings_target_part` (`target_part`),
  KEY `idx_stretchings_enabled_sort_order` (`enabled`,`sort_order`),
  CONSTRAINT `chk_stretchings_guide_text_not_blank` CHECK ((char_length(trim(`guide_text`)) > 0)),
  CONSTRAINT `chk_stretchings_hold_seconds` CHECK ((`hold_seconds` > 0)),
  CONSTRAINT `chk_stretchings_name_not_blank` CHECK ((char_length(trim(`name`)) > 0)),
  CONSTRAINT `chk_stretchings_sort_order` CHECK ((`sort_order` >= 0)),
  CONSTRAINT `chk_stretchings_target_part_not_blank` CHECK ((char_length(trim(`target_part`)) > 0))
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `stretchings`
--

LOCK TABLES `stretchings` WRITE;
/*!40000 ALTER TABLE `stretchings` DISABLE KEYS */;
INSERT INTO `stretchings` VALUES (8,'목 옆으로 기울이기','NECK','어깨를 고정한 채 머리를 왼쪽으로 천천히 기울여 귀를 어깨에 붙인다는 느낌으로 늘려주세요. 반대쪽도 같은 방법으로 반복합니다.','[\"NOSE\", \"LEFT_EAR\", \"RIGHT_EAR\", \"LEFT_SHOULDER\", \"RIGHT_SHOULDER\"]',5,1,1,'2026-08-05 19:14:22','2026-08-05 19:14:22'),(9,'목 돌리기','NECK','고개로 큰 원을 그린다는 느낌으로 천천히 한 바퀴 돌려주세요. 반대 방향으로도 돌려줍니다.','[\"NOSE\", \"LEFT_EAR\", \"RIGHT_EAR\", \"LEFT_SHOULDER\", \"RIGHT_SHOULDER\"]',3,1,2,'2026-08-05 19:14:22','2026-08-05 19:14:22'),(10,'목 대각선 스트레칭','NECK','고개를 45도 옆으로 돌린 뒤 그 방향으로 비스듬히 숙여 목 뒤쪽을 늘려주세요. 반대쪽도 반복합니다.','[\"NOSE\", \"LEFT_EAR\", \"RIGHT_EAR\", \"LEFT_SHOULDER\", \"RIGHT_SHOULDER\"]',3,1,3,'2026-08-05 19:14:22','2026-08-05 19:14:22'),(11,'어깨 으쓱하기','SHOULDER','양 어깨를 귀 쪽으로 끝까지 끌어올려 2초간 멈춘 뒤, 힘을 빼고 툭 떨어뜨립니다.','[\"LEFT_SHOULDER\", \"RIGHT_SHOULDER\", \"LEFT_EAR\", \"RIGHT_EAR\"]',3,1,4,'2026-08-05 19:14:22','2026-08-05 19:14:22'),(12,'어깨 돌리기','SHOULDER','양 어깨로 큰 원을 그리듯 뒤쪽으로 천천히 돌려주세요.','[\"LEFT_SHOULDER\", \"RIGHT_SHOULDER\", \"LEFT_ELBOW\", \"RIGHT_ELBOW\"]',3,1,5,'2026-08-05 19:14:22','2026-08-05 19:14:22'),(13,'크로스바디 스트레칭','SHOULDER','한쪽 팔을 몸 앞으로 쭉 뻗어 가슴 쪽으로 당기고, 반대 팔로 감싸 눌러줍니다. 양쪽 모두 반복합니다.','[\"LEFT_SHOULDER\", \"RIGHT_SHOULDER\", \"LEFT_ELBOW\", \"RIGHT_ELBOW\", \"LEFT_WRIST\", \"RIGHT_WRIST\"]',4,1,6,'2026-08-05 19:14:22','2026-08-05 19:14:22');
/*!40000 ALTER TABLE `stretchings` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `study_records`
--

DROP TABLE IF EXISTS `study_records`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `study_records` (
  `study_record_id` bigint NOT NULL AUTO_INCREMENT,
  `study_room_id` bigint NOT NULL,
  `member_id` bigint NOT NULL,
  `study_date` date NOT NULL,
  `joined_at` datetime DEFAULT NULL,
  `left_at` datetime DEFAULT NULL,
  `total_study_seconds` int NOT NULL DEFAULT '0',
  `focused_seconds` int NOT NULL DEFAULT '0',
  `break_seconds` int NOT NULL DEFAULT '0',
  `away_seconds` int NOT NULL DEFAULT '0',
  `bad_posture_seconds` int NOT NULL DEFAULT '0',
  `end_reason` varchar(50) DEFAULT NULL,
  `good_posture_ratio` decimal(5,2) DEFAULT NULL,
  `focus_score` decimal(5,2) DEFAULT NULL,
  `neck_score` decimal(5,2) DEFAULT NULL,
  `chin_rest_score` decimal(5,2) DEFAULT NULL,
  `shoulder_tilt_score` decimal(5,2) DEFAULT NULL,
  `total_score` decimal(5,2) DEFAULT NULL,
  `warning_count` int NOT NULL DEFAULT '0',
  `stretching_attempt_count` int NOT NULL DEFAULT '0',
  `stretching_completed_count` int NOT NULL DEFAULT '0',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`study_record_id`),
  UNIQUE KEY `uk_study_records_room_member_date` (`study_room_id`,`member_id`,`study_date`),
  KEY `idx_study_records_study_room_id` (`study_room_id`),
  KEY `idx_study_records_member_id` (`member_id`),
  KEY `idx_study_records_member_joined_at` (`member_id`,`joined_at`),
  KEY `idx_study_records_room_joined_at` (`study_room_id`,`joined_at`),
  KEY `idx_study_records_left_at_member_id` (`left_at`,`member_id`),
  KEY `idx_study_records_member_study_date` (`member_id`,`study_date`),
  KEY `idx_study_records_room_left_at` (`study_room_id`,`left_at`),
  KEY `idx_study_records_room_member_active` (`study_room_id`,`member_id`,`left_at`,`study_record_id`),
  CONSTRAINT `fk_study_records_member` FOREIGN KEY (`member_id`) REFERENCES `members` (`member_id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `fk_study_records_study_room` FOREIGN KEY (`study_room_id`) REFERENCES `study_rooms` (`study_room_id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `chk_study_records_away_seconds` CHECK ((`away_seconds` >= 0)),
  CONSTRAINT `chk_study_records_away_within_total` CHECK ((`away_seconds` <= `total_study_seconds`)),
  CONSTRAINT `chk_study_records_bad_posture_seconds` CHECK ((`bad_posture_seconds` >= 0)),
  CONSTRAINT `chk_study_records_bad_posture_within_total` CHECK ((`bad_posture_seconds` <= `total_study_seconds`)),
  CONSTRAINT `chk_study_records_break_seconds` CHECK ((`break_seconds` >= 0)),
  CONSTRAINT `chk_study_records_break_within_total` CHECK ((`break_seconds` <= `total_study_seconds`)),
  CONSTRAINT `chk_study_records_chin_rest_score` CHECK (((`chin_rest_score` is null) or (`chin_rest_score` between 0 and 100))),
  CONSTRAINT `chk_study_records_focus_score` CHECK (((`focus_score` is null) or (`focus_score` between 0 and 100))),
  CONSTRAINT `chk_study_records_focused_seconds` CHECK ((`focused_seconds` >= 0)),
  CONSTRAINT `chk_study_records_focused_within_total` CHECK ((`focused_seconds` <= `total_study_seconds`)),
  CONSTRAINT `chk_study_records_good_posture_ratio` CHECK (((`good_posture_ratio` is null) or (`good_posture_ratio` between 0 and 100))),
  CONSTRAINT `chk_study_records_neck_score` CHECK (((`neck_score` is null) or (`neck_score` between 0 and 100))),
  CONSTRAINT `chk_study_records_shoulder_tilt_score` CHECK (((`shoulder_tilt_score` is null) or (`shoulder_tilt_score` between 0 and 100))),
  CONSTRAINT `chk_study_records_stretching_attempt_count` CHECK ((`stretching_attempt_count` >= 0)),
  CONSTRAINT `chk_study_records_stretching_completed_count` CHECK ((`stretching_completed_count` >= 0)),
  CONSTRAINT `chk_study_records_stretching_completed_within_attempt` CHECK ((`stretching_completed_count` <= `stretching_attempt_count`)),
  CONSTRAINT `chk_study_records_time_order` CHECK (((`left_at` is null) or (`joined_at` is null) or (`left_at` >= `joined_at`))),
  CONSTRAINT `chk_study_records_total_score` CHECK (((`total_score` is null) or (`total_score` between 0 and 100))),
  CONSTRAINT `chk_study_records_total_seconds` CHECK ((`total_study_seconds` >= 0)),
  CONSTRAINT `chk_study_records_warning_count` CHECK ((`warning_count` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=243 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `study_records`
--

LOCK TABLES `study_records` WRITE;
/*!40000 ALTER TABLE `study_records` DISABLE KEYS */;
-- (data removed for porting: study_records)
/*!40000 ALTER TABLE `study_records` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `study_room_phase_records`
--

DROP TABLE IF EXISTS `study_room_phase_records`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `study_room_phase_records` (
  `study_room_phase_record_id` bigint NOT NULL AUTO_INCREMENT,
  `study_room_id` bigint NOT NULL,
  `phase_type` varchar(30) NOT NULL,
  `sequence` int NOT NULL,
  `started_at` datetime NOT NULL,
  `ended_at` datetime DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`study_room_phase_record_id`),
  UNIQUE KEY `uk_study_room_phase_records_room_sequence` (`study_room_id`,`sequence`),
  KEY `idx_study_room_phase_records_room_started_at` (`study_room_id`,`started_at`),
  KEY `idx_study_room_phase_records_phase_type` (`phase_type`),
  CONSTRAINT `fk_study_room_phase_records_study_room` FOREIGN KEY (`study_room_id`) REFERENCES `study_rooms` (`study_room_id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `chk_study_room_phase_records_sequence` CHECK ((`sequence` > 0)),
  CONSTRAINT `chk_study_room_phase_records_time_order` CHECK (((`ended_at` is null) or (`ended_at` >= `started_at`)))
) ENGINE=InnoDB AUTO_INCREMENT=207 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `study_room_phase_records`
--

LOCK TABLES `study_room_phase_records` WRITE;
/*!40000 ALTER TABLE `study_room_phase_records` DISABLE KEYS */;
-- (data removed for porting: study_room_phase_records)
/*!40000 ALTER TABLE `study_room_phase_records` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `study_rooms`
--

DROP TABLE IF EXISTS `study_rooms`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `study_rooms` (
  `study_room_id` bigint NOT NULL AUTO_INCREMENT,
  `host_member_id` bigint NOT NULL,
  `study_tag_id` bigint NOT NULL DEFAULT '8',
  `title` varchar(100) NOT NULL,
  `status` enum('WAITING','RUNNING','ENDED') NOT NULL DEFAULT 'WAITING',
  `room_type` varchar(30) NOT NULL DEFAULT 'FOCUS',
  `max_members` int NOT NULL DEFAULT '6',
  `planned_duration_seconds` int DEFAULT NULL,
  `focus_duration_seconds` int NOT NULL DEFAULT '3000',
  `break_duration_seconds` int NOT NULL DEFAULT '600',
  `stretching_enabled` tinyint(1) NOT NULL DEFAULT '1',
  `hash_tags` varchar(500) DEFAULT NULL,
  `is_locked` tinyint(1) NOT NULL DEFAULT '0',
  `password` varchar(255) DEFAULT NULL,
  `rules` text,
  `description` text,
  `thumbnail_image_url` varchar(1000) DEFAULT NULL,
  `started_at` datetime DEFAULT NULL,
  `ended_at` datetime DEFAULT NULL,
  `expires_at` datetime DEFAULT NULL,
  `end_reason` varchar(50) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `deleted_at` datetime DEFAULT NULL,
  PRIMARY KEY (`study_room_id`),
  KEY `idx_study_rooms_host_member_id` (`host_member_id`),
  KEY `idx_study_rooms_status` (`status`),
  KEY `idx_study_rooms_room_type` (`room_type`),
  KEY `idx_study_rooms_expires_at` (`expires_at`),
  KEY `idx_study_rooms_deleted_at` (`deleted_at`),
  KEY `idx_study_rooms_study_tag_id` (`study_tag_id`),
  CONSTRAINT `fk_study_rooms_host_member` FOREIGN KEY (`host_member_id`) REFERENCES `members` (`member_id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `fk_study_rooms_study_tag` FOREIGN KEY (`study_tag_id`) REFERENCES `study_tags` (`study_tag_id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `chk_study_rooms_break_duration` CHECK ((`break_duration_seconds` >= 0)),
  CONSTRAINT `chk_study_rooms_focus_duration` CHECK ((`focus_duration_seconds` > 0)),
  CONSTRAINT `chk_study_rooms_max_members` CHECK ((`max_members` > 0)),
  CONSTRAINT `chk_study_rooms_planned_duration` CHECK (((`planned_duration_seconds` is null) or (`planned_duration_seconds` >= 0))),
  CONSTRAINT `chk_study_rooms_time_order` CHECK (((`ended_at` is null) or (`started_at` is null) or (`ended_at` >= `started_at`)))
) ENGINE=InnoDB AUTO_INCREMENT=171 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `study_rooms`
--

LOCK TABLES `study_rooms` WRITE;
/*!40000 ALTER TABLE `study_rooms` DISABLE KEYS */;
-- (data removed for porting: study_rooms)
/*!40000 ALTER TABLE `study_rooms` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `study_tags`
--

DROP TABLE IF EXISTS `study_tags`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `study_tags` (
  `study_tag_id` bigint NOT NULL AUTO_INCREMENT,
  `name` varchar(50) NOT NULL,
  `enabled` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`study_tag_id`),
  UNIQUE KEY `uk_study_tags_name` (`name`),
  KEY `idx_study_tags_enabled` (`enabled`)
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `study_tags`
--

LOCK TABLES `study_tags` WRITE;
/*!40000 ALTER TABLE `study_tags` DISABLE KEYS */;
INSERT INTO `study_tags` VALUES (9,'수능',1,'2026-08-05 19:14:22','2026-08-05 19:14:22'),(10,'공무원',1,'2026-08-05 19:14:22','2026-08-05 19:14:22'),(11,'취업',1,'2026-08-05 19:14:22','2026-08-05 19:14:22'),(12,'자격증',1,'2026-08-05 19:14:22','2026-08-05 19:14:22'),(13,'어학',1,'2026-08-05 19:14:22','2026-08-05 19:14:22'),(14,'IT·개발',1,'2026-08-05 19:14:22','2026-08-05 19:14:22'),(15,'독서',1,'2026-08-05 19:14:22','2026-08-05 19:14:22'),(16,'자기계발',1,'2026-08-05 19:14:22','2026-08-05 19:14:22');
/*!40000 ALTER TABLE `study_tags` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping routines for database 'protractor_prod'
--
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-08-10  9:33:51
