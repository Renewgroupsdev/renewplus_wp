# WordPress MySQL database migration
#
# Generated: Monday 12. October 2026 11:55 UTC
# Hostname: localhost
# Database: `renewplus_wp`
# URL: https://renewgroups.com/renewplus
# Path: D:\\laragon\\www\\renew_plus_wp
# Tables: rp_actionscheduler_actions, rp_actionscheduler_claims, rp_actionscheduler_groups, rp_actionscheduler_logs, rp_commentmeta, rp_comments, rp_links, rp_options, rp_postmeta, rp_posts, rp_term_relationships, rp_term_taxonomy, rp_termmeta, rp_terms, rp_usermeta, rp_users, rp_wpforms_analytics_forms, rp_wpforms_analytics_snapshots, rp_wpforms_logs, rp_wpforms_payment_meta, rp_wpforms_payments, rp_wpforms_product_events_queue, rp_wpforms_tasks_meta, rp_wpmailsmtp_debug_events, rp_wpmailsmtp_tasks_meta
# Table Prefix: rp_
# Post Types: revision, attachment, customize_changeset, nav_menu_item, page, post, renewplus_award, renewplus_clinic, renewplus_enquiry, renewplus_gallery, renewplus_result, renewplus_slide, renewplus_treatment, wp_global_styles, wp_navigation
# Protocol: http
# Multisite: false
# Subsite Export: false
# --------------------------------------------------------

/*!40101 SET NAMES utf8mb4 */;

SET sql_mode='NO_AUTO_VALUE_ON_ZERO';



#
# Delete any existing table `rp_actionscheduler_actions`
#

DROP TABLE IF EXISTS `rp_actionscheduler_actions`;


#
# Table structure of table `rp_actionscheduler_actions`
#

CREATE TABLE `rp_actionscheduler_actions` (
  `action_id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `hook` varchar(191) COLLATE utf8mb4_unicode_520_ci NOT NULL,
  `status` varchar(20) COLLATE utf8mb4_unicode_520_ci NOT NULL,
  `scheduled_date_gmt` datetime DEFAULT '0000-00-00 00:00:00',
  `scheduled_date_local` datetime DEFAULT '0000-00-00 00:00:00',
  `priority` tinyint unsigned NOT NULL DEFAULT '10',
  `args` varchar(191) COLLATE utf8mb4_unicode_520_ci DEFAULT NULL,
  `schedule` longtext COLLATE utf8mb4_unicode_520_ci,
  `group_id` bigint unsigned NOT NULL DEFAULT '0',
  `attempts` int NOT NULL DEFAULT '0',
  `last_attempt_gmt` datetime DEFAULT '0000-00-00 00:00:00',
  `last_attempt_local` datetime DEFAULT '0000-00-00 00:00:00',
  `claim_id` bigint unsigned NOT NULL DEFAULT '0',
  `extended_args` varchar(8000) COLLATE utf8mb4_unicode_520_ci DEFAULT NULL,
  PRIMARY KEY (`action_id`),
  KEY `hook_status_scheduled_date_gmt` (`hook`(163),`status`,`scheduled_date_gmt`),
  KEY `status_scheduled_date_gmt` (`status`,`scheduled_date_gmt`),
  KEY `scheduled_date_gmt` (`scheduled_date_gmt`),
  KEY `args` (`args`),
  KEY `group_id` (`group_id`),
  KEY `last_attempt_gmt` (`last_attempt_gmt`),
  KEY `claim_id_status_priority_scheduled_date_gmt` (`claim_id`,`status`,`priority`,`scheduled_date_gmt`),
  KEY `status_last_attempt_gmt` (`status`,`last_attempt_gmt`),
  KEY `status_claim_id` (`status`,`claim_id`)
) ENGINE=InnoDB AUTO_INCREMENT=290 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;


#
# Data contents of table `rp_actionscheduler_actions`
#
INSERT INTO `rp_actionscheduler_actions` ( `action_id`, `hook`, `status`, `scheduled_date_gmt`, `scheduled_date_local`, `priority`, `args`, `schedule`, `group_id`, `attempts`, `last_attempt_gmt`, `last_attempt_local`, `claim_id`, `extended_args`) VALUES
(267, 'action_scheduler_run_recurring_actions_schedule_hook', 'pending', '2026-10-13 03:00:00', '2026-10-13 03:00:00', 20, '[]', 'O:32:"ActionScheduler_IntervalSchedule":10:{s:22:"\0*\0scheduled_timestamp";i:1791860400;s:18:"\0*\0first_timestamp";i:1791860400;s:13:"\0*\0recurrence";i:86400;s:49:"\0ActionScheduler_IntervalSchedule\0start_timestamp";i:1791860400;s:53:"\0ActionScheduler_IntervalSchedule\0interval_in_seconds";i:86400;s:19:"scheduled_timestamp";i:1791860400;s:15:"first_timestamp";i:1791860400;s:10:"recurrence";i:86400;s:15:"start_timestamp";i:1791860400;s:19:"interval_in_seconds";i:86400;}', 1, 0, '0000-00-00 00:00:00', '0000-00-00 00:00:00', 0, NULL),
(268, 'action_scheduler/migration_hook', 'complete', '2026-10-12 07:08:16', '2026-10-12 07:08:16', 10, '[]', 'O:30:"ActionScheduler_SimpleSchedule":4:{s:22:"\0*\0scheduled_timestamp";i:1791788896;s:41:"\0ActionScheduler_SimpleSchedule\0timestamp";i:1791788896;s:19:"scheduled_timestamp";i:1791788896;s:9:"timestamp";i:1791788896;}', 2, 1, '2026-10-12 07:10:26', '2026-10-12 07:10:26', 2, NULL),
(269, 'wp_mail_smtp_summary_report_email', 'pending', '2026-10-19 14:00:00', '2026-10-19 14:00:00', 10, '[null]', 'O:32:"ActionScheduler_IntervalSchedule":10:{s:22:"\0*\0scheduled_timestamp";i:1792418400;s:18:"\0*\0first_timestamp";i:1792418400;s:13:"\0*\0recurrence";i:604800;s:49:"\0ActionScheduler_IntervalSchedule\0start_timestamp";i:1792418400;s:53:"\0ActionScheduler_IntervalSchedule\0interval_in_seconds";i:604800;s:19:"scheduled_timestamp";i:1792418400;s:15:"first_timestamp";i:1792418400;s:10:"recurrence";i:604800;s:15:"start_timestamp";i:1792418400;s:19:"interval_in_seconds";i:604800;}', 3, 0, '0000-00-00 00:00:00', '0000-00-00 00:00:00', 0, NULL),
(270, 'wp_mail_smtp_admin_notifications_update', 'complete', '2026-10-12 07:11:27', '2026-10-12 07:11:27', 10, '[null]', 'O:32:"ActionScheduler_IntervalSchedule":10:{s:22:"\0*\0scheduled_timestamp";i:1791789087;s:18:"\0*\0first_timestamp";i:1791789087;s:13:"\0*\0recurrence";i:86400;s:49:"\0ActionScheduler_IntervalSchedule\0start_timestamp";i:1791789087;s:53:"\0ActionScheduler_IntervalSchedule\0interval_in_seconds";i:86400;s:19:"scheduled_timestamp";i:1791789087;s:15:"first_timestamp";i:1791789087;s:10:"recurrence";i:86400;s:15:"start_timestamp";i:1791789087;s:19:"interval_in_seconds";i:86400;}', 3, 1, '2026-10-12 07:12:04', '2026-10-12 07:12:04', 5, NULL),
(271, 'wpforms_process_forms_locator_scan', 'complete', '2026-10-12 07:12:02', '2026-10-12 07:12:02', 10, '{"tasks_meta_id":1}', 'O:32:"ActionScheduler_IntervalSchedule":10:{s:22:"\0*\0scheduled_timestamp";i:1791789122;s:18:"\0*\0first_timestamp";i:1791789122;s:13:"\0*\0recurrence";i:86400;s:49:"\0ActionScheduler_IntervalSchedule\0start_timestamp";i:1791789122;s:53:"\0ActionScheduler_IntervalSchedule\0interval_in_seconds";i:86400;s:19:"scheduled_timestamp";i:1791789122;s:15:"first_timestamp";i:1791789122;s:10:"recurrence";i:86400;s:15:"start_timestamp";i:1791789122;s:19:"interval_in_seconds";i:86400;}', 4, 1, '2026-10-12 07:12:04', '2026-10-12 07:12:04', 5, NULL),
(272, 'wpforms_process_purge_spam', 'complete', '2026-10-12 07:12:02', '2026-10-12 07:12:02', 10, '{"tasks_meta_id":2}', 'O:32:"ActionScheduler_IntervalSchedule":10:{s:22:"\0*\0scheduled_timestamp";i:1791789122;s:18:"\0*\0first_timestamp";i:1791789122;s:13:"\0*\0recurrence";i:86400;s:49:"\0ActionScheduler_IntervalSchedule\0start_timestamp";i:1791789122;s:53:"\0ActionScheduler_IntervalSchedule\0interval_in_seconds";i:86400;s:19:"scheduled_timestamp";i:1791789122;s:15:"first_timestamp";i:1791789122;s:10:"recurrence";i:86400;s:15:"start_timestamp";i:1791789122;s:19:"interval_in_seconds";i:86400;}', 4, 1, '2026-10-12 07:12:04', '2026-10-12 07:12:04', 5, NULL),
(273, 'wpforms_email_summaries_fetch_info_blocks', 'complete', '2026-10-09 04:55:32', '2026-10-09 04:55:32', 10, '{"tasks_meta_id":null}', 'O:32:"ActionScheduler_IntervalSchedule":10:{s:22:"\0*\0scheduled_timestamp";i:1791521732;s:18:"\0*\0first_timestamp";i:1791521732;s:13:"\0*\0recurrence";i:604800;s:49:"\0ActionScheduler_IntervalSchedule\0start_timestamp";i:1791521732;s:53:"\0ActionScheduler_IntervalSchedule\0interval_in_seconds";i:604800;s:19:"scheduled_timestamp";i:1791521732;s:15:"first_timestamp";i:1791521732;s:10:"recurrence";i:604800;s:15:"start_timestamp";i:1791521732;s:19:"interval_in_seconds";i:604800;}', 4, 1, '2026-10-12 07:12:03', '2026-10-12 07:12:03', 5, NULL),
(274, 'wpforms_dashboard_refresh_cache', 'complete', '2026-10-12 07:12:02', '2026-10-12 07:12:02', 10, '{"tasks_meta_id":3}', 'O:32:"ActionScheduler_IntervalSchedule":10:{s:22:"\0*\0scheduled_timestamp";i:1791789122;s:18:"\0*\0first_timestamp";i:1791789122;s:13:"\0*\0recurrence";i:1800;s:49:"\0ActionScheduler_IntervalSchedule\0start_timestamp";i:1791789122;s:53:"\0ActionScheduler_IntervalSchedule\0interval_in_seconds";i:1800;s:19:"scheduled_timestamp";i:1791789122;s:15:"first_timestamp";i:1791789122;s:10:"recurrence";i:1800;s:15:"start_timestamp";i:1791789122;s:19:"interval_in_seconds";i:1800;}', 4, 1, '2026-10-12 07:12:04', '2026-10-12 07:12:04', 5, NULL),
(275, 'wpforms_analytics_aggregate', 'pending', '2026-10-13 01:00:00', '2026-10-13 01:00:00', 10, '{"tasks_meta_id":4}', 'O:32:"ActionScheduler_IntervalSchedule":10:{s:22:"\0*\0scheduled_timestamp";i:1791853200;s:18:"\0*\0first_timestamp";i:1791853200;s:13:"\0*\0recurrence";i:86400;s:49:"\0ActionScheduler_IntervalSchedule\0start_timestamp";i:1791853200;s:53:"\0ActionScheduler_IntervalSchedule\0interval_in_seconds";i:86400;s:19:"scheduled_timestamp";i:1791853200;s:15:"first_timestamp";i:1791853200;s:10:"recurrence";i:86400;s:15:"start_timestamp";i:1791853200;s:19:"interval_in_seconds";i:86400;}', 4, 0, '0000-00-00 00:00:00', '0000-00-00 00:00:00', 0, NULL),
(276, 'wpforms_email_summaries_fetch_info_blocks', 'pending', '2026-10-19 07:12:03', '2026-10-19 07:12:03', 10, '{"tasks_meta_id":null}', 'O:32:"ActionScheduler_IntervalSchedule":10:{s:22:"\0*\0scheduled_timestamp";i:1792393923;s:18:"\0*\0first_timestamp";i:1791521732;s:13:"\0*\0recurrence";i:604800;s:49:"\0ActionScheduler_IntervalSchedule\0start_timestamp";i:1792393923;s:53:"\0ActionScheduler_IntervalSchedule\0interval_in_seconds";i:604800;s:19:"scheduled_timestamp";i:1792393923;s:15:"first_timestamp";i:1791521732;s:10:"recurrence";i:604800;s:15:"start_timestamp";i:1792393923;s:19:"interval_in_seconds";i:604800;}', 4, 0, '0000-00-00 00:00:00', '0000-00-00 00:00:00', 0, NULL),
(277, 'wp_mail_smtp_admin_notifications_update', 'pending', '2026-10-13 07:12:04', '2026-10-13 07:12:04', 10, '[null]', 'O:32:"ActionScheduler_IntervalSchedule":10:{s:22:"\0*\0scheduled_timestamp";i:1791875524;s:18:"\0*\0first_timestamp";i:1791789087;s:13:"\0*\0recurrence";i:86400;s:49:"\0ActionScheduler_IntervalSchedule\0start_timestamp";i:1791875524;s:53:"\0ActionScheduler_IntervalSchedule\0interval_in_seconds";i:86400;s:19:"scheduled_timestamp";i:1791875524;s:15:"first_timestamp";i:1791789087;s:10:"recurrence";i:86400;s:15:"start_timestamp";i:1791875524;s:19:"interval_in_seconds";i:86400;}', 3, 0, '0000-00-00 00:00:00', '0000-00-00 00:00:00', 0, NULL),
(278, 'wpforms_process_forms_locator_scan', 'pending', '2026-10-13 07:12:04', '2026-10-13 07:12:04', 10, '{"tasks_meta_id":1}', 'O:32:"ActionScheduler_IntervalSchedule":10:{s:22:"\0*\0scheduled_timestamp";i:1791875524;s:18:"\0*\0first_timestamp";i:1791789122;s:13:"\0*\0recurrence";i:86400;s:49:"\0ActionScheduler_IntervalSchedule\0start_timestamp";i:1791875524;s:53:"\0ActionScheduler_IntervalSchedule\0interval_in_seconds";i:86400;s:19:"scheduled_timestamp";i:1791875524;s:15:"first_timestamp";i:1791789122;s:10:"recurrence";i:86400;s:15:"start_timestamp";i:1791875524;s:19:"interval_in_seconds";i:86400;}', 4, 0, '0000-00-00 00:00:00', '0000-00-00 00:00:00', 0, NULL),
(279, 'wpforms_process_purge_spam', 'pending', '2026-10-13 07:12:04', '2026-10-13 07:12:04', 10, '{"tasks_meta_id":2}', 'O:32:"ActionScheduler_IntervalSchedule":10:{s:22:"\0*\0scheduled_timestamp";i:1791875524;s:18:"\0*\0first_timestamp";i:1791789122;s:13:"\0*\0recurrence";i:86400;s:49:"\0ActionScheduler_IntervalSchedule\0start_timestamp";i:1791875524;s:53:"\0ActionScheduler_IntervalSchedule\0interval_in_seconds";i:86400;s:19:"scheduled_timestamp";i:1791875524;s:15:"first_timestamp";i:1791789122;s:10:"recurrence";i:86400;s:15:"start_timestamp";i:1791875524;s:19:"interval_in_seconds";i:86400;}', 4, 0, '0000-00-00 00:00:00', '0000-00-00 00:00:00', 0, NULL),
(280, 'wpforms_dashboard_refresh_cache', 'complete', '2026-10-12 07:42:04', '2026-10-12 07:42:04', 10, '{"tasks_meta_id":3}', 'O:32:"ActionScheduler_IntervalSchedule":10:{s:22:"\0*\0scheduled_timestamp";i:1791790924;s:18:"\0*\0first_timestamp";i:1791789122;s:13:"\0*\0recurrence";i:1800;s:49:"\0ActionScheduler_IntervalSchedule\0start_timestamp";i:1791790924;s:53:"\0ActionScheduler_IntervalSchedule\0interval_in_seconds";i:1800;s:19:"scheduled_timestamp";i:1791790924;s:15:"first_timestamp";i:1791789122;s:10:"recurrence";i:1800;s:15:"start_timestamp";i:1791790924;s:19:"interval_in_seconds";i:1800;}', 4, 1, '2026-10-12 07:42:40', '2026-10-12 07:42:40', 25, NULL),
(281, 'wpforms_admin_addons_cache_update', 'pending', '2026-10-19 07:13:13', '2026-10-19 07:13:13', 10, '{"tasks_meta_id":5}', 'O:32:"ActionScheduler_IntervalSchedule":10:{s:22:"\0*\0scheduled_timestamp";i:1792393993;s:18:"\0*\0first_timestamp";i:1792393993;s:13:"\0*\0recurrence";i:604800;s:49:"\0ActionScheduler_IntervalSchedule\0start_timestamp";i:1792393993;s:53:"\0ActionScheduler_IntervalSchedule\0interval_in_seconds";i:604800;s:19:"scheduled_timestamp";i:1792393993;s:15:"first_timestamp";i:1792393993;s:10:"recurrence";i:604800;s:15:"start_timestamp";i:1792393993;s:19:"interval_in_seconds";i:604800;}', 4, 0, '0000-00-00 00:00:00', '0000-00-00 00:00:00', 0, NULL),
(282, 'wpforms_admin_notifications_update', 'complete', '2026-10-12 07:13:13', '2026-10-12 07:13:13', 10, '{"tasks_meta_id":6}', 'O:28:"ActionScheduler_NullSchedule":0:{}', 4, 1, '2026-10-12 07:13:15', '2026-10-12 07:13:15', 8, NULL),
(283, 'wpforms_dashboard_refresh_cache', 'complete', '2026-10-12 08:12:40', '2026-10-12 08:12:40', 10, '{"tasks_meta_id":3}', 'O:32:"ActionScheduler_IntervalSchedule":10:{s:22:"\0*\0scheduled_timestamp";i:1791792760;s:18:"\0*\0first_timestamp";i:1791789122;s:13:"\0*\0recurrence";i:1800;s:49:"\0ActionScheduler_IntervalSchedule\0start_timestamp";i:1791792760;s:53:"\0ActionScheduler_IntervalSchedule\0interval_in_seconds";i:1800;s:19:"scheduled_timestamp";i:1791792760;s:15:"first_timestamp";i:1791789122;s:10:"recurrence";i:1800;s:15:"start_timestamp";i:1791792760;s:19:"interval_in_seconds";i:1800;}', 4, 1, '2026-10-12 08:32:04', '2026-10-12 08:32:04', 30, NULL),
(284, 'wpforms_dashboard_refresh_cache', 'complete', '2026-10-12 09:02:04', '2026-10-12 09:02:04', 10, '{"tasks_meta_id":3}', 'O:32:"ActionScheduler_IntervalSchedule":10:{s:22:"\0*\0scheduled_timestamp";i:1791795724;s:18:"\0*\0first_timestamp";i:1791789122;s:13:"\0*\0recurrence";i:1800;s:49:"\0ActionScheduler_IntervalSchedule\0start_timestamp";i:1791795724;s:53:"\0ActionScheduler_IntervalSchedule\0interval_in_seconds";i:1800;s:19:"scheduled_timestamp";i:1791795724;s:15:"first_timestamp";i:1791789122;s:10:"recurrence";i:1800;s:15:"start_timestamp";i:1791795724;s:19:"interval_in_seconds";i:1800;}', 4, 1, '2026-10-12 09:02:33', '2026-10-12 09:02:33', 54, NULL),
(285, 'wpforms_dashboard_refresh_cache', 'complete', '2026-10-12 09:32:33', '2026-10-12 09:32:33', 10, '{"tasks_meta_id":3}', 'O:32:"ActionScheduler_IntervalSchedule":10:{s:22:"\0*\0scheduled_timestamp";i:1791797553;s:18:"\0*\0first_timestamp";i:1791789122;s:13:"\0*\0recurrence";i:1800;s:49:"\0ActionScheduler_IntervalSchedule\0start_timestamp";i:1791797553;s:53:"\0ActionScheduler_IntervalSchedule\0interval_in_seconds";i:1800;s:19:"scheduled_timestamp";i:1791797553;s:15:"first_timestamp";i:1791789122;s:10:"recurrence";i:1800;s:15:"start_timestamp";i:1791797553;s:19:"interval_in_seconds";i:1800;}', 4, 1, '2026-10-12 09:32:59', '2026-10-12 09:32:59', 70, NULL),
(286, 'wpforms_dashboard_refresh_cache', 'complete', '2026-10-12 10:02:59', '2026-10-12 10:02:59', 10, '{"tasks_meta_id":3}', 'O:32:"ActionScheduler_IntervalSchedule":10:{s:22:"\0*\0scheduled_timestamp";i:1791799379;s:18:"\0*\0first_timestamp";i:1791789122;s:13:"\0*\0recurrence";i:1800;s:49:"\0ActionScheduler_IntervalSchedule\0start_timestamp";i:1791799379;s:53:"\0ActionScheduler_IntervalSchedule\0interval_in_seconds";i:1800;s:19:"scheduled_timestamp";i:1791799379;s:15:"first_timestamp";i:1791789122;s:10:"recurrence";i:1800;s:15:"start_timestamp";i:1791799379;s:19:"interval_in_seconds";i:1800;}', 4, 1, '2026-10-12 10:03:47', '2026-10-12 10:03:47', 93, NULL),
(287, 'wpforms_dashboard_refresh_cache', 'complete', '2026-10-12 10:33:47', '2026-10-12 10:33:47', 10, '{"tasks_meta_id":3}', 'O:32:"ActionScheduler_IntervalSchedule":10:{s:22:"\0*\0scheduled_timestamp";i:1791801227;s:18:"\0*\0first_timestamp";i:1791789122;s:13:"\0*\0recurrence";i:1800;s:49:"\0ActionScheduler_IntervalSchedule\0start_timestamp";i:1791801227;s:53:"\0ActionScheduler_IntervalSchedule\0interval_in_seconds";i:1800;s:19:"scheduled_timestamp";i:1791801227;s:15:"first_timestamp";i:1791789122;s:10:"recurrence";i:1800;s:15:"start_timestamp";i:1791801227;s:19:"interval_in_seconds";i:1800;}', 4, 1, '2026-10-12 10:59:30', '2026-10-12 10:59:30', 115, NULL),
(288, 'wpforms_dashboard_refresh_cache', 'complete', '2026-10-12 11:29:30', '2026-10-12 11:29:30', 10, '{"tasks_meta_id":3}', 'O:32:"ActionScheduler_IntervalSchedule":10:{s:22:"\0*\0scheduled_timestamp";i:1791804570;s:18:"\0*\0first_timestamp";i:1791789122;s:13:"\0*\0recurrence";i:1800;s:49:"\0ActionScheduler_IntervalSchedule\0start_timestamp";i:1791804570;s:53:"\0ActionScheduler_IntervalSchedule\0interval_in_seconds";i:1800;s:19:"scheduled_timestamp";i:1791804570;s:15:"first_timestamp";i:1791789122;s:10:"recurrence";i:1800;s:15:"start_timestamp";i:1791804570;s:19:"interval_in_seconds";i:1800;}', 4, 1, '2026-10-12 11:29:43', '2026-10-12 11:29:43', 125, NULL),
(289, 'wpforms_dashboard_refresh_cache', 'pending', '2026-10-12 11:59:43', '2026-10-12 11:59:43', 10, '{"tasks_meta_id":3}', 'O:32:"ActionScheduler_IntervalSchedule":10:{s:22:"\0*\0scheduled_timestamp";i:1791806383;s:18:"\0*\0first_timestamp";i:1791789122;s:13:"\0*\0recurrence";i:1800;s:49:"\0ActionScheduler_IntervalSchedule\0start_timestamp";i:1791806383;s:53:"\0ActionScheduler_IntervalSchedule\0interval_in_seconds";i:1800;s:19:"scheduled_timestamp";i:1791806383;s:15:"first_timestamp";i:1791789122;s:10:"recurrence";i:1800;s:15:"start_timestamp";i:1791806383;s:19:"interval_in_seconds";i:1800;}', 4, 0, '0000-00-00 00:00:00', '0000-00-00 00:00:00', 0, NULL) ;

#
# End of data contents of table `rp_actionscheduler_actions`
# --------------------------------------------------------



#
# Delete any existing table `rp_actionscheduler_claims`
#

DROP TABLE IF EXISTS `rp_actionscheduler_claims`;


#
# Table structure of table `rp_actionscheduler_claims`
#

CREATE TABLE `rp_actionscheduler_claims` (
  `claim_id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `date_created_gmt` datetime DEFAULT '0000-00-00 00:00:00',
  PRIMARY KEY (`claim_id`),
  KEY `date_created_gmt` (`date_created_gmt`)
) ENGINE=InnoDB AUTO_INCREMENT=148 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;


#
# Data contents of table `rp_actionscheduler_claims`
#

#
# End of data contents of table `rp_actionscheduler_claims`
# --------------------------------------------------------



#
# Delete any existing table `rp_actionscheduler_groups`
#

DROP TABLE IF EXISTS `rp_actionscheduler_groups`;


#
# Table structure of table `rp_actionscheduler_groups`
#

CREATE TABLE `rp_actionscheduler_groups` (
  `group_id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `slug` varchar(255) COLLATE utf8mb4_unicode_520_ci NOT NULL,
  PRIMARY KEY (`group_id`),
  KEY `slug` (`slug`(191))
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;


#
# Data contents of table `rp_actionscheduler_groups`
#
INSERT INTO `rp_actionscheduler_groups` ( `group_id`, `slug`) VALUES
(1, 'ActionScheduler'),
(2, 'action-scheduler-migration'),
(3, 'wp_mail_smtp'),
(4, 'wpforms') ;

#
# End of data contents of table `rp_actionscheduler_groups`
# --------------------------------------------------------



#
# Delete any existing table `rp_actionscheduler_logs`
#

DROP TABLE IF EXISTS `rp_actionscheduler_logs`;


#
# Table structure of table `rp_actionscheduler_logs`
#

CREATE TABLE `rp_actionscheduler_logs` (
  `log_id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `action_id` bigint unsigned NOT NULL,
  `message` text COLLATE utf8mb4_unicode_520_ci NOT NULL,
  `log_date_gmt` datetime DEFAULT '0000-00-00 00:00:00',
  `log_date_local` datetime DEFAULT '0000-00-00 00:00:00',
  PRIMARY KEY (`log_id`),
  KEY `action_id` (`action_id`),
  KEY `log_date_gmt` (`log_date_gmt`)
) ENGINE=InnoDB AUTO_INCREMENT=52 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;


#
# Data contents of table `rp_actionscheduler_logs`
#
INSERT INTO `rp_actionscheduler_logs` ( `log_id`, `action_id`, `message`, `log_date_gmt`, `log_date_local`) VALUES
(1, 267, 'action created', '2026-10-12 07:07:13', '2026-10-12 07:07:13'),
(2, 268, 'action created', '2026-10-12 07:07:16', '2026-10-12 07:07:16'),
(3, 268, 'action started via Async Request', '2026-10-12 07:10:26', '2026-10-12 07:10:26'),
(4, 268, 'action complete via Async Request', '2026-10-12 07:10:26', '2026-10-12 07:10:26'),
(5, 269, 'action created', '2026-10-12 07:10:27', '2026-10-12 07:10:27'),
(6, 270, 'action created', '2026-10-12 07:10:27', '2026-10-12 07:10:27'),
(7, 271, 'action created', '2026-10-12 07:12:02', '2026-10-12 07:12:02'),
(8, 272, 'action created', '2026-10-12 07:12:02', '2026-10-12 07:12:02'),
(9, 273, 'action created', '2026-10-12 07:12:02', '2026-10-12 07:12:02'),
(10, 274, 'action created', '2026-10-12 07:12:02', '2026-10-12 07:12:02'),
(11, 275, 'action created', '2026-10-12 07:12:02', '2026-10-12 07:12:02'),
(12, 273, 'action started via Async Request', '2026-10-12 07:12:02', '2026-10-12 07:12:02'),
(13, 273, 'action complete via Async Request', '2026-10-12 07:12:03', '2026-10-12 07:12:03'),
(14, 276, 'action created', '2026-10-12 07:12:03', '2026-10-12 07:12:03'),
(15, 270, 'action started via Async Request', '2026-10-12 07:12:03', '2026-10-12 07:12:03'),
(16, 270, 'action complete via Async Request', '2026-10-12 07:12:04', '2026-10-12 07:12:04'),
(17, 277, 'action created', '2026-10-12 07:12:04', '2026-10-12 07:12:04'),
(18, 271, 'action started via Async Request', '2026-10-12 07:12:04', '2026-10-12 07:12:04'),
(19, 271, 'action complete via Async Request', '2026-10-12 07:12:04', '2026-10-12 07:12:04'),
(20, 278, 'action created', '2026-10-12 07:12:04', '2026-10-12 07:12:04'),
(21, 272, 'action started via Async Request', '2026-10-12 07:12:04', '2026-10-12 07:12:04'),
(22, 272, 'action complete via Async Request', '2026-10-12 07:12:04', '2026-10-12 07:12:04'),
(23, 279, 'action created', '2026-10-12 07:12:04', '2026-10-12 07:12:04'),
(24, 274, 'action started via Async Request', '2026-10-12 07:12:04', '2026-10-12 07:12:04'),
(25, 274, 'action complete via Async Request', '2026-10-12 07:12:04', '2026-10-12 07:12:04'),
(26, 280, 'action created', '2026-10-12 07:12:04', '2026-10-12 07:12:04'),
(27, 281, 'action created', '2026-10-12 07:13:13', '2026-10-12 07:13:13'),
(28, 282, 'action created', '2026-10-12 07:13:13', '2026-10-12 07:13:13'),
(29, 282, 'action started via WP Cron', '2026-10-12 07:13:14', '2026-10-12 07:13:14'),
(30, 282, 'action complete via WP Cron', '2026-10-12 07:13:15', '2026-10-12 07:13:15'),
(31, 280, 'action started via Async Request', '2026-10-12 07:42:40', '2026-10-12 07:42:40'),
(32, 280, 'action complete via Async Request', '2026-10-12 07:42:40', '2026-10-12 07:42:40'),
(33, 283, 'action created', '2026-10-12 07:42:40', '2026-10-12 07:42:40'),
(34, 283, 'action started via Async Request', '2026-10-12 08:32:04', '2026-10-12 08:32:04'),
(35, 283, 'action complete via Async Request', '2026-10-12 08:32:04', '2026-10-12 08:32:04'),
(36, 284, 'action created', '2026-10-12 08:32:04', '2026-10-12 08:32:04'),
(37, 284, 'action started via WP Cron', '2026-10-12 09:02:33', '2026-10-12 09:02:33'),
(38, 284, 'action complete via WP Cron', '2026-10-12 09:02:33', '2026-10-12 09:02:33'),
(39, 285, 'action created', '2026-10-12 09:02:33', '2026-10-12 09:02:33'),
(40, 285, 'action started via Async Request', '2026-10-12 09:32:59', '2026-10-12 09:32:59'),
(41, 285, 'action complete via Async Request', '2026-10-12 09:32:59', '2026-10-12 09:32:59'),
(42, 286, 'action created', '2026-10-12 09:32:59', '2026-10-12 09:32:59'),
(43, 286, 'action started via Async Request', '2026-10-12 10:03:47', '2026-10-12 10:03:47'),
(44, 286, 'action complete via Async Request', '2026-10-12 10:03:47', '2026-10-12 10:03:47'),
(45, 287, 'action created', '2026-10-12 10:03:47', '2026-10-12 10:03:47'),
(46, 287, 'action started via Async Request', '2026-10-12 10:59:30', '2026-10-12 10:59:30'),
(47, 287, 'action complete via Async Request', '2026-10-12 10:59:30', '2026-10-12 10:59:30'),
(48, 288, 'action created', '2026-10-12 10:59:30', '2026-10-12 10:59:30'),
(49, 288, 'action started via Async Request', '2026-10-12 11:29:43', '2026-10-12 11:29:43'),
(50, 288, 'action complete via Async Request', '2026-10-12 11:29:43', '2026-10-12 11:29:43'),
(51, 289, 'action created', '2026-10-12 11:29:43', '2026-10-12 11:29:43') ;

#
# End of data contents of table `rp_actionscheduler_logs`
# --------------------------------------------------------



#
# Delete any existing table `rp_commentmeta`
#

DROP TABLE IF EXISTS `rp_commentmeta`;


#
# Table structure of table `rp_commentmeta`
#

CREATE TABLE `rp_commentmeta` (
  `meta_id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `comment_id` bigint unsigned NOT NULL DEFAULT '0',
  `meta_key` varchar(255) COLLATE utf8mb4_unicode_520_ci DEFAULT NULL,
  `meta_value` longtext COLLATE utf8mb4_unicode_520_ci,
  PRIMARY KEY (`meta_id`),
  KEY `comment_id` (`comment_id`),
  KEY `meta_key` (`meta_key`(191))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;


#
# Data contents of table `rp_commentmeta`
#

#
# End of data contents of table `rp_commentmeta`
# --------------------------------------------------------



#
# Delete any existing table `rp_comments`
#

DROP TABLE IF EXISTS `rp_comments`;


#
# Table structure of table `rp_comments`
#

CREATE TABLE `rp_comments` (
  `comment_ID` bigint unsigned NOT NULL AUTO_INCREMENT,
  `comment_post_ID` bigint unsigned NOT NULL DEFAULT '0',
  `comment_author` tinytext COLLATE utf8mb4_unicode_520_ci NOT NULL,
  `comment_author_email` varchar(100) COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `comment_author_url` varchar(200) COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `comment_author_IP` varchar(100) COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `comment_date` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `comment_date_gmt` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `comment_content` text COLLATE utf8mb4_unicode_520_ci NOT NULL,
  `comment_karma` int NOT NULL DEFAULT '0',
  `comment_approved` varchar(20) COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '1',
  `comment_agent` varchar(255) COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `comment_type` varchar(20) COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT 'comment',
  `comment_parent` bigint unsigned NOT NULL DEFAULT '0',
  `user_id` bigint unsigned NOT NULL DEFAULT '0',
  PRIMARY KEY (`comment_ID`),
  KEY `comment_post_ID` (`comment_post_ID`),
  KEY `comment_approved_date_gmt` (`comment_approved`,`comment_date_gmt`),
  KEY `comment_date_gmt` (`comment_date_gmt`),
  KEY `comment_parent` (`comment_parent`),
  KEY `comment_author_email` (`comment_author_email`(10))
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;


#
# Data contents of table `rp_comments`
#
INSERT INTO `rp_comments` ( `comment_ID`, `comment_post_ID`, `comment_author`, `comment_author_email`, `comment_author_url`, `comment_author_IP`, `comment_date`, `comment_date_gmt`, `comment_content`, `comment_karma`, `comment_approved`, `comment_agent`, `comment_type`, `comment_parent`, `user_id`) VALUES
(1, 1, 'A WordPress Commenter', 'wapuu@wordpress.example', 'https://wordpress.org/', '', '2026-10-10 05:49:38', '2026-10-10 05:49:38', 'Hi, this is a comment.\nTo get started with moderating, editing, and deleting comments, please visit the Comments screen in the dashboard.\nCommenter avatars come from <a href="https://gravatar.com/">Gravatar</a>.', 0, '1', '', 'comment', 0, 0) ;

#
# End of data contents of table `rp_comments`
# --------------------------------------------------------



#
# Delete any existing table `rp_links`
#

DROP TABLE IF EXISTS `rp_links`;


#
# Table structure of table `rp_links`
#

CREATE TABLE `rp_links` (
  `link_id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `link_url` varchar(255) COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `link_name` varchar(255) COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `link_image` varchar(255) COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `link_target` varchar(25) COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `link_description` varchar(255) COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `link_visible` varchar(20) COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT 'Y',
  `link_owner` bigint unsigned NOT NULL DEFAULT '1',
  `link_rating` int NOT NULL DEFAULT '0',
  `link_updated` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `link_rel` varchar(255) COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `link_notes` mediumtext COLLATE utf8mb4_unicode_520_ci NOT NULL,
  `link_rss` varchar(255) COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  PRIMARY KEY (`link_id`),
  KEY `link_visible` (`link_visible`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;


#
# Data contents of table `rp_links`
#

#
# End of data contents of table `rp_links`
# --------------------------------------------------------



#
# Delete any existing table `rp_options`
#

DROP TABLE IF EXISTS `rp_options`;


#
# Table structure of table `rp_options`
#

CREATE TABLE `rp_options` (
  `option_id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `option_name` varchar(191) COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `option_value` longtext COLLATE utf8mb4_unicode_520_ci NOT NULL,
  `autoload` varchar(20) COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT 'yes',
  PRIMARY KEY (`option_id`),
  UNIQUE KEY `option_name` (`option_name`),
  KEY `autoload` (`autoload`)
) ENGINE=InnoDB AUTO_INCREMENT=574 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;


#
# Data contents of table `rp_options`
#
INSERT INTO `rp_options` ( `option_id`, `option_name`, `option_value`, `autoload`) VALUES
(1, 'cron', 'a:13:{i:1791806173;a:1:{s:26:"action_scheduler_run_queue";a:1:{s:32:"0d04ed39571b55704c122d726248bbac";a:3:{s:8:"schedule";s:12:"every_minute";s:4:"args";a:1:{i:0;s:7:"WP Cron";}s:8:"interval";i:60;}}}i:1791809378;a:1:{s:34:"wp_privacy_delete_old_export_files";a:1:{s:32:"40cd750bba9870f18aada2478b24840a";a:3:{s:8:"schedule";s:6:"hourly";s:4:"args";a:0:{}s:8:"interval";i:3600;}}}i:1791827389;a:1:{s:21:"wp_update_user_counts";a:1:{s:32:"40cd750bba9870f18aada2478b24840a";a:3:{s:8:"schedule";s:10:"twicedaily";s:4:"args";a:0:{}s:8:"interval";i:43200;}}}i:1791830977;a:1:{s:16:"wp_version_check";a:1:{s:32:"40cd750bba9870f18aada2478b24840a";a:3:{s:8:"schedule";s:10:"twicedaily";s:4:"args";a:0:{}s:8:"interval";i:43200;}}}i:1791832777;a:1:{s:17:"wp_update_plugins";a:1:{s:32:"40cd750bba9870f18aada2478b24840a";a:3:{s:8:"schedule";s:10:"twicedaily";s:4:"args";a:0:{}s:8:"interval";i:43200;}}}i:1791834577;a:1:{s:16:"wp_update_themes";a:1:{s:32:"40cd750bba9870f18aada2478b24840a";a:3:{s:8:"schedule";s:10:"twicedaily";s:4:"args";a:0:{}s:8:"interval";i:43200;}}}i:1791870578;a:2:{s:32:"recovery_mode_clean_expired_keys";a:1:{s:32:"40cd750bba9870f18aada2478b24840a";a:3:{s:8:"schedule";s:5:"daily";s:4:"args";a:0:{}s:8:"interval";i:86400;}}s:41:"wp_privacy_personal_data_cleanup_requests";a:1:{s:32:"40cd750bba9870f18aada2478b24840a";a:3:{s:8:"schedule";s:5:"daily";s:4:"args";a:0:{}s:8:"interval";i:86400;}}}i:1791870588;a:2:{s:19:"wp_scheduled_delete";a:1:{s:32:"40cd750bba9870f18aada2478b24840a";a:3:{s:8:"schedule";s:5:"daily";s:4:"args";a:0:{}s:8:"interval";i:86400;}}s:25:"delete_expired_transients";a:1:{s:32:"40cd750bba9870f18aada2478b24840a";a:3:{s:8:"schedule";s:5:"daily";s:4:"args";a:0:{}s:8:"interval";i:86400;}}}i:1791870596;a:1:{s:30:"wp_scheduled_auto_draft_delete";a:1:{s:32:"40cd750bba9870f18aada2478b24840a";a:3:{s:8:"schedule";s:5:"daily";s:4:"args";a:0:{}s:8:"interval";i:86400;}}}i:1792216379;a:1:{s:30:"wp_delete_temp_updater_backups";a:1:{s:32:"40cd750bba9870f18aada2478b24840a";a:3:{s:8:"schedule";s:6:"weekly";s:4:"args";a:0:{}s:8:"interval";i:604800;}}}i:1792302578;a:1:{s:30:"wp_site_health_scheduled_check";a:1:{s:32:"40cd750bba9870f18aada2478b24840a";a:3:{s:8:"schedule";s:6:"weekly";s:4:"args";a:0:{}s:8:"interval";i:604800;}}}i:1792368000;a:2:{s:28:"wpforms_email_summaries_cron";a:1:{s:32:"40cd750bba9870f18aada2478b24840a";a:2:{s:8:"schedule";b:0;s:4:"args";a:0:{}}}s:33:"wpforms_weekly_entries_count_cron";a:1:{s:32:"40cd750bba9870f18aada2478b24840a";a:2:{s:8:"schedule";b:0;s:4:"args";a:0:{}}}}s:7:"version";i:2;}', 'on'),
(2, 'siteurl', 'https://renewgroups.com/renewplus', 'on'),
(3, 'home', 'https://renewgroups.com/renewplus', 'on'),
(4, 'blogname', 'Renew Plus Hair and Skin Care', 'on'),
(5, 'blogdescription', '', 'on'),
(6, 'users_can_register', '0', 'on'),
(7, 'admin_email', 'dev@renewgroups.com', 'on'),
(8, 'start_of_week', '1', 'on'),
(9, 'use_balanceTags', '0', 'on'),
(10, 'use_smilies', '1', 'on'),
(11, 'require_name_email', '1', 'on'),
(12, 'comments_notify', '1', 'on'),
(13, 'posts_per_rss', '10', 'on'),
(14, 'rss_use_excerpt', '0', 'on'),
(15, 'mailserver_url', 'mail.example.com', 'on'),
(16, 'mailserver_login', 'login@example.com', 'on'),
(17, 'mailserver_pass', '', 'on'),
(18, 'mailserver_port', '110', 'on'),
(19, 'default_category', '1', 'on'),
(20, 'default_comment_status', 'open', 'on'),
(21, 'default_ping_status', 'open', 'on'),
(22, 'default_pingback_flag', '1', 'on'),
(23, 'posts_per_page', '10', 'on'),
(24, 'date_format', 'F j, Y', 'on'),
(25, 'time_format', 'g:i a', 'on'),
(26, 'links_updated_date_format', 'F j, Y g:i a', 'on'),
(27, 'comment_moderation', '0', 'on'),
(28, 'moderation_notify', '1', 'on'),
(29, 'permalink_structure', '/%year%/%monthnum%/%day%/%postname%/', 'on'),
(30, 'rewrite_rules', 'a:258:{s:11:"^wp-json/?$";s:22:"index.php?rest_route=/";s:14:"^wp-json/(.*)?";s:33:"index.php?rest_route=/$matches[1]";s:21:"^index.php/wp-json/?$";s:22:"index.php?rest_route=/";s:24:"^index.php/wp-json/(.*)?";s:33:"index.php?rest_route=/$matches[1]";s:17:"^wp-sitemap\\.xml$";s:23:"index.php?sitemap=index";s:17:"^wp-sitemap\\.xsl$";s:36:"index.php?sitemap-stylesheet=sitemap";s:23:"^wp-sitemap-index\\.xsl$";s:34:"index.php?sitemap-stylesheet=index";s:48:"^wp-sitemap-([a-z]+?)-([a-z\\d_-]+?)-(\\d+?)\\.xml$";s:75:"index.php?sitemap=$matches[1]&sitemap-subtype=$matches[2]&paged=$matches[3]";s:34:"^wp-sitemap-([a-z]+?)-(\\d+?)\\.xml$";s:47:"index.php?sitemap=$matches[1]&paged=$matches[2]";s:12:"treatment/?$";s:39:"index.php?post_type=renewplus_treatment";s:42:"treatment/feed/(feed|rdf|rss|rss2|atom)/?$";s:56:"index.php?post_type=renewplus_treatment&feed=$matches[1]";s:37:"treatment/(feed|rdf|rss|rss2|atom)/?$";s:56:"index.php?post_type=renewplus_treatment&feed=$matches[1]";s:29:"treatment/page/([0-9]{1,})/?$";s:57:"index.php?post_type=renewplus_treatment&paged=$matches[1]";s:9:"clinic/?$";s:36:"index.php?post_type=renewplus_clinic";s:39:"clinic/feed/(feed|rdf|rss|rss2|atom)/?$";s:53:"index.php?post_type=renewplus_clinic&feed=$matches[1]";s:34:"clinic/(feed|rdf|rss|rss2|atom)/?$";s:53:"index.php?post_type=renewplus_clinic&feed=$matches[1]";s:26:"clinic/page/([0-9]{1,})/?$";s:54:"index.php?post_type=renewplus_clinic&paged=$matches[1]";s:9:"result/?$";s:36:"index.php?post_type=renewplus_result";s:39:"result/feed/(feed|rdf|rss|rss2|atom)/?$";s:53:"index.php?post_type=renewplus_result&feed=$matches[1]";s:34:"result/(feed|rdf|rss|rss2|atom)/?$";s:53:"index.php?post_type=renewplus_result&feed=$matches[1]";s:26:"result/page/([0-9]{1,})/?$";s:54:"index.php?post_type=renewplus_result&paged=$matches[1]";s:8:"slide/?$";s:35:"index.php?post_type=renewplus_slide";s:38:"slide/feed/(feed|rdf|rss|rss2|atom)/?$";s:52:"index.php?post_type=renewplus_slide&feed=$matches[1]";s:33:"slide/(feed|rdf|rss|rss2|atom)/?$";s:52:"index.php?post_type=renewplus_slide&feed=$matches[1]";s:25:"slide/page/([0-9]{1,})/?$";s:53:"index.php?post_type=renewplus_slide&paged=$matches[1]";s:8:"award/?$";s:35:"index.php?post_type=renewplus_award";s:38:"award/feed/(feed|rdf|rss|rss2|atom)/?$";s:52:"index.php?post_type=renewplus_award&feed=$matches[1]";s:33:"award/(feed|rdf|rss|rss2|atom)/?$";s:52:"index.php?post_type=renewplus_award&feed=$matches[1]";s:25:"award/page/([0-9]{1,})/?$";s:53:"index.php?post_type=renewplus_award&paged=$matches[1]";s:47:"category/(.+?)/feed/(feed|rdf|rss|rss2|atom)/?$";s:52:"index.php?category_name=$matches[1]&feed=$matches[2]";s:42:"category/(.+?)/(feed|rdf|rss|rss2|atom)/?$";s:52:"index.php?category_name=$matches[1]&feed=$matches[2]";s:23:"category/(.+?)/embed/?$";s:46:"index.php?category_name=$matches[1]&embed=true";s:35:"category/(.+?)/page/?([0-9]{1,})/?$";s:53:"index.php?category_name=$matches[1]&paged=$matches[2]";s:17:"category/(.+?)/?$";s:35:"index.php?category_name=$matches[1]";s:44:"tag/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$";s:42:"index.php?tag=$matches[1]&feed=$matches[2]";s:39:"tag/([^/]+)/(feed|rdf|rss|rss2|atom)/?$";s:42:"index.php?tag=$matches[1]&feed=$matches[2]";s:20:"tag/([^/]+)/embed/?$";s:36:"index.php?tag=$matches[1]&embed=true";s:32:"tag/([^/]+)/page/?([0-9]{1,})/?$";s:43:"index.php?tag=$matches[1]&paged=$matches[2]";s:14:"tag/([^/]+)/?$";s:25:"index.php?tag=$matches[1]";s:45:"type/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$";s:50:"index.php?post_format=$matches[1]&feed=$matches[2]";s:40:"type/([^/]+)/(feed|rdf|rss|rss2|atom)/?$";s:50:"index.php?post_format=$matches[1]&feed=$matches[2]";s:21:"type/([^/]+)/embed/?$";s:44:"index.php?post_format=$matches[1]&embed=true";s:33:"type/([^/]+)/page/?([0-9]{1,})/?$";s:51:"index.php?post_format=$matches[1]&paged=$matches[2]";s:15:"type/([^/]+)/?$";s:33:"index.php?post_format=$matches[1]";s:37:"treatment/[^/]+/attachment/([^/]+)/?$";s:32:"index.php?attachment=$matches[1]";s:47:"treatment/[^/]+/attachment/([^/]+)/trackback/?$";s:37:"index.php?attachment=$matches[1]&tb=1";s:67:"treatment/[^/]+/attachment/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$";s:49:"index.php?attachment=$matches[1]&feed=$matches[2]";s:62:"treatment/[^/]+/attachment/([^/]+)/(feed|rdf|rss|rss2|atom)/?$";s:49:"index.php?attachment=$matches[1]&feed=$matches[2]";s:62:"treatment/[^/]+/attachment/([^/]+)/comment-page-([0-9]{1,})/?$";s:50:"index.php?attachment=$matches[1]&cpage=$matches[2]";s:43:"treatment/[^/]+/attachment/([^/]+)/embed/?$";s:43:"index.php?attachment=$matches[1]&embed=true";s:26:"treatment/([^/]+)/embed/?$";s:52:"index.php?renewplus_treatment=$matches[1]&embed=true";s:30:"treatment/([^/]+)/trackback/?$";s:46:"index.php?renewplus_treatment=$matches[1]&tb=1";s:50:"treatment/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$";s:58:"index.php?renewplus_treatment=$matches[1]&feed=$matches[2]";s:45:"treatment/([^/]+)/(feed|rdf|rss|rss2|atom)/?$";s:58:"index.php?renewplus_treatment=$matches[1]&feed=$matches[2]";s:38:"treatment/([^/]+)/page/?([0-9]{1,})/?$";s:59:"index.php?renewplus_treatment=$matches[1]&paged=$matches[2]";s:45:"treatment/([^/]+)/comment-page-([0-9]{1,})/?$";s:59:"index.php?renewplus_treatment=$matches[1]&cpage=$matches[2]";s:34:"treatment/([^/]+)(?:/([0-9]+))?/?$";s:58:"index.php?renewplus_treatment=$matches[1]&page=$matches[2]";s:26:"treatment/[^/]+/([^/]+)/?$";s:32:"index.php?attachment=$matches[1]";s:36:"treatment/[^/]+/([^/]+)/trackback/?$";s:37:"index.php?attachment=$matches[1]&tb=1";s:56:"treatment/[^/]+/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$";s:49:"index.php?attachment=$matches[1]&feed=$matches[2]";s:51:"treatment/[^/]+/([^/]+)/(feed|rdf|rss|rss2|atom)/?$";s:49:"index.php?attachment=$matches[1]&feed=$matches[2]";s:51:"treatment/[^/]+/([^/]+)/comment-page-([0-9]{1,})/?$";s:50:"index.php?attachment=$matches[1]&cpage=$matches[2]";s:32:"treatment/[^/]+/([^/]+)/embed/?$";s:43:"index.php?attachment=$matches[1]&embed=true";s:34:"clinic/[^/]+/attachment/([^/]+)/?$";s:32:"index.php?attachment=$matches[1]";s:44:"clinic/[^/]+/attachment/([^/]+)/trackback/?$";s:37:"index.php?attachment=$matches[1]&tb=1";s:64:"clinic/[^/]+/attachment/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$";s:49:"index.php?attachment=$matches[1]&feed=$matches[2]";s:59:"clinic/[^/]+/attachment/([^/]+)/(feed|rdf|rss|rss2|atom)/?$";s:49:"index.php?attachment=$matches[1]&feed=$matches[2]";s:59:"clinic/[^/]+/attachment/([^/]+)/comment-page-([0-9]{1,})/?$";s:50:"index.php?attachment=$matches[1]&cpage=$matches[2]";s:40:"clinic/[^/]+/attachment/([^/]+)/embed/?$";s:43:"index.php?attachment=$matches[1]&embed=true";s:23:"clinic/([^/]+)/embed/?$";s:49:"index.php?renewplus_clinic=$matches[1]&embed=true";s:27:"clinic/([^/]+)/trackback/?$";s:43:"index.php?renewplus_clinic=$matches[1]&tb=1";s:47:"clinic/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$";s:55:"index.php?renewplus_clinic=$matches[1]&feed=$matches[2]";s:42:"clinic/([^/]+)/(feed|rdf|rss|rss2|atom)/?$";s:55:"index.php?renewplus_clinic=$matches[1]&feed=$matches[2]";s:35:"clinic/([^/]+)/page/?([0-9]{1,})/?$";s:56:"index.php?renewplus_clinic=$matches[1]&paged=$matches[2]";s:42:"clinic/([^/]+)/comment-page-([0-9]{1,})/?$";s:56:"index.php?renewplus_clinic=$matches[1]&cpage=$matches[2]";s:31:"clinic/([^/]+)(?:/([0-9]+))?/?$";s:55:"index.php?renewplus_clinic=$matches[1]&page=$matches[2]";s:23:"clinic/[^/]+/([^/]+)/?$";s:32:"index.php?attachment=$matches[1]";s:33:"clinic/[^/]+/([^/]+)/trackback/?$";s:37:"index.php?attachment=$matches[1]&tb=1";s:53:"clinic/[^/]+/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$";s:49:"index.php?attachment=$matches[1]&feed=$matches[2]";s:48:"clinic/[^/]+/([^/]+)/(feed|rdf|rss|rss2|atom)/?$";s:49:"index.php?attachment=$matches[1]&feed=$matches[2]";s:48:"clinic/[^/]+/([^/]+)/comment-page-([0-9]{1,})/?$";s:50:"index.php?attachment=$matches[1]&cpage=$matches[2]";s:29:"clinic/[^/]+/([^/]+)/embed/?$";s:43:"index.php?attachment=$matches[1]&embed=true";s:34:"result/[^/]+/attachment/([^/]+)/?$";s:32:"index.php?attachment=$matches[1]";s:44:"result/[^/]+/attachment/([^/]+)/trackback/?$";s:37:"index.php?attachment=$matches[1]&tb=1";s:64:"result/[^/]+/attachment/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$";s:49:"index.php?attachment=$matches[1]&feed=$matches[2]";s:59:"result/[^/]+/attachment/([^/]+)/(feed|rdf|rss|rss2|atom)/?$";s:49:"index.php?attachment=$matches[1]&feed=$matches[2]";s:59:"result/[^/]+/attachment/([^/]+)/comment-page-([0-9]{1,})/?$";s:50:"index.php?attachment=$matches[1]&cpage=$matches[2]";s:40:"result/[^/]+/attachment/([^/]+)/embed/?$";s:43:"index.php?attachment=$matches[1]&embed=true";s:23:"result/([^/]+)/embed/?$";s:49:"index.php?renewplus_result=$matches[1]&embed=true";s:27:"result/([^/]+)/trackback/?$";s:43:"index.php?renewplus_result=$matches[1]&tb=1";s:47:"result/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$";s:55:"index.php?renewplus_result=$matches[1]&feed=$matches[2]";s:42:"result/([^/]+)/(feed|rdf|rss|rss2|atom)/?$";s:55:"index.php?renewplus_result=$matches[1]&feed=$matches[2]";s:35:"result/([^/]+)/page/?([0-9]{1,})/?$";s:56:"index.php?renewplus_result=$matches[1]&paged=$matches[2]";s:42:"result/([^/]+)/comment-page-([0-9]{1,})/?$";s:56:"index.php?renewplus_result=$matches[1]&cpage=$matches[2]";s:31:"result/([^/]+)(?:/([0-9]+))?/?$";s:55:"index.php?renewplus_result=$matches[1]&page=$matches[2]";s:23:"result/[^/]+/([^/]+)/?$";s:32:"index.php?attachment=$matches[1]";s:33:"result/[^/]+/([^/]+)/trackback/?$";s:37:"index.php?attachment=$matches[1]&tb=1";s:53:"result/[^/]+/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$";s:49:"index.php?attachment=$matches[1]&feed=$matches[2]";s:48:"result/[^/]+/([^/]+)/(feed|rdf|rss|rss2|atom)/?$";s:49:"index.php?attachment=$matches[1]&feed=$matches[2]";s:48:"result/[^/]+/([^/]+)/comment-page-([0-9]{1,})/?$";s:50:"index.php?attachment=$matches[1]&cpage=$matches[2]";s:29:"result/[^/]+/([^/]+)/embed/?$";s:43:"index.php?attachment=$matches[1]&embed=true";s:33:"slide/[^/]+/attachment/([^/]+)/?$";s:32:"index.php?attachment=$matches[1]";s:43:"slide/[^/]+/attachment/([^/]+)/trackback/?$";s:37:"index.php?attachment=$matches[1]&tb=1";s:63:"slide/[^/]+/attachment/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$";s:49:"index.php?attachment=$matches[1]&feed=$matches[2]";s:58:"slide/[^/]+/attachment/([^/]+)/(feed|rdf|rss|rss2|atom)/?$";s:49:"index.php?attachment=$matches[1]&feed=$matches[2]";s:58:"slide/[^/]+/attachment/([^/]+)/comment-page-([0-9]{1,})/?$";s:50:"index.php?attachment=$matches[1]&cpage=$matches[2]";s:39:"slide/[^/]+/attachment/([^/]+)/embed/?$";s:43:"index.php?attachment=$matches[1]&embed=true";s:22:"slide/([^/]+)/embed/?$";s:48:"index.php?renewplus_slide=$matches[1]&embed=true";s:26:"slide/([^/]+)/trackback/?$";s:42:"index.php?renewplus_slide=$matches[1]&tb=1";s:46:"slide/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$";s:54:"index.php?renewplus_slide=$matches[1]&feed=$matches[2]";s:41:"slide/([^/]+)/(feed|rdf|rss|rss2|atom)/?$";s:54:"index.php?renewplus_slide=$matches[1]&feed=$matches[2]";s:34:"slide/([^/]+)/page/?([0-9]{1,})/?$";s:55:"index.php?renewplus_slide=$matches[1]&paged=$matches[2]";s:41:"slide/([^/]+)/comment-page-([0-9]{1,})/?$";s:55:"index.php?renewplus_slide=$matches[1]&cpage=$matches[2]";s:30:"slide/([^/]+)(?:/([0-9]+))?/?$";s:54:"index.php?renewplus_slide=$matches[1]&page=$matches[2]";s:22:"slide/[^/]+/([^/]+)/?$";s:32:"index.php?attachment=$matches[1]";s:32:"slide/[^/]+/([^/]+)/trackback/?$";s:37:"index.php?attachment=$matches[1]&tb=1";s:52:"slide/[^/]+/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$";s:49:"index.php?attachment=$matches[1]&feed=$matches[2]";s:47:"slide/[^/]+/([^/]+)/(feed|rdf|rss|rss2|atom)/?$";s:49:"index.php?attachment=$matches[1]&feed=$matches[2]";s:47:"slide/[^/]+/([^/]+)/comment-page-([0-9]{1,})/?$";s:50:"index.php?attachment=$matches[1]&cpage=$matches[2]";s:28:"slide/[^/]+/([^/]+)/embed/?$";s:43:"index.php?attachment=$matches[1]&embed=true";s:33:"award/[^/]+/attachment/([^/]+)/?$";s:32:"index.php?attachment=$matches[1]";s:43:"award/[^/]+/attachment/([^/]+)/trackback/?$";s:37:"index.php?attachment=$matches[1]&tb=1";s:63:"award/[^/]+/attachment/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$";s:49:"index.php?attachment=$matches[1]&feed=$matches[2]";s:58:"award/[^/]+/attachment/([^/]+)/(feed|rdf|rss|rss2|atom)/?$";s:49:"index.php?attachment=$matches[1]&feed=$matches[2]";s:58:"award/[^/]+/attachment/([^/]+)/comment-page-([0-9]{1,})/?$";s:50:"index.php?attachment=$matches[1]&cpage=$matches[2]";s:39:"award/[^/]+/attachment/([^/]+)/embed/?$";s:43:"index.php?attachment=$matches[1]&embed=true";s:22:"award/([^/]+)/embed/?$";s:48:"index.php?renewplus_award=$matches[1]&embed=true";s:26:"award/([^/]+)/trackback/?$";s:42:"index.php?renewplus_award=$matches[1]&tb=1";s:46:"award/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$";s:54:"index.php?renewplus_award=$matches[1]&feed=$matches[2]";s:41:"award/([^/]+)/(feed|rdf|rss|rss2|atom)/?$";s:54:"index.php?renewplus_award=$matches[1]&feed=$matches[2]";s:34:"award/([^/]+)/page/?([0-9]{1,})/?$";s:55:"index.php?renewplus_award=$matches[1]&paged=$matches[2]";s:41:"award/([^/]+)/comment-page-([0-9]{1,})/?$";s:55:"index.php?renewplus_award=$matches[1]&cpage=$matches[2]";s:30:"award/([^/]+)(?:/([0-9]+))?/?$";s:54:"index.php?renewplus_award=$matches[1]&page=$matches[2]";s:22:"award/[^/]+/([^/]+)/?$";s:32:"index.php?attachment=$matches[1]";s:32:"award/[^/]+/([^/]+)/trackback/?$";s:37:"index.php?attachment=$matches[1]&tb=1";s:52:"award/[^/]+/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$";s:49:"index.php?attachment=$matches[1]&feed=$matches[2]";s:47:"award/[^/]+/([^/]+)/(feed|rdf|rss|rss2|atom)/?$";s:49:"index.php?attachment=$matches[1]&feed=$matches[2]";s:47:"award/[^/]+/([^/]+)/comment-page-([0-9]{1,})/?$";s:50:"index.php?attachment=$matches[1]&cpage=$matches[2]";s:28:"award/[^/]+/([^/]+)/embed/?$";s:43:"index.php?attachment=$matches[1]&embed=true";s:40:"gallery-item/[^/]+/attachment/([^/]+)/?$";s:32:"index.php?attachment=$matches[1]";s:50:"gallery-item/[^/]+/attachment/([^/]+)/trackback/?$";s:37:"index.php?attachment=$matches[1]&tb=1";s:70:"gallery-item/[^/]+/attachment/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$";s:49:"index.php?attachment=$matches[1]&feed=$matches[2]";s:65:"gallery-item/[^/]+/attachment/([^/]+)/(feed|rdf|rss|rss2|atom)/?$";s:49:"index.php?attachment=$matches[1]&feed=$matches[2]";s:65:"gallery-item/[^/]+/attachment/([^/]+)/comment-page-([0-9]{1,})/?$";s:50:"index.php?attachment=$matches[1]&cpage=$matches[2]";s:46:"gallery-item/[^/]+/attachment/([^/]+)/embed/?$";s:43:"index.php?attachment=$matches[1]&embed=true";s:29:"gallery-item/([^/]+)/embed/?$";s:50:"index.php?renewplus_gallery=$matches[1]&embed=true";s:33:"gallery-item/([^/]+)/trackback/?$";s:44:"index.php?renewplus_gallery=$matches[1]&tb=1";s:41:"gallery-item/([^/]+)/page/?([0-9]{1,})/?$";s:57:"index.php?renewplus_gallery=$matches[1]&paged=$matches[2]";s:48:"gallery-item/([^/]+)/comment-page-([0-9]{1,})/?$";s:57:"index.php?renewplus_gallery=$matches[1]&cpage=$matches[2]";s:37:"gallery-item/([^/]+)(?:/([0-9]+))?/?$";s:56:"index.php?renewplus_gallery=$matches[1]&page=$matches[2]";s:29:"gallery-item/[^/]+/([^/]+)/?$";s:32:"index.php?attachment=$matches[1]";s:39:"gallery-item/[^/]+/([^/]+)/trackback/?$";s:37:"index.php?attachment=$matches[1]&tb=1";s:59:"gallery-item/[^/]+/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$";s:49:"index.php?attachment=$matches[1]&feed=$matches[2]";s:54:"gallery-item/[^/]+/([^/]+)/(feed|rdf|rss|rss2|atom)/?$";s:49:"index.php?attachment=$matches[1]&feed=$matches[2]";s:54:"gallery-item/[^/]+/([^/]+)/comment-page-([0-9]{1,})/?$";s:50:"index.php?attachment=$matches[1]&cpage=$matches[2]";s:35:"gallery-item/[^/]+/([^/]+)/embed/?$";s:43:"index.php?attachment=$matches[1]&embed=true";s:35:"enquiry/[^/]+/attachment/([^/]+)/?$";s:32:"index.php?attachment=$matches[1]";s:45:"enquiry/[^/]+/attachment/([^/]+)/trackback/?$";s:37:"index.php?attachment=$matches[1]&tb=1";s:65:"enquiry/[^/]+/attachment/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$";s:49:"index.php?attachment=$matches[1]&feed=$matches[2]";s:60:"enquiry/[^/]+/attachment/([^/]+)/(feed|rdf|rss|rss2|atom)/?$";s:49:"index.php?attachment=$matches[1]&feed=$matches[2]";s:60:"enquiry/[^/]+/attachment/([^/]+)/comment-page-([0-9]{1,})/?$";s:50:"index.php?attachment=$matches[1]&cpage=$matches[2]";s:41:"enquiry/[^/]+/attachment/([^/]+)/embed/?$";s:43:"index.php?attachment=$matches[1]&embed=true";s:24:"enquiry/([^/]+)/embed/?$";s:50:"index.php?renewplus_enquiry=$matches[1]&embed=true";s:28:"enquiry/([^/]+)/trackback/?$";s:44:"index.php?renewplus_enquiry=$matches[1]&tb=1";s:36:"enquiry/([^/]+)/page/?([0-9]{1,})/?$";s:57:"index.php?renewplus_enquiry=$matches[1]&paged=$matches[2]";s:43:"enquiry/([^/]+)/comment-page-([0-9]{1,})/?$";s:57:"index.php?renewplus_enquiry=$matches[1]&cpage=$matches[2]";s:32:"enquiry/([^/]+)(?:/([0-9]+))?/?$";s:56:"index.php?renewplus_enquiry=$matches[1]&page=$matches[2]";s:24:"enquiry/[^/]+/([^/]+)/?$";s:32:"index.php?attachment=$matches[1]";s:34:"enquiry/[^/]+/([^/]+)/trackback/?$";s:37:"index.php?attachment=$matches[1]&tb=1";s:54:"enquiry/[^/]+/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$";s:49:"index.php?attachment=$matches[1]&feed=$matches[2]";s:49:"enquiry/[^/]+/([^/]+)/(feed|rdf|rss|rss2|atom)/?$";s:49:"index.php?attachment=$matches[1]&feed=$matches[2]";s:49:"enquiry/[^/]+/([^/]+)/comment-page-([0-9]{1,})/?$";s:50:"index.php?attachment=$matches[1]&cpage=$matches[2]";s:30:"enquiry/[^/]+/([^/]+)/embed/?$";s:43:"index.php?attachment=$matches[1]&embed=true";s:59:"treatment-category/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$";s:67:"index.php?renewplus_treatment_category=$matches[1]&feed=$matches[2]";s:54:"treatment-category/([^/]+)/(feed|rdf|rss|rss2|atom)/?$";s:67:"index.php?renewplus_treatment_category=$matches[1]&feed=$matches[2]";s:35:"treatment-category/([^/]+)/embed/?$";s:61:"index.php?renewplus_treatment_category=$matches[1]&embed=true";s:47:"treatment-category/([^/]+)/page/?([0-9]{1,})/?$";s:68:"index.php?renewplus_treatment_category=$matches[1]&paged=$matches[2]";s:29:"treatment-category/([^/]+)/?$";s:50:"index.php?renewplus_treatment_category=$matches[1]";s:57:"gallery-category/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$";s:65:"index.php?renewplus_gallery_category=$matches[1]&feed=$matches[2]";s:52:"gallery-category/([^/]+)/(feed|rdf|rss|rss2|atom)/?$";s:65:"index.php?renewplus_gallery_category=$matches[1]&feed=$matches[2]";s:33:"gallery-category/([^/]+)/embed/?$";s:59:"index.php?renewplus_gallery_category=$matches[1]&embed=true";s:45:"gallery-category/([^/]+)/page/?([0-9]{1,})/?$";s:66:"index.php?renewplus_gallery_category=$matches[1]&paged=$matches[2]";s:27:"gallery-category/([^/]+)/?$";s:48:"index.php?renewplus_gallery_category=$matches[1]";s:56:"result-category/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$";s:64:"index.php?renewplus_result_category=$matches[1]&feed=$matches[2]";s:51:"result-category/([^/]+)/(feed|rdf|rss|rss2|atom)/?$";s:64:"index.php?renewplus_result_category=$matches[1]&feed=$matches[2]";s:32:"result-category/([^/]+)/embed/?$";s:58:"index.php?renewplus_result_category=$matches[1]&embed=true";s:44:"result-category/([^/]+)/page/?([0-9]{1,})/?$";s:65:"index.php?renewplus_result_category=$matches[1]&paged=$matches[2]";s:26:"result-category/([^/]+)/?$";s:47:"index.php?renewplus_result_category=$matches[1]";s:48:".*wp-(atom|rdf|rss|rss2|feed|commentsrss2)\\.php$";s:18:"index.php?feed=old";s:20:".*wp-app\\.php(/.*)?$";s:19:"index.php?error=403";s:18:".*wp-register.php$";s:23:"index.php?register=true";s:32:"feed/(feed|rdf|rss|rss2|atom)/?$";s:27:"index.php?&feed=$matches[1]";s:27:"(feed|rdf|rss|rss2|atom)/?$";s:27:"index.php?&feed=$matches[1]";s:8:"embed/?$";s:21:"index.php?&embed=true";s:20:"page/?([0-9]{1,})/?$";s:28:"index.php?&paged=$matches[1]";s:41:"comments/feed/(feed|rdf|rss|rss2|atom)/?$";s:42:"index.php?&feed=$matches[1]&withcomments=1";s:36:"comments/(feed|rdf|rss|rss2|atom)/?$";s:42:"index.php?&feed=$matches[1]&withcomments=1";s:17:"comments/embed/?$";s:21:"index.php?&embed=true";s:44:"search/(.+)/feed/(feed|rdf|rss|rss2|atom)/?$";s:40:"index.php?s=$matches[1]&feed=$matches[2]";s:39:"search/(.+)/(feed|rdf|rss|rss2|atom)/?$";s:40:"index.php?s=$matches[1]&feed=$matches[2]";s:20:"search/(.+)/embed/?$";s:34:"index.php?s=$matches[1]&embed=true";s:32:"search/(.+)/page/?([0-9]{1,})/?$";s:41:"index.php?s=$matches[1]&paged=$matches[2]";s:14:"search/(.+)/?$";s:23:"index.php?s=$matches[1]";s:47:"author/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$";s:50:"index.php?author_name=$matches[1]&feed=$matches[2]";s:42:"author/([^/]+)/(feed|rdf|rss|rss2|atom)/?$";s:50:"index.php?author_name=$matches[1]&feed=$matches[2]";s:23:"author/([^/]+)/embed/?$";s:44:"index.php?author_name=$matches[1]&embed=true";s:35:"author/([^/]+)/page/?([0-9]{1,})/?$";s:51:"index.php?author_name=$matches[1]&paged=$matches[2]";s:17:"author/([^/]+)/?$";s:33:"index.php?author_name=$matches[1]";s:69:"([0-9]{4})/([0-9]{1,2})/([0-9]{1,2})/feed/(feed|rdf|rss|rss2|atom)/?$";s:80:"index.php?year=$matches[1]&monthnum=$matches[2]&day=$matches[3]&feed=$matches[4]";s:64:"([0-9]{4})/([0-9]{1,2})/([0-9]{1,2})/(feed|rdf|rss|rss2|atom)/?$";s:80:"index.php?year=$matches[1]&monthnum=$matches[2]&day=$matches[3]&feed=$matches[4]";s:45:"([0-9]{4})/([0-9]{1,2})/([0-9]{1,2})/embed/?$";s:74:"index.php?year=$matches[1]&monthnum=$matches[2]&day=$matches[3]&embed=true";s:57:"([0-9]{4})/([0-9]{1,2})/([0-9]{1,2})/page/?([0-9]{1,})/?$";s:81:"index.php?year=$matches[1]&monthnum=$matches[2]&day=$matches[3]&paged=$matches[4]";s:39:"([0-9]{4})/([0-9]{1,2})/([0-9]{1,2})/?$";s:63:"index.php?year=$matches[1]&monthnum=$matches[2]&day=$matches[3]";s:56:"([0-9]{4})/([0-9]{1,2})/feed/(feed|rdf|rss|rss2|atom)/?$";s:64:"index.php?year=$matches[1]&monthnum=$matches[2]&feed=$matches[3]";s:51:"([0-9]{4})/([0-9]{1,2})/(feed|rdf|rss|rss2|atom)/?$";s:64:"index.php?year=$matches[1]&monthnum=$matches[2]&feed=$matches[3]";s:32:"([0-9]{4})/([0-9]{1,2})/embed/?$";s:58:"index.php?year=$matches[1]&monthnum=$matches[2]&embed=true";s:44:"([0-9]{4})/([0-9]{1,2})/page/?([0-9]{1,})/?$";s:65:"index.php?year=$matches[1]&monthnum=$matches[2]&paged=$matches[3]";s:26:"([0-9]{4})/([0-9]{1,2})/?$";s:47:"index.php?year=$matches[1]&monthnum=$matches[2]";s:43:"([0-9]{4})/feed/(feed|rdf|rss|rss2|atom)/?$";s:43:"index.php?year=$matches[1]&feed=$matches[2]";s:38:"([0-9]{4})/(feed|rdf|rss|rss2|atom)/?$";s:43:"index.php?year=$matches[1]&feed=$matches[2]";s:19:"([0-9]{4})/embed/?$";s:37:"index.php?year=$matches[1]&embed=true";s:31:"([0-9]{4})/page/?([0-9]{1,})/?$";s:44:"index.php?year=$matches[1]&paged=$matches[2]";s:13:"([0-9]{4})/?$";s:26:"index.php?year=$matches[1]";s:58:"[0-9]{4}/[0-9]{1,2}/[0-9]{1,2}/[^/]+/attachment/([^/]+)/?$";s:32:"index.php?attachment=$matches[1]";s:68:"[0-9]{4}/[0-9]{1,2}/[0-9]{1,2}/[^/]+/attachment/([^/]+)/trackback/?$";s:37:"index.php?attachment=$matches[1]&tb=1";s:88:"[0-9]{4}/[0-9]{1,2}/[0-9]{1,2}/[^/]+/attachment/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$";s:49:"index.php?attachment=$matches[1]&feed=$matches[2]";s:83:"[0-9]{4}/[0-9]{1,2}/[0-9]{1,2}/[^/]+/attachment/([^/]+)/(feed|rdf|rss|rss2|atom)/?$";s:49:"index.php?attachment=$matches[1]&feed=$matches[2]";s:83:"[0-9]{4}/[0-9]{1,2}/[0-9]{1,2}/[^/]+/attachment/([^/]+)/comment-page-([0-9]{1,})/?$";s:50:"index.php?attachment=$matches[1]&cpage=$matches[2]";s:64:"[0-9]{4}/[0-9]{1,2}/[0-9]{1,2}/[^/]+/attachment/([^/]+)/embed/?$";s:43:"index.php?attachment=$matches[1]&embed=true";s:53:"([0-9]{4})/([0-9]{1,2})/([0-9]{1,2})/([^/]+)/embed/?$";s:91:"index.php?year=$matches[1]&monthnum=$matches[2]&day=$matches[3]&name=$matches[4]&embed=true";s:57:"([0-9]{4})/([0-9]{1,2})/([0-9]{1,2})/([^/]+)/trackback/?$";s:85:"index.php?year=$matches[1]&monthnum=$matches[2]&day=$matches[3]&name=$matches[4]&tb=1";s:77:"([0-9]{4})/([0-9]{1,2})/([0-9]{1,2})/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$";s:97:"index.php?year=$matches[1]&monthnum=$matches[2]&day=$matches[3]&name=$matches[4]&feed=$matches[5]";s:72:"([0-9]{4})/([0-9]{1,2})/([0-9]{1,2})/([^/]+)/(feed|rdf|rss|rss2|atom)/?$";s:97:"index.php?year=$matches[1]&monthnum=$matches[2]&day=$matches[3]&name=$matches[4]&feed=$matches[5]";s:65:"([0-9]{4})/([0-9]{1,2})/([0-9]{1,2})/([^/]+)/page/?([0-9]{1,})/?$";s:98:"index.php?year=$matches[1]&monthnum=$matches[2]&day=$matches[3]&name=$matches[4]&paged=$matches[5]";s:72:"([0-9]{4})/([0-9]{1,2})/([0-9]{1,2})/([^/]+)/comment-page-([0-9]{1,})/?$";s:98:"index.php?year=$matches[1]&monthnum=$matches[2]&day=$matches[3]&name=$matches[4]&cpage=$matches[5]";s:61:"([0-9]{4})/([0-9]{1,2})/([0-9]{1,2})/([^/]+)(?:/([0-9]+))?/?$";s:97:"index.php?year=$matches[1]&monthnum=$matches[2]&day=$matches[3]&name=$matches[4]&page=$matches[5]";s:47:"[0-9]{4}/[0-9]{1,2}/[0-9]{1,2}/[^/]+/([^/]+)/?$";s:32:"index.php?attachment=$matches[1]";s:57:"[0-9]{4}/[0-9]{1,2}/[0-9]{1,2}/[^/]+/([^/]+)/trackback/?$";s:37:"index.php?attachment=$matches[1]&tb=1";s:77:"[0-9]{4}/[0-9]{1,2}/[0-9]{1,2}/[^/]+/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$";s:49:"index.php?attachment=$matches[1]&feed=$matches[2]";s:72:"[0-9]{4}/[0-9]{1,2}/[0-9]{1,2}/[^/]+/([^/]+)/(feed|rdf|rss|rss2|atom)/?$";s:49:"index.php?attachment=$matches[1]&feed=$matches[2]";s:72:"[0-9]{4}/[0-9]{1,2}/[0-9]{1,2}/[^/]+/([^/]+)/comment-page-([0-9]{1,})/?$";s:50:"index.php?attachment=$matches[1]&cpage=$matches[2]";s:53:"[0-9]{4}/[0-9]{1,2}/[0-9]{1,2}/[^/]+/([^/]+)/embed/?$";s:43:"index.php?attachment=$matches[1]&embed=true";s:64:"([0-9]{4})/([0-9]{1,2})/([0-9]{1,2})/comment-page-([0-9]{1,})/?$";s:81:"index.php?year=$matches[1]&monthnum=$matches[2]&day=$matches[3]&cpage=$matches[4]";s:51:"([0-9]{4})/([0-9]{1,2})/comment-page-([0-9]{1,})/?$";s:65:"index.php?year=$matches[1]&monthnum=$matches[2]&cpage=$matches[3]";s:38:"([0-9]{4})/comment-page-([0-9]{1,})/?$";s:44:"index.php?year=$matches[1]&cpage=$matches[2]";s:27:".?.+?/attachment/([^/]+)/?$";s:32:"index.php?attachment=$matches[1]";s:37:".?.+?/attachment/([^/]+)/trackback/?$";s:37:"index.php?attachment=$matches[1]&tb=1";s:57:".?.+?/attachment/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$";s:49:"index.php?attachment=$matches[1]&feed=$matches[2]";s:52:".?.+?/attachment/([^/]+)/(feed|rdf|rss|rss2|atom)/?$";s:49:"index.php?attachment=$matches[1]&feed=$matches[2]";s:52:".?.+?/attachment/([^/]+)/comment-page-([0-9]{1,})/?$";s:50:"index.php?attachment=$matches[1]&cpage=$matches[2]";s:33:".?.+?/attachment/([^/]+)/embed/?$";s:43:"index.php?attachment=$matches[1]&embed=true";s:16:"(.?.+?)/embed/?$";s:41:"index.php?pagename=$matches[1]&embed=true";s:20:"(.?.+?)/trackback/?$";s:35:"index.php?pagename=$matches[1]&tb=1";s:40:"(.?.+?)/feed/(feed|rdf|rss|rss2|atom)/?$";s:47:"index.php?pagename=$matches[1]&feed=$matches[2]";s:35:"(.?.+?)/(feed|rdf|rss|rss2|atom)/?$";s:47:"index.php?pagename=$matches[1]&feed=$matches[2]";s:28:"(.?.+?)/page/?([0-9]{1,})/?$";s:48:"index.php?pagename=$matches[1]&paged=$matches[2]";s:35:"(.?.+?)/comment-page-([0-9]{1,})/?$";s:48:"index.php?pagename=$matches[1]&cpage=$matches[2]";s:24:"(.?.+?)(?:/([0-9]+))?/?$";s:47:"index.php?pagename=$matches[1]&page=$matches[2]";}', 'on'),
(31, 'hack_file', '0', 'on'),
(32, 'blog_charset', 'UTF-8', 'on'),
(33, 'moderation_keys', '', 'off'),
(34, 'active_plugins', 'a:4:{i:0;s:33:"renewplus-core/renewplus-core.php";i:1;s:29:"wp-mail-smtp/wp_mail_smtp.php";i:2;s:31:"wp-migrate-db/wp-migrate-db.php";i:3;s:24:"wpforms-lite/wpforms.php";}', 'on'),
(35, 'category_base', '', 'on'),
(36, 'ping_sites', 'https://rpc.pingomatic.com/', 'on'),
(37, 'comment_max_links', '2', 'on'),
(38, 'gmt_offset', '0', 'on'),
(39, 'default_email_category', '1', 'on'),
(40, 'recently_edited', '', 'off'),
(41, 'template', 'renewplus-theme', 'on'),
(42, 'stylesheet', 'renewplus-theme', 'on'),
(43, 'comment_registration', '0', 'on'),
(44, 'html_type', 'text/html', 'on'),
(45, 'use_trackback', '0', 'on'),
(46, 'default_role', 'subscriber', 'on'),
(47, 'db_version', '61833', 'on'),
(48, 'uploads_use_yearmonth_folders', '1', 'on'),
(51, 'default_link_category', '2', 'on'),
(52, 'show_on_front', 'posts', 'on'),
(53, 'tag_base', '', 'on'),
(54, 'show_avatars', '1', 'on'),
(55, 'avatar_rating', 'G', 'on'),
(57, 'thumbnail_size_w', '150', 'on'),
(58, 'thumbnail_size_h', '150', 'on'),
(59, 'thumbnail_crop', '1', 'on'),
(60, 'medium_size_w', '300', 'on'),
(61, 'medium_size_h', '300', 'on'),
(62, 'avatar_default', 'mystery', 'on'),
(63, 'large_size_w', '1024', 'on'),
(64, 'large_size_h', '1024', 'on'),
(65, 'image_default_link_type', 'none', 'on'),
(66, 'image_default_size', '', 'on'),
(67, 'image_default_align', '', 'on'),
(68, 'close_comments_for_old_posts', '0', 'on'),
(69, 'close_comments_days_old', '14', 'on'),
(70, 'thread_comments', '1', 'on'),
(71, 'thread_comments_depth', '5', 'on'),
(72, 'page_comments', '0', 'on'),
(73, 'comments_per_page', '50', 'on'),
(74, 'default_comments_page', 'newest', 'on'),
(75, 'comment_order', 'asc', 'on'),
(76, 'sticky_posts', 'a:0:{}', 'on'),
(77, 'widget_categories', 'a:2:{i:1;a:0:{}s:12:"_multiwidget";i:1;}', 'auto'),
(78, 'widget_text', 'a:2:{i:1;a:0:{}s:12:"_multiwidget";i:1;}', 'auto'),
(79, 'widget_rss', 'a:2:{i:1;a:0:{}s:12:"_multiwidget";i:1;}', 'auto'),
(80, 'uninstall_plugins', 'a:0:{}', 'off'),
(81, 'timezone_string', '', 'on'),
(82, 'page_for_posts', '0', 'on'),
(83, 'page_on_front', '0', 'on'),
(84, 'default_post_format', '0', 'on'),
(85, 'link_manager_enabled', '0', 'on'),
(86, 'finished_splitting_shared_terms', '1', 'on'),
(87, 'site_icon', '14', 'on'),
(88, 'medium_large_size_w', '768', 'on'),
(89, 'medium_large_size_h', '0', 'on'),
(90, 'wp_page_for_privacy_policy', '3', 'on'),
(91, 'show_comments_cookies_opt_in', '1', 'on'),
(92, 'admin_email_lifespan', '1807163377', 'on'),
(93, 'disallowed_keys', '', 'off'),
(94, 'comment_previously_approved', '1', 'on'),
(95, 'auto_plugin_theme_update_emails', 'a:0:{}', 'off'),
(96, 'auto_update_core_dev', 'enabled', 'on'),
(97, 'auto_update_core_minor', 'enabled', 'on'),
(98, 'auto_update_core_major', 'enabled', 'on'),
(99, 'wp_force_deactivated_plugins', 'a:0:{}', 'on'),
(100, 'wp_attachment_pages_enabled', '0', 'on'),
(101, 'wp_notes_notify', '1', 'on'),
(102, 'initial_db_version', '61833', 'on'),
(103, 'rp_user_roles', 'a:5:{s:13:"administrator";a:2:{s:4:"name";s:13:"Administrator";s:12:"capabilities";a:61:{s:13:"switch_themes";b:1;s:11:"edit_themes";b:1;s:16:"activate_plugins";b:1;s:12:"edit_plugins";b:1;s:10:"edit_users";b:1;s:10:"edit_files";b:1;s:14:"manage_options";b:1;s:17:"moderate_comments";b:1;s:17:"manage_categories";b:1;s:12:"manage_links";b:1;s:12:"upload_files";b:1;s:6:"import";b:1;s:15:"unfiltered_html";b:1;s:10:"edit_posts";b:1;s:17:"edit_others_posts";b:1;s:20:"edit_published_posts";b:1;s:13:"publish_posts";b:1;s:10:"edit_pages";b:1;s:4:"read";b:1;s:8:"level_10";b:1;s:7:"level_9";b:1;s:7:"level_8";b:1;s:7:"level_7";b:1;s:7:"level_6";b:1;s:7:"level_5";b:1;s:7:"level_4";b:1;s:7:"level_3";b:1;s:7:"level_2";b:1;s:7:"level_1";b:1;s:7:"level_0";b:1;s:17:"edit_others_pages";b:1;s:20:"edit_published_pages";b:1;s:13:"publish_pages";b:1;s:12:"delete_pages";b:1;s:19:"delete_others_pages";b:1;s:22:"delete_published_pages";b:1;s:12:"delete_posts";b:1;s:19:"delete_others_posts";b:1;s:22:"delete_published_posts";b:1;s:20:"delete_private_posts";b:1;s:18:"edit_private_posts";b:1;s:18:"read_private_posts";b:1;s:20:"delete_private_pages";b:1;s:18:"edit_private_pages";b:1;s:18:"read_private_pages";b:1;s:12:"delete_users";b:1;s:12:"create_users";b:1;s:17:"unfiltered_upload";b:1;s:14:"edit_dashboard";b:1;s:14:"update_plugins";b:1;s:14:"delete_plugins";b:1;s:15:"install_plugins";b:1;s:13:"update_themes";b:1;s:14:"install_themes";b:1;s:11:"update_core";b:1;s:10:"list_users";b:1;s:12:"remove_users";b:1;s:13:"promote_users";b:1;s:18:"edit_theme_options";b:1;s:13:"delete_themes";b:1;s:6:"export";b:1;}}s:6:"editor";a:2:{s:4:"name";s:6:"Editor";s:12:"capabilities";a:34:{s:17:"moderate_comments";b:1;s:17:"manage_categories";b:1;s:12:"manage_links";b:1;s:12:"upload_files";b:1;s:15:"unfiltered_html";b:1;s:10:"edit_posts";b:1;s:17:"edit_others_posts";b:1;s:20:"edit_published_posts";b:1;s:13:"publish_posts";b:1;s:10:"edit_pages";b:1;s:4:"read";b:1;s:7:"level_7";b:1;s:7:"level_6";b:1;s:7:"level_5";b:1;s:7:"level_4";b:1;s:7:"level_3";b:1;s:7:"level_2";b:1;s:7:"level_1";b:1;s:7:"level_0";b:1;s:17:"edit_others_pages";b:1;s:20:"edit_published_pages";b:1;s:13:"publish_pages";b:1;s:12:"delete_pages";b:1;s:19:"delete_others_pages";b:1;s:22:"delete_published_pages";b:1;s:12:"delete_posts";b:1;s:19:"delete_others_posts";b:1;s:22:"delete_published_posts";b:1;s:20:"delete_private_posts";b:1;s:18:"edit_private_posts";b:1;s:18:"read_private_posts";b:1;s:20:"delete_private_pages";b:1;s:18:"edit_private_pages";b:1;s:18:"read_private_pages";b:1;}}s:6:"author";a:2:{s:4:"name";s:6:"Author";s:12:"capabilities";a:10:{s:12:"upload_files";b:1;s:10:"edit_posts";b:1;s:20:"edit_published_posts";b:1;s:13:"publish_posts";b:1;s:4:"read";b:1;s:7:"level_2";b:1;s:7:"level_1";b:1;s:7:"level_0";b:1;s:12:"delete_posts";b:1;s:22:"delete_published_posts";b:1;}}s:11:"contributor";a:2:{s:4:"name";s:11:"Contributor";s:12:"capabilities";a:5:{s:10:"edit_posts";b:1;s:4:"read";b:1;s:7:"level_1";b:1;s:7:"level_0";b:1;s:12:"delete_posts";b:1;}}s:10:"subscriber";a:2:{s:4:"name";s:10:"Subscriber";s:12:"capabilities";a:2:{s:4:"read";b:1;s:7:"level_0";b:1;}}}', 'on') ;
INSERT INTO `rp_options` ( `option_id`, `option_name`, `option_value`, `autoload`) VALUES
(104, 'fresh_site', '0', 'off'),
(105, 'user_count', '1', 'off'),
(106, 'widget_block', 'a:6:{i:2;a:1:{s:7:"content";s:19:"<!-- wp:search /-->";}i:3;a:1:{s:7:"content";s:154:"<!-- wp:group --><div class="wp-block-group"><!-- wp:heading --><h2>Recent Posts</h2><!-- /wp:heading --><!-- wp:latest-posts /--></div><!-- /wp:group -->";}i:4;a:1:{s:7:"content";s:227:"<!-- wp:group --><div class="wp-block-group"><!-- wp:heading --><h2>Recent Comments</h2><!-- /wp:heading --><!-- wp:latest-comments {"displayAvatar":false,"displayDate":false,"displayExcerpt":false} /--></div><!-- /wp:group -->";}i:5;a:1:{s:7:"content";s:146:"<!-- wp:group --><div class="wp-block-group"><!-- wp:heading --><h2>Archives</h2><!-- /wp:heading --><!-- wp:archives /--></div><!-- /wp:group -->";}i:6;a:1:{s:7:"content";s:150:"<!-- wp:group --><div class="wp-block-group"><!-- wp:heading --><h2>Categories</h2><!-- /wp:heading --><!-- wp:categories /--></div><!-- /wp:group -->";}s:12:"_multiwidget";i:1;}', 'auto'),
(107, 'sidebars_widgets', 'a:2:{s:19:"wp_inactive_widgets";a:5:{i:0;s:7:"block-2";i:1;s:7:"block-3";i:2;s:7:"block-4";i:3;s:7:"block-5";i:4;s:7:"block-6";}s:13:"array_version";i:3;}', 'auto'),
(108, 'widget_pages', 'a:1:{s:12:"_multiwidget";i:1;}', 'auto'),
(109, 'widget_calendar', 'a:1:{s:12:"_multiwidget";i:1;}', 'auto'),
(110, 'widget_archives', 'a:1:{s:12:"_multiwidget";i:1;}', 'auto'),
(111, 'widget_media_audio', 'a:1:{s:12:"_multiwidget";i:1;}', 'auto'),
(112, 'widget_media_image', 'a:1:{s:12:"_multiwidget";i:1;}', 'auto'),
(113, 'widget_media_gallery', 'a:1:{s:12:"_multiwidget";i:1;}', 'auto'),
(114, 'widget_media_video', 'a:1:{s:12:"_multiwidget";i:1;}', 'auto'),
(115, 'widget_meta', 'a:1:{s:12:"_multiwidget";i:1;}', 'auto'),
(116, 'widget_search', 'a:1:{s:12:"_multiwidget";i:1;}', 'auto'),
(117, 'widget_recent-posts', 'a:1:{s:12:"_multiwidget";i:1;}', 'auto'),
(118, 'widget_recent-comments', 'a:1:{s:12:"_multiwidget";i:1;}', 'auto'),
(119, 'widget_tag_cloud', 'a:1:{s:12:"_multiwidget";i:1;}', 'auto'),
(120, 'widget_nav_menu', 'a:1:{s:12:"_multiwidget";i:1;}', 'auto'),
(121, 'widget_custom_html', 'a:1:{s:12:"_multiwidget";i:1;}', 'auto'),
(125, 'theme_mods_twentytwentyfive', 'a:2:{s:18:"custom_css_post_id";i:-1;s:16:"sidebars_widgets";a:2:{s:4:"time";i:1791611596;s:4:"data";a:3:{s:19:"wp_inactive_widgets";a:0:{}s:9:"sidebar-1";a:3:{i:0;s:7:"block-2";i:1;s:7:"block-3";i:2;s:7:"block-4";}s:9:"sidebar-2";a:2:{i:0;s:7:"block-5";i:1;s:7:"block-6";}}}}', 'off'),
(128, 'recovery_keys', 'a:0:{}', 'off'),
(139, 'can_compress_scripts', '1', 'on'),
(154, 'finished_updating_comment_type', '1', 'auto'),
(161, 'theme_mods_renewplus-theme', 'a:3:{s:18:"custom_css_post_id";i:-1;s:18:"nav_menu_locations";a:4:{s:7:"primary";i:12;s:11:"footer_hair";i:13;s:11:"footer_skin";i:14;s:12:"footer_quick";i:15;}s:16:"rp_ft_credit_url";s:27:"https://zelorainfotech.com/";}', 'on'),
(163, 'current_theme', 'Renew Plus', 'auto'),
(164, 'theme_switched', '', 'auto'),
(171, 'recently_activated', 'a:0:{}', 'off'),
(192, 'auto_core_update_notified', 'a:4:{s:4:"type";s:7:"success";s:5:"email";s:19:"dev@renewgroups.com";s:7:"version";s:5:"7.1.3";s:9:"timestamp";i:1791615363;}', 'off'),
(219, 'renewplus_asset_map', 'a:115:{s:26:"avatars/avatar-3d-arun.svg";i:23;s:27:"avatars/avatar-3d-divya.svg";i:24;s:29:"avatars/avatar-3d-karthik.svg";i:25;s:27:"avatars/avatar-3d-meena.svg";i:26;s:27:"avatars/avatar-3d-priya.svg";i:27;s:28:"avatars/avatar-3d-ramesh.svg";i:28;s:23:"avatars/avatar-arun.jpg";i:29;s:24:"avatars/avatar-divya.jpg";i:30;s:26:"avatars/avatar-karthik.jpg";i:31;s:24:"avatars/avatar-meena.jpg";i:32;s:24:"avatars/avatar-priya.jpg";i:33;s:25:"avatars/avatar-ramesh.jpg";i:34;s:18:"awards/award-1.png";i:35;s:18:"awards/award-2.png";i:36;s:18:"awards/award-3.png";i:37;s:18:"awards/award-4.png";i:38;s:18:"awards/award-5.png";i:39;s:18:"awards/award-6.png";i:40;s:18:"awards/award-7.png";i:41;s:18:"awards/award-8.png";i:42;s:28:"awards/award-placeholder.svg";i:43;s:26:"banners/banner-bottom.webp";i:44;s:24:"banners/banner-main.webp";i:45;s:15:"banners/cta.jpg";i:46;s:18:"banners/hero-1.jpg";i:47;s:24:"banners/hero-slide-1.jpg";i:48;s:24:"banners/hero-slide-2.jpg";i:49;s:24:"banners/hero-slide-3.jpg";i:50;s:16:"banners/hero.jpg";i:51;s:17:"brand/logo-3d.png";i:52;s:20:"brand/logo-renew.png";i:53;s:23:"brand/logo-renew_v1.png";i:54;s:23:"brand/logo-renew_v2.png";i:55;s:14:"brand/logo.png";i:56;s:16:"brand/mood-1.svg";i:57;s:16:"brand/mood-2.svg";i:58;s:16:"brand/mood-3.svg";i:59;s:21:"brand/renew+ logo.png";i:60;s:15:"brand/smile.svg";i:61;s:24:"brand/smileys/amazed.svg";i:62;s:22:"brand/smileys/calm.svg";i:63;s:27:"brand/smileys/concerned.svg";i:64;s:25:"brand/smileys/content.svg";i:65;s:22:"brand/smileys/cool.svg";i:66;s:24:"brand/smileys/gentle.svg";i:67;s:22:"brand/smileys/grin.svg";i:68;s:23:"brand/smileys/happy.svg";i:69;s:24:"brand/smileys/joyful.svg";i:70;s:23:"brand/smileys/laugh.svg";i:71;s:22:"brand/smileys/love.svg";i:72;s:25:"brand/smileys/neutral.svg";i:73;s:22:"brand/smileys/okay.svg";i:74;s:21:"brand/smileys/sad.svg";i:75;s:28:"brand/smileys/starstruck.svg";i:76;s:22:"brand/smileys/wink.svg";i:77;s:25:"brand/smileys/worried.svg";i:78;s:20:"cities/bengaluru.png";i:79;s:18:"cities/chennai.png";i:80;s:21:"cities/coimbatore.png";i:81;s:19:"cities/karaikal.png";i:82;s:18:"cities/madurai.png";i:83;s:16:"cities/salem.png";i:84;s:20:"cities/thanjavur.png";i:85;s:19:"cities/thenkasi.png";i:86;s:22:"cities/thiruvallur.png";i:87;s:22:"cities/tirunelveli.png";i:88;s:19:"cities/tiruppur.png";i:89;s:17:"cities/trichy.png";i:90;s:20:"cities/your-city.png";i:91;s:28:"clinics/clinic-bengaluru.jpg";i:92;s:26:"clinics/clinic-chennai.jpg";i:93;s:29:"clinics/clinic-coimbatore.jpg";i:94;s:26:"clinics/clinic-madurai.jpg";i:95;s:23:"favicon/favicon-180.png";i:96;s:23:"favicon/favicon-192.png";i:97;s:22:"favicon/favicon-32.png";i:98;s:22:"favicon/favicon-48.png";i:99;s:23:"favicon/favicon-512.png";i:100;s:21:"leaves/cta-leaf-l.png";i:101;s:24:"leaves/leaf-clinic-l.png";i:102;s:24:"leaves/leaf-clinic-r.png";i:103;s:25:"leaves/leaf-journey-l.png";i:104;s:25:"leaves/leaf-journey-r.png";i:105;s:27:"reference/clinics-sheet.jpg";i:106;s:23:"reference/cta-sheet.jpg";i:107;s:38:"reference/portraits-clinics-sheet.webp";i:108;s:30:"reference/reference-design.png";i:109;s:34:"reference/transformations-crop.jpg";i:110;s:29:"reference/treatments-crop.jpg";i:111;s:31:"reference/treatments-sheet.webp";i:112;s:23:"results/result-acne.jpg";i:113;s:23:"results/result-hair.jpg";i:114;s:22:"results/result-prp.jpg";i:115;s:23:"results/result-skin.jpg";i:116;s:24:"team/divya-rajendran.jpg";i:117;s:28:"team/lokesh-balakrishnan.png";i:118;s:24:"treatments/acne-scar.jpg";i:119;s:25:"treatments/anti-aging.jpg";i:120;s:31:"treatments/beard-transplant.jpg";i:121;s:38:"treatments/chemical-peel-treatment.jpg";i:122;s:37:"treatments/dermaplaning-treatment.jpg";i:123;s:37:"treatments/female-hair-transplant.jpg";i:124;s:33:"treatments/fue-hair-treatment.jpg";i:125;s:28:"treatments/gfc-treatment.jpg";i:126;s:18:"treatments/gfc.jpg";i:127;s:30:"treatments/hair-transplant.jpg";i:128;s:36:"treatments/hydrafacial-treatment.jpg";i:129;s:39:"treatments/iv-glutathione-treatment.jpg";i:130;s:20:"treatments/laser.jpg";i:131;s:41:"treatments/mesotherapy-hair-treatment.jpg";i:132;s:28:"treatments/prp-treatment.jpg";i:133;s:18:"treatments/prp.jpg";i:134;s:39:"treatments/q-switch-laser-treatment.jpg";i:135;s:20:"treatments/scalp.jpg";i:136;s:32:"treatments/skin-rejuvenation.jpg";i:137;}', 'auto'),
(220, 'renewplus_assets_done', '1', 'auto'),
(221, 'renewplus_css_stamps', 'a:5:{s:9:"fonts.css";s:43:"1791611579-36ac34174a5a5a9a7aeba7bd18c672d9";s:9:"style.css";s:43:"1791804716-36ac34174a5a5a9a7aeba7bd18c672d9";s:11:"effects.css";s:43:"1791614257-36ac34174a5a5a9a7aeba7bd18c672d9";s:9:"about.css";s:43:"1791795176-36ac34174a5a5a9a7aeba7bd18c672d9";s:13:"locations.css";s:43:"1791611579-36ac34174a5a5a9a7aeba7bd18c672d9";}', 'auto'),
(222, 'renewplus_assets_version', '1791779174115', 'auto'),
(230, 'renewplus_treatment_category_children', 'a:0:{}', 'auto'),
(237, 'renewplus_result_category_children', 'a:0:{}', 'auto'),
(249, 'renewplus_gallery_category_children', 'a:0:{}', 'auto'),
(286, 'wpmdb_usage', 'a:2:{s:6:"action";s:8:"savefile";s:4:"time";i:1791806146;}', 'off'),
(287, 'blog_public', '1', 'on'),
(288, 'upload_path', '', 'on'),
(289, 'upload_url_path', '', 'on'),
(303, 'category_children', 'a:0:{}', 'auto'),
(304, 'wp_calendar_block_has_published_posts', '1', 'auto'),
(319, 'action_scheduler_hybrid_store_demarkation', '266', 'auto'),
(320, 'schema-ActionScheduler_StoreSchema', '8.0.1791788833', 'auto'),
(321, 'schema-ActionScheduler_LoggerSchema', '3.0.1791788833', 'auto'),
(324, 'wp_mail_smtp_initial_version', '4.10.2', 'off'),
(325, 'wp_mail_smtp_version', '4.10.2', 'off'),
(326, 'wp_mail_smtp', 'a:23:{s:4:"mail";a:6:{s:10:"from_email";s:19:"dev@renewgroups.com";s:9:"from_name";s:39:"Renew Plus Hair and Skin Care - Website";s:6:"mailer";s:4:"smtp";s:11:"return_path";b:1;s:16:"from_email_force";b:1;s:15:"from_name_force";b:0;}s:4:"smtp";a:7:{s:7:"autotls";b:1;s:4:"auth";b:1;s:4:"host";s:29:"mail.renewhairandskincare.com";s:4:"port";i:465;s:10:"encryption";s:3:"ssl";s:4:"user";s:32:"support@renewhairandskincare.com";s:4:"pass";s:68:"1SolEWm+soOBEtui5xrsLZWnMl4swdCEu5w7M888/19wBFkWuV00/Znkcmot8PpUt44=";}s:7:"general";a:1:{s:29:"summary_report_email_disabled";b:0;}s:9:"sendlayer";a:4:{s:7:"api_key";s:0:"";s:13:"quick_connect";b:0;s:16:"is_shared_domain";b:0;s:13:"sender_domain";s:0:"";}s:7:"smtpcom";a:2:{s:7:"api_key";s:0:"";s:7:"channel";s:0:"";}s:10:"sendinblue";a:2:{s:7:"api_key";s:0:"";s:6:"domain";s:0:"";}s:10:"mailersend";a:2:{s:7:"api_key";s:0:"";s:12:"has_pro_plan";b:0;}s:7:"mailgun";a:3:{s:7:"api_key";s:0:"";s:6:"domain";s:0:"";s:6:"region";s:2:"US";}s:7:"mailjet";a:2:{s:7:"api_key";s:0:"";s:10:"secret_key";s:0:"";}s:6:"resend";a:1:{s:7:"api_key";s:0:"";}s:8:"sendgrid";a:2:{s:7:"api_key";s:0:"";s:6:"domain";s:0:"";}s:7:"smtp2go";a:1:{s:7:"api_key";s:0:"";}s:9:"sparkpost";a:2:{s:7:"api_key";s:0:"";s:6:"region";s:2:"US";}s:8:"postmark";a:2:{s:16:"server_api_token";s:0:"";s:14:"message_stream";s:0:"";}s:8:"mandrill";a:1:{s:7:"api_key";s:0:"";}s:9:"amazonses";a:3:{s:9:"client_id";s:0:"";s:13:"client_secret";s:0:"";s:6:"region";s:9:"us-east-1";}s:12:"elasticemail";a:1:{s:7:"api_key";s:0:"";}s:5:"gmail";a:8:{s:9:"client_id";s:0:"";s:13:"client_secret";s:0:"";s:12:"access_token";a:0:{}s:13:"refresh_token";s:0:"";s:12:"user_details";a:1:{s:5:"email";s:0:"";}s:23:"one_click_setup_enabled";b:0;s:27:"one_click_setup_credentials";a:2:{s:3:"key";s:0:"";s:5:"token";s:0:"";}s:28:"one_click_setup_user_details";a:1:{s:5:"email";s:0:"";}}s:7:"outlook";a:8:{s:9:"client_id";s:0:"";s:13:"client_secret";s:0:"";s:12:"access_token";a:0:{}s:13:"refresh_token";s:0:"";s:12:"user_details";a:1:{s:5:"email";s:0:"";}s:23:"one_click_setup_enabled";b:0;s:27:"one_click_setup_credentials";a:3:{s:12:"access_token";s:0:"";s:13:"refresh_token";s:0:"";s:7:"expires";s:0:"";}s:28:"one_click_setup_user_details";a:1:{s:5:"email";s:0:"";}}s:4:"zoho";a:6:{s:9:"client_id";s:0:"";s:13:"client_secret";s:0:"";s:6:"domain";s:3:"com";s:12:"access_token";a:0:{}s:13:"refresh_token";s:0:"";s:12:"user_details";a:1:{s:5:"email";s:0:"";}}s:4:"logs";a:5:{s:7:"enabled";b:0;s:17:"log_email_content";b:0;s:16:"save_attachments";b:0;s:19:"open_email_tracking";b:0;s:19:"click_link_tracking";b:0;}s:11:"alert_email";a:2:{s:7:"enabled";b:0;s:11:"connections";a:0:{}}s:7:"license";a:5:{s:3:"key";s:0:"";s:10:"is_expired";b:0;s:11:"is_disabled";b:0;s:10:"is_invalid";b:0;s:16:"is_limit_reached";b:0;}}', 'off'),
(327, 'wp_mail_smtp_activated_time', '1791788833', 'off'),
(328, 'wp_mail_smtp_activated', 'a:1:{s:4:"lite";i:1791788833;}', 'auto'),
(334, 'action_scheduler_lock_async-request-runner', '6acccaaded8239.50949593|1791806185', 'no'),
(337, 'wp_mail_smtp_migration_version', '5', 'on'),
(338, 'wp_mail_smtp_debug_events_db_version', '1', 'on'),
(339, 'wp_mail_smtp_recommendations_migration_version', '1', 'on'),
(340, 'wp_mail_smtp_activation_prevent_redirect', '1', 'auto'),
(343, 'wp_mail_smtp_product_api_options', 'a:1:{s:18:"wp_installation_id";s:30:"94bf08f56bff5f340e969eb8e692e3";}', 'off'),
(344, 'wp_mail_smtp_setup_wizard_stats', 'a:5:{s:13:"launched_time";i:1791788843;s:14:"completed_time";i:1791789168;s:14:"was_successful";b:1;s:6:"mailer";s:4:"smtp";s:4:"type";s:5:"local";}', 'off'),
(345, 'wp_mail_smtp_mail_key', 'pcDMXjJDbgKGxEXWGyZU/jPz/a3idUDH5mZFeRyLjWY=', 'auto'),
(346, 'action_scheduler_migration_status', 'complete', 'auto'),
(347, 'as_has_wp_comment_logs', 'no', 'on'),
(350, 'wpforms_activation_redirect', '1', 'auto'),
(351, 'wpforms_installation_source', 'wp-mail-smtp-setup-wizard', 'auto'),
(352, 'wpforms_settings', 'a:4:{s:4:"gdpr";b:1;s:13:"modern-markup";s:1:"1";s:20:"modern-markup-is-set";b:1;s:26:"modern-markup-hide-setting";b:1;}', 'auto'),
(353, 'wpforms_version', '2.0.2.2', 'auto'),
(354, 'wpforms_version_lite', '2.0.2.2', 'auto'),
(355, 'wpforms_activated', 'a:1:{s:4:"lite";i:1791789121;}', 'auto'),
(360, '_wpforms_transient_timeout_existing_tables', '1792394004', 'off'),
(361, '_wpforms_transient_existing_tables', 'a:4:{s:30:"rp_wpforms_analytics_snapshots";a:1:{i:0;s:30:"rp_wpforms_analytics_snapshots";}s:26:"rp_wpforms_analytics_forms";a:1:{i:0;s:26:"rp_wpforms_analytics_forms";}s:21:"rp_wpforms_tasks_meta";a:1:{i:0;s:21:"rp_wpforms_tasks_meta";}s:12:"rp_wpforms_%";a:7:{i:0;s:26:"rp_wpforms_analytics_forms";i:1;s:30:"rp_wpforms_analytics_snapshots";i:2;s:15:"rp_wpforms_logs";i:3;s:23:"rp_wpforms_payment_meta";i:4;s:19:"rp_wpforms_payments";i:5;s:31:"rp_wpforms_product_events_queue";i:6;s:21:"rp_wpforms_tasks_meta";}}', 'off'),
(362, 'wpforms_versions_lite', 'a:19:{s:5:"1.5.9";i:0;s:7:"1.6.7.2";i:0;s:5:"1.6.8";i:0;s:5:"1.7.5";i:0;s:7:"1.7.5.1";i:0;s:5:"1.7.7";i:0;s:5:"1.8.2";i:0;s:5:"1.8.3";i:0;s:5:"1.8.4";i:0;s:5:"1.8.6";i:0;s:5:"1.8.7";i:0;s:5:"1.9.1";i:0;s:5:"1.9.2";i:0;s:5:"1.9.7";i:0;s:7:"1.9.8.6";i:0;s:5:"2.0.0";i:0;s:7:"2.0.1.1";i:0;s:7:"2.0.2.1";i:0;s:7:"2.0.2.2";i:1791789122;}', 'auto'),
(363, 'wpforms_templates_cache_version', '2.0.2.2', 'auto'),
(364, 'wpforms_constant_contact_version', '3', 'auto'),
(365, 'widget_wpforms-widget', 'a:1:{s:12:"_multiwidget";i:1;}', 'auto'),
(367, 'wpforms_dashboard_cache_refresh_interval', '1800', 'off'),
(368, 'wpforms_analytics_aggregation_interval', '86400', 'auto'),
(369, 'wpforms_admin_notices', 'a:1:{s:14:"review_request";a:2:{s:4:"time";i:1791789122;s:9:"dismissed";b:0;}}', 'auto'),
(370, 'wpforms_setup_wizard_initial_version', '2.0.2.2', 'off'),
(373, '_wpforms_transient_upload_htaccess_file', 'a:3:{s:4:"size";i:737;s:5:"mtime";i:1791789122;s:5:"ctime";i:1791789122;}', 'on'),
(374, 'wpforms_email_summaries_fetch_info_blocks_last_run', '1791789123', 'auto'),
(375, 'wp_mail_smtp_notifications', 'a:4:{s:6:"update";i:1791789124;s:4:"feed";a:0:{}s:6:"events";a:0:{}s:9:"dismissed";a:0:{}}', 'auto'),
(376, 'wpforms_process_forms_locator_status', 'completed', 'auto'),
(377, '_wpforms_transient_timeout_dashboard_cache_0_usd_lite', '1791808183', 'off'),
(378, '_wpforms_transient_dashboard_cache_0_usd_lite', 'a:9:{s:5:"stats";a:8:{s:5:"forms";i:0;s:13:"total_entries";i:0;s:12:"spam_entries";i:0;s:11:"total_views";i:0;s:14:"total_payments";i:0;s:11:"total_sales";s:1:"0";s:16:"coupons_redeemed";i:0;s:14:"total_refunded";s:1:"0";}s:7:"entries";a:2:{s:5:"graph";a:0:{}s:5:"forms";a:0:{}}s:8:"payments";a:2:{s:5:"tiles";a:6:{s:14:"total_payments";i:0;s:11:"total_sales";s:1:"0";s:14:"total_refunded";a:2:{s:6:"amount";s:1:"0";s:5:"count";i:0;}s:17:"new_subscriptions";a:2:{s:6:"amount";s:1:"0";s:5:"count";i:0;}s:8:"renewals";a:2:{s:6:"amount";s:1:"0";s:5:"count";i:0;}s:7:"coupons";i:0;}s:5:"graph";a:0:{}}s:9:"locations";a:2:{s:9:"countries";a:0:{}s:11:"donut_total";i:0;}s:12:"generated_at";i:1791804583;s:5:"range";s:10:"0_usd_lite";s:10:"generation";i:0;s:11:"range_start";s:10:"2026-10-12";s:9:"range_end";s:10:"2026-10-12";}', 'off'),
(379, '_wpforms_transient_timeout_dashboard_cache_1_usd_lite', '1791808183', 'off'),
(380, '_wpforms_transient_dashboard_cache_1_usd_lite', 'a:9:{s:5:"stats";a:8:{s:5:"forms";i:0;s:13:"total_entries";i:0;s:12:"spam_entries";i:0;s:11:"total_views";i:0;s:14:"total_payments";i:0;s:11:"total_sales";s:1:"0";s:16:"coupons_redeemed";i:0;s:14:"total_refunded";s:1:"0";}s:7:"entries";a:2:{s:5:"graph";a:0:{}s:5:"forms";a:0:{}}s:8:"payments";a:2:{s:5:"tiles";a:6:{s:14:"total_payments";i:0;s:11:"total_sales";s:1:"0";s:14:"total_refunded";a:2:{s:6:"amount";s:1:"0";s:5:"count";i:0;}s:17:"new_subscriptions";a:2:{s:6:"amount";s:1:"0";s:5:"count";i:0;}s:8:"renewals";a:2:{s:6:"amount";s:1:"0";s:5:"count";i:0;}s:7:"coupons";i:0;}s:5:"graph";a:0:{}}s:9:"locations";a:2:{s:9:"countries";a:0:{}s:11:"donut_total";i:0;}s:12:"generated_at";i:1791804583;s:5:"range";s:10:"1_usd_lite";s:10:"generation";i:0;s:11:"range_start";s:10:"2026-10-11";s:9:"range_end";s:10:"2026-10-12";}', 'off'),
(381, '_wpforms_transient_timeout_dashboard_cache_7_usd_lite', '1791808183', 'off'),
(382, '_wpforms_transient_dashboard_cache_7_usd_lite', 'a:9:{s:5:"stats";a:8:{s:5:"forms";i:0;s:13:"total_entries";i:0;s:12:"spam_entries";i:0;s:11:"total_views";i:0;s:14:"total_payments";i:0;s:11:"total_sales";s:1:"0";s:16:"coupons_redeemed";i:0;s:14:"total_refunded";s:1:"0";}s:7:"entries";a:2:{s:5:"graph";a:0:{}s:5:"forms";a:0:{}}s:8:"payments";a:2:{s:5:"tiles";a:6:{s:14:"total_payments";i:0;s:11:"total_sales";s:1:"0";s:14:"total_refunded";a:2:{s:6:"amount";s:1:"0";s:5:"count";i:0;}s:17:"new_subscriptions";a:2:{s:6:"amount";s:1:"0";s:5:"count";i:0;}s:8:"renewals";a:2:{s:6:"amount";s:1:"0";s:5:"count";i:0;}s:7:"coupons";i:0;}s:5:"graph";a:0:{}}s:9:"locations";a:2:{s:9:"countries";a:0:{}s:11:"donut_total";i:0;}s:12:"generated_at";i:1791804583;s:5:"range";s:10:"7_usd_lite";s:10:"generation";i:0;s:11:"range_start";s:10:"2026-10-05";s:9:"range_end";s:10:"2026-10-12";}', 'off'),
(383, '_wpforms_transient_timeout_dashboard_cache_30_usd_lite', '1791808183', 'off'),
(384, '_wpforms_transient_dashboard_cache_30_usd_lite', 'a:9:{s:5:"stats";a:8:{s:5:"forms";i:0;s:13:"total_entries";i:0;s:12:"spam_entries";i:0;s:11:"total_views";i:0;s:14:"total_payments";i:0;s:11:"total_sales";s:1:"0";s:16:"coupons_redeemed";i:0;s:14:"total_refunded";s:1:"0";}s:7:"entries";a:2:{s:5:"graph";a:0:{}s:5:"forms";a:0:{}}s:8:"payments";a:2:{s:5:"tiles";a:6:{s:14:"total_payments";i:0;s:11:"total_sales";s:1:"0";s:14:"total_refunded";a:2:{s:6:"amount";s:1:"0";s:5:"count";i:0;}s:17:"new_subscriptions";a:2:{s:6:"amount";s:1:"0";s:5:"count";i:0;}s:8:"renewals";a:2:{s:6:"amount";s:1:"0";s:5:"count";i:0;}s:7:"coupons";i:0;}s:5:"graph";a:0:{}}s:9:"locations";a:2:{s:9:"countries";a:0:{}s:11:"donut_total";i:0;}s:12:"generated_at";i:1791804583;s:5:"range";s:11:"30_usd_lite";s:10:"generation";i:0;s:11:"range_start";s:10:"2026-09-12";s:9:"range_end";s:10:"2026-10-12";}', 'off'),
(385, '_wpforms_transient_timeout_dashboard_cache_90_usd_lite', '1791808183', 'off'),
(386, '_wpforms_transient_dashboard_cache_90_usd_lite', 'a:9:{s:5:"stats";a:8:{s:5:"forms";i:0;s:13:"total_entries";i:0;s:12:"spam_entries";i:0;s:11:"total_views";i:0;s:14:"total_payments";i:0;s:11:"total_sales";s:1:"0";s:16:"coupons_redeemed";i:0;s:14:"total_refunded";s:1:"0";}s:7:"entries";a:2:{s:5:"graph";a:0:{}s:5:"forms";a:0:{}}s:8:"payments";a:2:{s:5:"tiles";a:6:{s:14:"total_payments";i:0;s:11:"total_sales";s:1:"0";s:14:"total_refunded";a:2:{s:6:"amount";s:1:"0";s:5:"count";i:0;}s:17:"new_subscriptions";a:2:{s:6:"amount";s:1:"0";s:5:"count";i:0;}s:8:"renewals";a:2:{s:6:"amount";s:1:"0";s:5:"count";i:0;}s:7:"coupons";i:0;}s:5:"graph";a:0:{}}s:9:"locations";a:2:{s:9:"countries";a:0:{}s:11:"donut_total";i:0;}s:12:"generated_at";i:1791804583;s:5:"range";s:11:"90_usd_lite";s:10:"generation";i:0;s:11:"range_start";s:10:"2026-07-14";s:9:"range_end";s:10:"2026-10-12";}', 'off'),
(387, 'wp_mail_smtp_setup_checklist', 'a:2:{s:21:"newsletter_subscribed";b:1;s:15:"test_email_sent";b:1;}', 'off'),
(389, 'wp_mail_smtp_lite_sent_email_counter', '13', 'on'),
(390, 'wp_mail_smtp_lite_weekly_sent_email_counter', 'a:1:{i:42;i:13;}', 'on'),
(391, 'wp_mail_smtp_domain_check_state', 'a:1:{s:7:"primary";a:6:{s:6:"mailer";s:4:"smtp";s:10:"from_email";s:19:"dev@renewgroups.com";s:14:"sending_domain";s:0:"";s:10:"checked_at";i:1791789263;s:7:"results";a:3:{s:7:"success";b:1;s:7:"message";s:0:"";s:6:"checks";a:2:{i:0;a:3:{s:4:"type";s:3:"spf";s:5:"state";s:7:"success";s:7:"message";s:92:"<b>Success</b>! The SPF record required by your SMTP server is set up and working correctly.";}i:1;a:3:{s:4:"type";s:5:"dmarc";s:5:"state";s:7:"success";s:7:"message";s:87:"<b>Success</b>! The DMARC protocol for renewgroups.com is set up and working correctly.";}}}s:5:"state";s:5:"clean";}}', 'off'),
(393, '_wpforms_transient_timeout_addons.json', '1792393992', 'off'),
(394, '_wpforms_transient_addons.json', '1791789192', 'off'),
(395, '_wpforms_transient_timeout_splash.json', '1792393993', 'off'),
(396, '_wpforms_transient_splash.json', '1791789193', 'off'),
(397, 'wpforms_splash_version', '1.8.6', 'auto'),
(398, 'wpforms_challenge', 'a:13:{s:6:"status";s:0:"";s:4:"step";i:0;s:7:"user_id";i:1;s:7:"form_id";i:0;s:10:"embed_page";i:0;s:16:"embed_page_title";s:0:"";s:16:"started_date_gmt";s:0:"";s:17:"finished_date_gmt";s:0:"";s:13:"seconds_spent";i:0;s:12:"seconds_left";i:0;s:13:"feedback_sent";b:0;s:19:"feedback_contact_me";b:0;s:13:"window_closed";s:0:"";}', 'auto'),
(399, '_wpforms_transient_cache_htaccess_file', 'a:3:{s:4:"size";i:446;s:5:"mtime";i:1791789193;s:5:"ctime";i:1791789193;}', 'on'),
(401, 'wpforms_notifications', 'a:4:{s:4:"feed";a:0:{}s:6:"events";a:0:{}s:9:"dismissed";a:0:{}s:6:"update";i:1791789195;}', 'auto') ;
INSERT INTO `rp_options` ( `option_id`, `option_name`, `option_value`, `autoload`) VALUES
(402, 'wp_mail_smtp_review_notice', 'a:2:{s:4:"time";i:1791789229;s:9:"dismissed";b:0;}', 'auto'),
(405, 'wp_mail_smtp_test_email', 'a:2:{s:2:"to";s:19:"dev@renewgroups.com";s:4:"html";b:1;}', 'off'),
(436, 'renewplus_enquiry_recipient', 'support@renewhairandskincare.com', 'auto'),
(437, 'renewplus_enquiry_template', '<!doctype html><table role="presentation" width="100%" cellspacing="0" cellpadding="0" style="padding:28px 12px"><tr><td align="center"><table role="presentation" width="640" cellspacing="0" cellpadding="0" style="max-width:640px;background:#ffffff;border-radius:14px;overflow:hidden"><tr><td style="background:#0a4a88;padding:28px 32px;color:#ffffff"><div style="font-size:24px;font-weight:bold">Renew Plus</div><div style="margin-top:5px;color:#b8d8f0">New enquiry received</div></td></tr><tr><td style="padding:30px 32px"><h1 style="margin:0 0 18px;color:#0a4a88;font-size:22px">{enquiry_for}</h1><table role="presentation" width="100%" cellspacing="0" cellpadding="7" style="border-collapse:collapse"><tr><td style="font-weight:bold;width:38%">Name</td><td>{name}</td></tr><tr><td style="font-weight:bold">Email</td><td><a href="mailto:{email}" style="color:#0a4a88">{email}</a></td></tr><tr><td style="font-weight:bold">Phone</td><td>{phone}</td></tr><tr><td style="font-weight:bold">Clinic</td><td>{clinic}</td></tr><tr><td style="font-weight:bold">Treatment</td><td>{treatment}</td></tr><tr><td style="font-weight:bold">Preferred date</td><td>{date}</td></tr><tr><td style="font-weight:bold;vertical-align:top">Message</td><td>{message}</td></tr></table></td></tr><tr><td style="padding:18px 32px;background:#e8f5ee;color:#24543a;font-size:13px">This notification was sent from the Renew Plus website.</td></tr></table></td></tr></table>', 'auto'),
(492, 'renewplus_treatment_email_template', '&lt;!doctype html&gt;\r\n<table style="padding: 28px 12px" role="presentation" width="100%" cellspacing="0" cellpadding="0">\r\n<tbody>\r\n<tr>\r\n<td align="center">\r\n<table style="max-width: 640px;background: #ffffff;border-radius: 14px;overflow: hidden" role="presentation" width="640" cellspacing="0" cellpadding="0">\r\n<tbody>\r\n<tr>\r\n<td style="background: #0a4a88;padding: 28px 32px;color: #ffffff">\r\n<div style="font-size: 24px;font-weight: bold">Renew Plus</div>\r\n<div style="margin-top: 5px;color: #b8d8f0">New enquiry received</div></td>\r\n</tr>\r\n<tr>\r\n<td style="padding: 30px 32px">\r\n<h1 style="margin: 0 0 18px;color: #0a4a88;font-size: 22px">{enquiry_for}</h1>\r\n<table style="border-collapse: collapse" role="presentation" width="100%" cellspacing="0" cellpadding="7">\r\n<tbody>\r\n<tr>\r\n<td style="font-weight: bold;width: 38%">Name</td>\r\n<td>{name}</td>\r\n</tr>\r\n<tr>\r\n<td style="font-weight: bold">Email</td>\r\n<td><a style="color: #0a4a88" href="mailto:{email}">{email}</a></td>\r\n</tr>\r\n<tr>\r\n<td style="font-weight: bold">Phone</td>\r\n<td>{phone}</td>\r\n</tr>\r\n<tr>\r\n<td style="font-weight: bold">Clinic</td>\r\n<td>{clinic}</td>\r\n</tr>\r\n<tr>\r\n<td style="font-weight: bold">Treatment</td>\r\n<td>{treatment}</td>\r\n</tr>\r\n<tr>\r\n<td style="font-weight: bold">Preferred date</td>\r\n<td>{date}</td>\r\n</tr>\r\n<tr>\r\n<td style="font-weight: bold;vertical-align: top">Message</td>\r\n<td>{message}</td>\r\n</tr>\r\n</tbody>\r\n</table>\r\n</td>\r\n</tr>\r\n<tr>\r\n<td style="padding: 18px 32px;background: #e8f5ee;color: #24543a;font-size: 13px">This notification was sent from the Renew Plus website.</td>\r\n</tr>\r\n</tbody>\r\n</table>\r\n</td>\r\n</tr>\r\n</tbody>\r\n</table>', 'auto'),
(493, 'renewplus_partner_email_subject', 'New {enquiry_for} enquiry from {name}', 'auto'),
(494, 'renewplus_partner_email_template', '&lt;!doctype html&gt;\r\n<table style="padding: 28px 12px" role="presentation" width="100%" cellspacing="0" cellpadding="0">\r\n<tbody>\r\n<tr>\r\n<td align="center">\r\n<table style="max-width: 640px;background: #ffffff;border-radius: 14px;overflow: hidden" role="presentation" width="640" cellspacing="0" cellpadding="0">\r\n<tbody>\r\n<tr>\r\n<td style="background: #0a4a88;padding: 28px 32px;color: #ffffff">\r\n<div style="font-size: 24px;font-weight: bold">Renew Plus</div>\r\n<div style="margin-top: 5px;color: #b8d8f0">New enquiry received</div></td>\r\n</tr>\r\n<tr>\r\n<td style="padding: 30px 32px">\r\n<h1 style="margin: 0 0 18px;color: #0a4a88;font-size: 22px">{enquiry_for}</h1>\r\n<table style="border-collapse: collapse" role="presentation" width="100%" cellspacing="0" cellpadding="7">\r\n<tbody>\r\n<tr>\r\n<td style="font-weight: bold;width: 38%">Name</td>\r\n<td>{name}</td>\r\n</tr>\r\n<tr>\r\n<td style="font-weight: bold">Email</td>\r\n<td><a style="color: #0a4a88" href="mailto:{email}">{email}</a></td>\r\n</tr>\r\n<tr>\r\n<td style="font-weight: bold">Phone</td>\r\n<td>{phone}</td>\r\n</tr>\r\n<tr>\r\n<td style="font-weight: bold">Proposed city</td>\r\n<td>{city}</td>\r\n</tr>\r\n<tr>\r\n<td style="font-weight: bold">Investment capacity</td>\r\n<td>{investment}</td>\r\n</tr>\r\n<tr>\r\n<td style="font-weight: bold">Background</td>\r\n<td>{background}</td>\r\n</tr>\r\n<tr>\r\n<td style="font-weight: bold;vertical-align: top">Message</td>\r\n<td>{message}</td>\r\n</tr>\r\n</tbody>\r\n</table>\r\n</td>\r\n</tr>\r\n<tr>\r\n<td style="padding: 18px 32px;background: #e8f5ee;color: #24543a;font-size: 13px">This notification was sent from the Renew Plus website.</td>\r\n</tr>\r\n</tbody>\r\n</table>\r\n</td>\r\n</tr>\r\n</tbody>\r\n</table>', 'auto') ;

#
# End of data contents of table `rp_options`
# --------------------------------------------------------



#
# Delete any existing table `rp_postmeta`
#

DROP TABLE IF EXISTS `rp_postmeta`;


#
# Table structure of table `rp_postmeta`
#

CREATE TABLE `rp_postmeta` (
  `meta_id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `post_id` bigint unsigned NOT NULL DEFAULT '0',
  `meta_key` varchar(255) COLLATE utf8mb4_unicode_520_ci DEFAULT NULL,
  `meta_value` longtext COLLATE utf8mb4_unicode_520_ci,
  PRIMARY KEY (`meta_id`),
  KEY `post_id` (`post_id`),
  KEY `meta_key` (`meta_key`(191))
) ENGINE=InnoDB AUTO_INCREMENT=1384 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;


#
# Data contents of table `rp_postmeta`
#
INSERT INTO `rp_postmeta` ( `meta_id`, `post_id`, `meta_key`, `meta_value`) VALUES
(1, 2, '_wp_page_template', 'default'),
(2, 3, '_wp_page_template', 'default'),
(7, 8, '_edit_lock', '1791611703:1'),
(8, 10, '_edit_lock', '1791611732:1'),
(9, 11, '_edit_lock', '1791611777:1'),
(11, 12, '_customize_restore_dismissed', '1'),
(12, 13, '_wp_attached_file', '2026/10/favicon-512.png'),
(13, 13, '_wp_attachment_metadata', 'a:6:{s:5:"width";i:512;s:6:"height";i:512;s:4:"file";s:23:"2026/10/favicon-512.png";s:8:"filesize";i:138803;s:5:"sizes";a:2:{s:6:"medium";a:5:{s:4:"file";s:23:"favicon-512-300x300.png";s:5:"width";i:300;s:6:"height";i:300;s:9:"mime-type";s:9:"image/png";s:8:"filesize";i:59224;}s:9:"thumbnail";a:5:{s:4:"file";s:23:"favicon-512-150x150.png";s:5:"width";i:150;s:6:"height";i:150;s:9:"mime-type";s:9:"image/png";s:8:"filesize";i:20851;}}s:10:"image_meta";a:13:{s:8:"aperture";s:1:"0";s:6:"credit";s:0:"";s:6:"camera";s:0:"";s:7:"caption";s:0:"";s:17:"created_timestamp";s:1:"0";s:9:"copyright";s:0:"";s:12:"focal_length";s:1:"0";s:3:"iso";s:1:"0";s:13:"shutter_speed";s:1:"0";s:5:"title";s:0:"";s:11:"orientation";s:1:"0";s:8:"keywords";a:0:{}s:3:"alt";s:0:"";}}'),
(14, 14, '_wp_attached_file', '2026/10/cropped-favicon-512.png'),
(15, 14, '_wp_attachment_context', 'site-icon'),
(16, 14, '_wp_attachment_metadata', 'a:6:{s:5:"width";i:512;s:6:"height";i:512;s:4:"file";s:31:"2026/10/cropped-favicon-512.png";s:8:"filesize";i:129780;s:5:"sizes";a:7:{s:6:"medium";a:5:{s:4:"file";s:31:"cropped-favicon-512-300x300.png";s:5:"width";i:300;s:6:"height";i:300;s:9:"mime-type";s:9:"image/png";s:8:"filesize";i:59224;}s:9:"thumbnail";a:5:{s:4:"file";s:31:"cropped-favicon-512-150x150.png";s:5:"width";i:150;s:6:"height";i:150;s:9:"mime-type";s:9:"image/png";s:8:"filesize";i:20851;}s:13:"site_icon-270";a:5:{s:4:"file";s:31:"cropped-favicon-512-270x270.png";s:5:"width";i:270;s:6:"height";i:270;s:9:"mime-type";s:9:"image/png";s:8:"filesize";i:50218;}s:13:"site_icon-192";a:5:{s:4:"file";s:31:"cropped-favicon-512-192x192.png";s:5:"width";i:192;s:6:"height";i:192;s:9:"mime-type";s:9:"image/png";s:8:"filesize";i:29373;}s:13:"site_icon-180";a:5:{s:4:"file";s:31:"cropped-favicon-512-180x180.png";s:5:"width";i:180;s:6:"height";i:180;s:9:"mime-type";s:9:"image/png";s:8:"filesize";i:27235;}s:12:"site_icon-64";a:5:{s:4:"file";s:29:"cropped-favicon-512-64x64.png";s:5:"width";i:64;s:6:"height";i:64;s:9:"mime-type";s:9:"image/png";s:8:"filesize";i:5887;}s:12:"site_icon-32";a:5:{s:4:"file";s:29:"cropped-favicon-512-32x32.png";s:5:"width";i:32;s:6:"height";i:32;s:9:"mime-type";s:9:"image/png";s:8:"filesize";i:2284;}}s:10:"image_meta";a:13:{s:8:"aperture";s:1:"0";s:6:"credit";s:0:"";s:6:"camera";s:0:"";s:7:"caption";s:0:"";s:17:"created_timestamp";s:1:"0";s:9:"copyright";s:0:"";s:12:"focal_length";s:1:"0";s:3:"iso";s:1:"0";s:13:"shutter_speed";s:1:"0";s:5:"title";s:0:"";s:11:"orientation";s:1:"0";s:8:"keywords";a:0:{}s:3:"alt";s:0:"";}}'),
(17, 15, '_wp_trash_meta_status', 'publish'),
(18, 15, '_wp_trash_meta_time', '1791612705'),
(19, 16, '_edit_lock', '1791612775:1'),
(20, 17, '_edit_lock', '1791614054:1'),
(21, 17, '_customize_restore_dismissed', '1'),
(22, 18, '_wp_trash_meta_status', 'publish'),
(23, 18, '_wp_trash_meta_time', '1791614136'),
(24, 19, '_edit_lock', '1791614570:1'),
(25, 19, '_customize_restore_dismissed', '1'),
(26, 20, '_edit_lock', '1791806136:1'),
(27, 20, '_wp_page_template', 'page-about.php'),
(28, 20, '_edit_last', '1'),
(29, 20, '_renewplus_about_hero_eyebrow', 'ABOUT RENEW PLUS'),
(30, 20, '_renewplus_about_hero_title', 'Restoring hair. Renewing confidence.'),
(31, 20, '_renewplus_about_founder_name', 'Mr. Lokesh Balakrishnan'),
(32, 20, '_renewplus_about_founder_role', 'Founder'),
(33, 20, '_renewplus_about_cofounder_name', 'Mrs. Divya Rajendran'),
(34, 20, '_renewplus_about_cofounder_role', 'Co-Founder'),
(35, 20, '_renewplus_about_story_eyebrow', 'OUR SUCCESS STORY'),
(36, 20, '_renewplus_about_story_title', 'Safe, effective, personalised care'),
(37, 20, '_renewplus_about_stat_1', '10+|Years in Hair Transplantation'),
(38, 20, '_renewplus_about_stat_2', '25K+|Satisfied Clients'),
(39, 20, '_renewplus_about_stat_3', '13|Clinic Locations'),
(40, 20, '_renewplus_about_stat_4', '98%|Client Review Rating'),
(41, 20, '_renewplus_about_partner_title', 'Partner With Us'),
(42, 20, '_renewplus_about_hero_description', 'Personalised hair and skin treatments for men and women across Tamil Nadu and Bengaluru.'),
(43, 20, '_renewplus_about_story_text', 'Renew Plus Hair and Skin Care provides personalised hair and skin treatments for men and women across Tamil Nadu and Bengaluru, with a focus on safe, effective results that enhance confidence.nnFrom hair transplant, PRP and GFC therapy to laser care, skin rejuvenation and acne & scar treatment, every plan is built around your scalp, your skin and your goals.'),
(44, 20, '_renewplus_about_quote', 'Our promise is simple — natural results, delivered with care you can trust.'),
(45, 20, '_renewplus_about_mission', 'To deliver safe, effective and personalised treatments that enhance confidence and promote healthy, radiant skin and hair.'),
(46, 20, '_renewplus_about_vision', 'To make advanced hair restoration accessible to more people, built on medical excellence, ethical standards and the trust of our patients.'),
(47, 20, '_renewplus_about_values', 'Natural-looking results, scientifically proven techniques, strict safety standards and honest consultations at every clinic.'),
(48, 20, '_renewplus_about_partner_text', 'Open a Renew Plus clinic in your city. We provide the brand, clinical training, technology and ongoing operational support.'),
(49, 20, '_renewplus_about_show_hero', '1'),
(50, 20, '_renewplus_about_show_story', '1'),
(51, 20, '_renewplus_about_show_stats', '1'),
(52, 20, '_renewplus_about_show_mission', '1'),
(53, 20, '_renewplus_about_show_awards', '1'),
(54, 20, '_renewplus_about_show_partner', '1'),
(55, 22, '_edit_lock', '1791618742:1'),
(56, 20, '_renewplus_about_roadmap_title', 'Roadmap of Our Branches'),
(57, 20, '_renewplus_about_roadmap_description', '11 clinics across Tamil Nadu, Puducherry and Bengaluru — and Thenkasi opening soon.'),
(58, 20, '_renewplus_about_show_roadmap', '1'),
(59, 23, '_wp_attached_file', '2026/10/avatars-avatar-3d-arun.svg'),
(60, 23, '_renewplus_asset', 'avatars/avatar-3d-arun.svg'),
(61, 23, '_wp_attachment_image_alt', 'Avatar 3d Arun'),
(62, 24, '_wp_attached_file', '2026/10/avatars-avatar-3d-divya.svg'),
(63, 24, '_renewplus_asset', 'avatars/avatar-3d-divya.svg'),
(64, 24, '_wp_attachment_image_alt', 'Avatar 3d Divya'),
(65, 25, '_wp_attached_file', '2026/10/avatars-avatar-3d-karthik.svg'),
(66, 25, '_renewplus_asset', 'avatars/avatar-3d-karthik.svg'),
(67, 25, '_wp_attachment_image_alt', 'Avatar 3d Karthik'),
(68, 26, '_wp_attached_file', '2026/10/avatars-avatar-3d-meena.svg'),
(69, 26, '_renewplus_asset', 'avatars/avatar-3d-meena.svg'),
(70, 26, '_wp_attachment_image_alt', 'Avatar 3d Meena'),
(71, 27, '_wp_attached_file', '2026/10/avatars-avatar-3d-priya.svg'),
(72, 27, '_renewplus_asset', 'avatars/avatar-3d-priya.svg'),
(73, 27, '_wp_attachment_image_alt', 'Avatar 3d Priya'),
(74, 28, '_wp_attached_file', '2026/10/avatars-avatar-3d-ramesh.svg'),
(75, 28, '_renewplus_asset', 'avatars/avatar-3d-ramesh.svg'),
(76, 28, '_wp_attachment_image_alt', 'Avatar 3d Ramesh'),
(77, 29, '_wp_attached_file', '2026/10/avatars-avatar-arun.jpg'),
(78, 29, '_renewplus_asset', 'avatars/avatar-arun.jpg'),
(79, 29, '_wp_attachment_image_alt', 'Avatar Arun'),
(80, 29, '_wp_attachment_metadata', 'a:6:{s:5:"width";i:128;s:6:"height";i:128;s:4:"file";s:31:"2026/10/avatars-avatar-arun.jpg";s:8:"filesize";i:3295;s:5:"sizes";a:0:{}s:10:"image_meta";a:13:{s:8:"aperture";s:1:"0";s:6:"credit";s:0:"";s:6:"camera";s:0:"";s:7:"caption";s:0:"";s:17:"created_timestamp";s:1:"0";s:9:"copyright";s:0:"";s:12:"focal_length";s:1:"0";s:3:"iso";s:1:"0";s:13:"shutter_speed";s:1:"0";s:5:"title";s:0:"";s:11:"orientation";s:1:"0";s:8:"keywords";a:0:{}s:3:"alt";s:0:"";}}'),
(81, 30, '_wp_attached_file', '2026/10/avatars-avatar-divya.jpg'),
(82, 30, '_renewplus_asset', 'avatars/avatar-divya.jpg'),
(83, 30, '_wp_attachment_image_alt', 'Avatar Divya'),
(84, 30, '_wp_attachment_metadata', 'a:6:{s:5:"width";i:128;s:6:"height";i:128;s:4:"file";s:32:"2026/10/avatars-avatar-divya.jpg";s:8:"filesize";i:4442;s:5:"sizes";a:0:{}s:10:"image_meta";a:13:{s:8:"aperture";s:1:"0";s:6:"credit";s:0:"";s:6:"camera";s:0:"";s:7:"caption";s:0:"";s:17:"created_timestamp";s:1:"0";s:9:"copyright";s:0:"";s:12:"focal_length";s:1:"0";s:3:"iso";s:1:"0";s:13:"shutter_speed";s:1:"0";s:5:"title";s:0:"";s:11:"orientation";s:1:"0";s:8:"keywords";a:0:{}s:3:"alt";s:0:"";}}'),
(85, 31, '_wp_attached_file', '2026/10/avatars-avatar-karthik.jpg'),
(86, 31, '_renewplus_asset', 'avatars/avatar-karthik.jpg'),
(87, 31, '_wp_attachment_image_alt', 'Avatar Karthik'),
(88, 31, '_wp_attachment_metadata', 'a:6:{s:5:"width";i:128;s:6:"height";i:128;s:4:"file";s:34:"2026/10/avatars-avatar-karthik.jpg";s:8:"filesize";i:3747;s:5:"sizes";a:0:{}s:10:"image_meta";a:13:{s:8:"aperture";s:1:"0";s:6:"credit";s:0:"";s:6:"camera";s:0:"";s:7:"caption";s:0:"";s:17:"created_timestamp";s:1:"0";s:9:"copyright";s:0:"";s:12:"focal_length";s:1:"0";s:3:"iso";s:1:"0";s:13:"shutter_speed";s:1:"0";s:5:"title";s:0:"";s:11:"orientation";s:1:"0";s:8:"keywords";a:0:{}s:3:"alt";s:0:"";}}'),
(89, 32, '_wp_attached_file', '2026/10/avatars-avatar-meena.jpg'),
(90, 32, '_renewplus_asset', 'avatars/avatar-meena.jpg'),
(91, 32, '_wp_attachment_image_alt', 'Avatar Meena'),
(92, 32, '_wp_attachment_metadata', 'a:6:{s:5:"width";i:128;s:6:"height";i:128;s:4:"file";s:32:"2026/10/avatars-avatar-meena.jpg";s:8:"filesize";i:4753;s:5:"sizes";a:0:{}s:10:"image_meta";a:13:{s:8:"aperture";s:1:"0";s:6:"credit";s:0:"";s:6:"camera";s:0:"";s:7:"caption";s:0:"";s:17:"created_timestamp";s:1:"0";s:9:"copyright";s:0:"";s:12:"focal_length";s:1:"0";s:3:"iso";s:1:"0";s:13:"shutter_speed";s:1:"0";s:5:"title";s:0:"";s:11:"orientation";s:1:"0";s:8:"keywords";a:0:{}s:3:"alt";s:0:"";}}'),
(93, 33, '_wp_attached_file', '2026/10/avatars-avatar-priya.jpg'),
(94, 33, '_renewplus_asset', 'avatars/avatar-priya.jpg'),
(95, 33, '_wp_attachment_image_alt', 'Avatar Priya'),
(96, 33, '_wp_attachment_metadata', 'a:6:{s:5:"width";i:128;s:6:"height";i:128;s:4:"file";s:32:"2026/10/avatars-avatar-priya.jpg";s:8:"filesize";i:6042;s:5:"sizes";a:0:{}s:10:"image_meta";a:13:{s:8:"aperture";s:1:"0";s:6:"credit";s:0:"";s:6:"camera";s:0:"";s:7:"caption";s:0:"";s:17:"created_timestamp";s:1:"0";s:9:"copyright";s:0:"";s:12:"focal_length";s:1:"0";s:3:"iso";s:1:"0";s:13:"shutter_speed";s:1:"0";s:5:"title";s:0:"";s:11:"orientation";s:1:"0";s:8:"keywords";a:0:{}s:3:"alt";s:0:"";}}'),
(97, 34, '_wp_attached_file', '2026/10/avatars-avatar-ramesh.jpg'),
(98, 34, '_renewplus_asset', 'avatars/avatar-ramesh.jpg'),
(99, 34, '_wp_attachment_image_alt', 'Avatar Ramesh'),
(100, 34, '_wp_attachment_metadata', 'a:6:{s:5:"width";i:128;s:6:"height";i:128;s:4:"file";s:33:"2026/10/avatars-avatar-ramesh.jpg";s:8:"filesize";i:4881;s:5:"sizes";a:0:{}s:10:"image_meta";a:13:{s:8:"aperture";s:1:"0";s:6:"credit";s:0:"";s:6:"camera";s:0:"";s:7:"caption";s:0:"";s:17:"created_timestamp";s:1:"0";s:9:"copyright";s:0:"";s:12:"focal_length";s:1:"0";s:3:"iso";s:1:"0";s:13:"shutter_speed";s:1:"0";s:5:"title";s:0:"";s:11:"orientation";s:1:"0";s:8:"keywords";a:0:{}s:3:"alt";s:0:"";}}'),
(101, 35, '_wp_attached_file', '2026/10/awards-award-1.png'),
(102, 35, '_renewplus_asset', 'awards/award-1.png'),
(103, 35, '_wp_attachment_image_alt', 'Award 1'),
(104, 35, '_wp_attachment_metadata', 'a:6:{s:5:"width";i:199;s:6:"height";i:149;s:4:"file";s:26:"2026/10/awards-award-1.png";s:8:"filesize";i:39976;s:5:"sizes";a:1:{s:9:"thumbnail";a:5:{s:4:"file";s:26:"awards-award-1-150x149.png";s:5:"width";i:150;s:6:"height";i:149;s:9:"mime-type";s:9:"image/png";s:8:"filesize";i:37604;}}s:10:"image_meta";a:13:{s:8:"aperture";s:1:"0";s:6:"credit";s:0:"";s:6:"camera";s:0:"";s:7:"caption";s:0:"";s:17:"created_timestamp";s:1:"0";s:9:"copyright";s:0:"";s:12:"focal_length";s:1:"0";s:3:"iso";s:1:"0";s:13:"shutter_speed";s:1:"0";s:5:"title";s:0:"";s:11:"orientation";s:1:"0";s:8:"keywords";a:0:{}s:3:"alt";s:0:"";}}'),
(105, 36, '_wp_attached_file', '2026/10/awards-award-2.png') ;
INSERT INTO `rp_postmeta` ( `meta_id`, `post_id`, `meta_key`, `meta_value`) VALUES
(106, 36, '_renewplus_asset', 'awards/award-2.png'),
(107, 36, '_wp_attachment_image_alt', 'Award 2'),
(108, 36, '_wp_attachment_metadata', 'a:6:{s:5:"width";i:199;s:6:"height";i:149;s:4:"file";s:26:"2026/10/awards-award-2.png";s:8:"filesize";i:29536;s:5:"sizes";a:1:{s:9:"thumbnail";a:5:{s:4:"file";s:26:"awards-award-2-150x149.png";s:5:"width";i:150;s:6:"height";i:149;s:9:"mime-type";s:9:"image/png";s:8:"filesize";i:24678;}}s:10:"image_meta";a:13:{s:8:"aperture";s:1:"0";s:6:"credit";s:0:"";s:6:"camera";s:0:"";s:7:"caption";s:0:"";s:17:"created_timestamp";s:1:"0";s:9:"copyright";s:0:"";s:12:"focal_length";s:1:"0";s:3:"iso";s:1:"0";s:13:"shutter_speed";s:1:"0";s:5:"title";s:0:"";s:11:"orientation";s:1:"0";s:8:"keywords";a:0:{}s:3:"alt";s:0:"";}}'),
(109, 37, '_wp_attached_file', '2026/10/awards-award-3.png'),
(110, 37, '_renewplus_asset', 'awards/award-3.png'),
(111, 37, '_wp_attachment_image_alt', 'Award 3'),
(112, 37, '_wp_attachment_metadata', 'a:6:{s:5:"width";i:199;s:6:"height";i:149;s:4:"file";s:26:"2026/10/awards-award-3.png";s:8:"filesize";i:38243;s:5:"sizes";a:1:{s:9:"thumbnail";a:5:{s:4:"file";s:26:"awards-award-3-150x149.png";s:5:"width";i:150;s:6:"height";i:149;s:9:"mime-type";s:9:"image/png";s:8:"filesize";i:34968;}}s:10:"image_meta";a:13:{s:8:"aperture";s:1:"0";s:6:"credit";s:0:"";s:6:"camera";s:0:"";s:7:"caption";s:0:"";s:17:"created_timestamp";s:1:"0";s:9:"copyright";s:0:"";s:12:"focal_length";s:1:"0";s:3:"iso";s:1:"0";s:13:"shutter_speed";s:1:"0";s:5:"title";s:0:"";s:11:"orientation";s:1:"0";s:8:"keywords";a:0:{}s:3:"alt";s:0:"";}}'),
(113, 38, '_wp_attached_file', '2026/10/awards-award-4.png'),
(114, 38, '_renewplus_asset', 'awards/award-4.png'),
(115, 38, '_wp_attachment_image_alt', 'Award 4'),
(116, 38, '_wp_attachment_metadata', 'a:6:{s:5:"width";i:199;s:6:"height";i:149;s:4:"file";s:26:"2026/10/awards-award-4.png";s:8:"filesize";i:32929;s:5:"sizes";a:1:{s:9:"thumbnail";a:5:{s:4:"file";s:26:"awards-award-4-150x149.png";s:5:"width";i:150;s:6:"height";i:149;s:9:"mime-type";s:9:"image/png";s:8:"filesize";i:29545;}}s:10:"image_meta";a:13:{s:8:"aperture";s:1:"0";s:6:"credit";s:0:"";s:6:"camera";s:0:"";s:7:"caption";s:0:"";s:17:"created_timestamp";s:1:"0";s:9:"copyright";s:0:"";s:12:"focal_length";s:1:"0";s:3:"iso";s:1:"0";s:13:"shutter_speed";s:1:"0";s:5:"title";s:0:"";s:11:"orientation";s:1:"0";s:8:"keywords";a:0:{}s:3:"alt";s:0:"";}}'),
(117, 39, '_wp_attached_file', '2026/10/awards-award-5.png'),
(118, 39, '_renewplus_asset', 'awards/award-5.png'),
(119, 39, '_wp_attachment_image_alt', 'Award 5'),
(120, 39, '_wp_attachment_metadata', 'a:6:{s:5:"width";i:199;s:6:"height";i:149;s:4:"file";s:26:"2026/10/awards-award-5.png";s:8:"filesize";i:36485;s:5:"sizes";a:1:{s:9:"thumbnail";a:5:{s:4:"file";s:26:"awards-award-5-150x149.png";s:5:"width";i:150;s:6:"height";i:149;s:9:"mime-type";s:9:"image/png";s:8:"filesize";i:32839;}}s:10:"image_meta";a:13:{s:8:"aperture";s:1:"0";s:6:"credit";s:0:"";s:6:"camera";s:0:"";s:7:"caption";s:0:"";s:17:"created_timestamp";s:1:"0";s:9:"copyright";s:0:"";s:12:"focal_length";s:1:"0";s:3:"iso";s:1:"0";s:13:"shutter_speed";s:1:"0";s:5:"title";s:0:"";s:11:"orientation";s:1:"0";s:8:"keywords";a:0:{}s:3:"alt";s:0:"";}}'),
(121, 40, '_wp_attached_file', '2026/10/awards-award-6.png'),
(122, 40, '_renewplus_asset', 'awards/award-6.png'),
(123, 40, '_wp_attachment_image_alt', 'Award 6'),
(124, 40, '_wp_attachment_metadata', 'a:6:{s:5:"width";i:199;s:6:"height";i:149;s:4:"file";s:26:"2026/10/awards-award-6.png";s:8:"filesize";i:31329;s:5:"sizes";a:1:{s:9:"thumbnail";a:5:{s:4:"file";s:26:"awards-award-6-150x149.png";s:5:"width";i:150;s:6:"height";i:149;s:9:"mime-type";s:9:"image/png";s:8:"filesize";i:26802;}}s:10:"image_meta";a:13:{s:8:"aperture";s:1:"0";s:6:"credit";s:0:"";s:6:"camera";s:0:"";s:7:"caption";s:0:"";s:17:"created_timestamp";s:1:"0";s:9:"copyright";s:0:"";s:12:"focal_length";s:1:"0";s:3:"iso";s:1:"0";s:13:"shutter_speed";s:1:"0";s:5:"title";s:0:"";s:11:"orientation";s:1:"0";s:8:"keywords";a:0:{}s:3:"alt";s:0:"";}}'),
(125, 41, '_wp_attached_file', '2026/10/awards-award-7.png'),
(126, 41, '_renewplus_asset', 'awards/award-7.png'),
(127, 41, '_wp_attachment_image_alt', 'Award 7'),
(128, 41, '_wp_attachment_metadata', 'a:6:{s:5:"width";i:199;s:6:"height";i:149;s:4:"file";s:26:"2026/10/awards-award-7.png";s:8:"filesize";i:39700;s:5:"sizes";a:1:{s:9:"thumbnail";a:5:{s:4:"file";s:26:"awards-award-7-150x149.png";s:5:"width";i:150;s:6:"height";i:149;s:9:"mime-type";s:9:"image/png";s:8:"filesize";i:38043;}}s:10:"image_meta";a:13:{s:8:"aperture";s:1:"0";s:6:"credit";s:0:"";s:6:"camera";s:0:"";s:7:"caption";s:0:"";s:17:"created_timestamp";s:1:"0";s:9:"copyright";s:0:"";s:12:"focal_length";s:1:"0";s:3:"iso";s:1:"0";s:13:"shutter_speed";s:1:"0";s:5:"title";s:0:"";s:11:"orientation";s:1:"0";s:8:"keywords";a:0:{}s:3:"alt";s:0:"";}}'),
(129, 42, '_wp_attached_file', '2026/10/awards-award-8.png'),
(130, 42, '_renewplus_asset', 'awards/award-8.png'),
(131, 42, '_wp_attachment_image_alt', 'Award 8'),
(132, 42, '_wp_attachment_metadata', 'a:6:{s:5:"width";i:199;s:6:"height";i:149;s:4:"file";s:26:"2026/10/awards-award-8.png";s:8:"filesize";i:38363;s:5:"sizes";a:1:{s:9:"thumbnail";a:5:{s:4:"file";s:26:"awards-award-8-150x149.png";s:5:"width";i:150;s:6:"height";i:149;s:9:"mime-type";s:9:"image/png";s:8:"filesize";i:35105;}}s:10:"image_meta";a:13:{s:8:"aperture";s:1:"0";s:6:"credit";s:0:"";s:6:"camera";s:0:"";s:7:"caption";s:0:"";s:17:"created_timestamp";s:1:"0";s:9:"copyright";s:0:"";s:12:"focal_length";s:1:"0";s:3:"iso";s:1:"0";s:13:"shutter_speed";s:1:"0";s:5:"title";s:0:"";s:11:"orientation";s:1:"0";s:8:"keywords";a:0:{}s:3:"alt";s:0:"";}}'),
(133, 43, '_wp_attached_file', '2026/10/awards-award-placeholder.svg'),
(134, 43, '_renewplus_asset', 'awards/award-placeholder.svg'),
(135, 43, '_wp_attachment_image_alt', 'Award Placeholder'),
(136, 44, '_wp_attached_file', '2026/10/banners-banner-bottom.webp'),
(137, 44, '_renewplus_asset', 'banners/banner-bottom.webp'),
(138, 44, '_wp_attachment_image_alt', 'Banner Bottom'),
(139, 44, '_wp_attachment_metadata', 'a:6:{s:5:"width";i:512;s:6:"height";i:285;s:4:"file";s:34:"2026/10/banners-banner-bottom.webp";s:8:"filesize";i:8076;s:5:"sizes";a:2:{s:6:"medium";a:5:{s:4:"file";s:34:"banners-banner-bottom-300x167.webp";s:5:"width";i:300;s:6:"height";i:167;s:9:"mime-type";s:10:"image/webp";s:8:"filesize";i:4218;}s:9:"thumbnail";a:5:{s:4:"file";s:34:"banners-banner-bottom-150x150.webp";s:5:"width";i:150;s:6:"height";i:150;s:9:"mime-type";s:10:"image/webp";s:8:"filesize";i:2114;}}s:10:"image_meta";a:13:{s:8:"aperture";s:1:"0";s:6:"credit";s:0:"";s:6:"camera";s:0:"";s:7:"caption";s:0:"";s:17:"created_timestamp";s:1:"0";s:9:"copyright";s:0:"";s:12:"focal_length";s:1:"0";s:3:"iso";s:1:"0";s:13:"shutter_speed";s:1:"0";s:5:"title";s:0:"";s:11:"orientation";s:1:"0";s:8:"keywords";a:0:{}s:3:"alt";s:0:"";}}'),
(140, 45, '_wp_attached_file', '2026/10/banners-banner-main.webp'),
(141, 45, '_renewplus_asset', 'banners/banner-main.webp'),
(142, 45, '_wp_attachment_image_alt', 'Banner Main'),
(143, 45, '_wp_attachment_metadata', 'a:6:{s:5:"width";i:512;s:6:"height";i:285;s:4:"file";s:32:"2026/10/banners-banner-main.webp";s:8:"filesize";i:12930;s:5:"sizes";a:2:{s:6:"medium";a:5:{s:4:"file";s:32:"banners-banner-main-300x167.webp";s:5:"width";i:300;s:6:"height";i:167;s:9:"mime-type";s:10:"image/webp";s:8:"filesize";i:6730;}s:9:"thumbnail";a:5:{s:4:"file";s:32:"banners-banner-main-150x150.webp";s:5:"width";i:150;s:6:"height";i:150;s:9:"mime-type";s:10:"image/webp";s:8:"filesize";i:3870;}}s:10:"image_meta";a:13:{s:8:"aperture";s:1:"0";s:6:"credit";s:0:"";s:6:"camera";s:0:"";s:7:"caption";s:0:"";s:17:"created_timestamp";s:1:"0";s:9:"copyright";s:0:"";s:12:"focal_length";s:1:"0";s:3:"iso";s:1:"0";s:13:"shutter_speed";s:1:"0";s:5:"title";s:0:"";s:11:"orientation";s:1:"0";s:8:"keywords";a:0:{}s:3:"alt";s:0:"";}}'),
(144, 46, '_wp_attached_file', '2026/10/banners-cta.jpg'),
(145, 46, '_renewplus_asset', 'banners/cta.jpg'),
(146, 46, '_wp_attachment_image_alt', 'Cta'),
(147, 46, '_wp_attachment_metadata', 'a:6:{s:5:"width";i:651;s:6:"height";i:768;s:4:"file";s:23:"2026/10/banners-cta.jpg";s:8:"filesize";i:67323;s:5:"sizes";a:2:{s:6:"medium";a:5:{s:4:"file";s:23:"banners-cta-254x300.jpg";s:5:"width";i:254;s:6:"height";i:300;s:9:"mime-type";s:10:"image/jpeg";s:8:"filesize";i:13565;}s:9:"thumbnail";a:5:{s:4:"file";s:23:"banners-cta-150x150.jpg";s:5:"width";i:150;s:6:"height";i:150;s:9:"mime-type";s:10:"image/jpeg";s:8:"filesize";i:6219;}}s:10:"image_meta";a:13:{s:8:"aperture";s:1:"0";s:6:"credit";s:0:"";s:6:"camera";s:0:"";s:7:"caption";s:0:"";s:17:"created_timestamp";s:1:"0";s:9:"copyright";s:0:"";s:12:"focal_length";s:1:"0";s:3:"iso";s:1:"0";s:13:"shutter_speed";s:1:"0";s:5:"title";s:0:"";s:11:"orientation";s:1:"0";s:8:"keywords";a:0:{}s:3:"alt";s:0:"";}}'),
(148, 47, '_wp_attached_file', '2026/10/banners-hero-1.jpg'),
(149, 47, '_renewplus_asset', 'banners/hero-1.jpg'),
(150, 47, '_wp_attachment_image_alt', 'Hero 1'),
(151, 47, '_wp_attachment_metadata', 'a:6:{s:5:"width";i:780;s:6:"height";i:420;s:4:"file";s:26:"2026/10/banners-hero-1.jpg";s:8:"filesize";i:88229;s:5:"sizes";a:3:{s:6:"medium";a:5:{s:4:"file";s:26:"banners-hero-1-300x162.jpg";s:5:"width";i:300;s:6:"height";i:162;s:9:"mime-type";s:10:"image/jpeg";s:8:"filesize";i:13638;}s:9:"thumbnail";a:5:{s:4:"file";s:26:"banners-hero-1-150x150.jpg";s:5:"width";i:150;s:6:"height";i:150;s:9:"mime-type";s:10:"image/jpeg";s:8:"filesize";i:6730;}s:12:"medium_large";a:5:{s:4:"file";s:26:"banners-hero-1-768x414.jpg";s:5:"width";i:768;s:6:"height";i:414;s:9:"mime-type";s:10:"image/jpeg";s:8:"filesize";i:53060;}}s:10:"image_meta";a:13:{s:8:"aperture";s:1:"0";s:6:"credit";s:0:"";s:6:"camera";s:0:"";s:7:"caption";s:0:"";s:17:"created_timestamp";s:1:"0";s:9:"copyright";s:0:"";s:12:"focal_length";s:1:"0";s:3:"iso";s:1:"0";s:13:"shutter_speed";s:1:"0";s:5:"title";s:0:"";s:11:"orientation";s:1:"0";s:8:"keywords";a:0:{}s:3:"alt";s:0:"";}}'),
(152, 48, '_wp_attached_file', '2026/10/banners-hero-slide-1.jpg'),
(153, 48, '_renewplus_asset', 'banners/hero-slide-1.jpg'),
(154, 48, '_wp_attachment_image_alt', 'Hero Slide 1'),
(155, 48, '_wp_attachment_metadata', 'a:6:{s:5:"width";i:780;s:6:"height";i:370;s:4:"file";s:32:"2026/10/banners-hero-slide-1.jpg";s:8:"filesize";i:78962;s:5:"sizes";a:3:{s:6:"medium";a:5:{s:4:"file";s:32:"banners-hero-slide-1-300x142.jpg";s:5:"width";i:300;s:6:"height";i:142;s:9:"mime-type";s:10:"image/jpeg";s:8:"filesize";i:12305;}s:9:"thumbnail";a:5:{s:4:"file";s:32:"banners-hero-slide-1-150x150.jpg";s:5:"width";i:150;s:6:"height";i:150;s:9:"mime-type";s:10:"image/jpeg";s:8:"filesize";i:6691;}s:12:"medium_large";a:5:{s:4:"file";s:32:"banners-hero-slide-1-768x364.jpg";s:5:"width";i:768;s:6:"height";i:364;s:9:"mime-type";s:10:"image/jpeg";s:8:"filesize";i:47824;}}s:10:"image_meta";a:13:{s:8:"aperture";s:1:"0";s:6:"credit";s:0:"";s:6:"camera";s:0:"";s:7:"caption";s:0:"";s:17:"created_timestamp";s:1:"0";s:9:"copyright";s:0:"";s:12:"focal_length";s:1:"0";s:3:"iso";s:1:"0";s:13:"shutter_speed";s:1:"0";s:5:"title";s:0:"";s:11:"orientation";s:1:"0";s:8:"keywords";a:0:{}s:3:"alt";s:0:"";}}'),
(156, 49, '_wp_attached_file', '2026/10/banners-hero-slide-2.jpg'),
(157, 49, '_renewplus_asset', 'banners/hero-slide-2.jpg'),
(158, 49, '_wp_attachment_image_alt', 'Hero Slide 2'),
(159, 49, '_wp_attachment_metadata', 'a:6:{s:5:"width";i:780;s:6:"height";i:360;s:4:"file";s:32:"2026/10/banners-hero-slide-2.jpg";s:8:"filesize";i:71443;s:5:"sizes";a:3:{s:6:"medium";a:5:{s:4:"file";s:32:"banners-hero-slide-2-300x138.jpg";s:5:"width";i:300;s:6:"height";i:138;s:9:"mime-type";s:10:"image/jpeg";s:8:"filesize";i:11598;}s:9:"thumbnail";a:5:{s:4:"file";s:32:"banners-hero-slide-2-150x150.jpg";s:5:"width";i:150;s:6:"height";i:150;s:9:"mime-type";s:10:"image/jpeg";s:8:"filesize";i:6774;}s:12:"medium_large";a:5:{s:4:"file";s:32:"banners-hero-slide-2-768x354.jpg";s:5:"width";i:768;s:6:"height";i:354;s:9:"mime-type";s:10:"image/jpeg";s:8:"filesize";i:44456;}}s:10:"image_meta";a:13:{s:8:"aperture";s:1:"0";s:6:"credit";s:0:"";s:6:"camera";s:0:"";s:7:"caption";s:0:"";s:17:"created_timestamp";s:1:"0";s:9:"copyright";s:0:"";s:12:"focal_length";s:1:"0";s:3:"iso";s:1:"0";s:13:"shutter_speed";s:1:"0";s:5:"title";s:0:"";s:11:"orientation";s:1:"0";s:8:"keywords";a:0:{}s:3:"alt";s:0:"";}}'),
(160, 50, '_wp_attached_file', '2026/10/banners-hero-slide-3.jpg'),
(161, 50, '_renewplus_asset', 'banners/hero-slide-3.jpg'),
(162, 50, '_wp_attachment_image_alt', 'Hero Slide 3'),
(163, 50, '_wp_attachment_metadata', 'a:6:{s:5:"width";i:780;s:6:"height";i:350;s:4:"file";s:32:"2026/10/banners-hero-slide-3.jpg";s:8:"filesize";i:65709;s:5:"sizes";a:3:{s:6:"medium";a:5:{s:4:"file";s:32:"banners-hero-slide-3-300x135.jpg";s:5:"width";i:300;s:6:"height";i:135;s:9:"mime-type";s:10:"image/jpeg";s:8:"filesize";i:11108;}s:9:"thumbnail";a:5:{s:4:"file";s:32:"banners-hero-slide-3-150x150.jpg";s:5:"width";i:150;s:6:"height";i:150;s:9:"mime-type";s:10:"image/jpeg";s:8:"filesize";i:6352;}s:12:"medium_large";a:5:{s:4:"file";s:32:"banners-hero-slide-3-768x345.jpg";s:5:"width";i:768;s:6:"height";i:345;s:9:"mime-type";s:10:"image/jpeg";s:8:"filesize";i:41289;}}s:10:"image_meta";a:13:{s:8:"aperture";s:1:"0";s:6:"credit";s:0:"";s:6:"camera";s:0:"";s:7:"caption";s:0:"";s:17:"created_timestamp";s:1:"0";s:9:"copyright";s:0:"";s:12:"focal_length";s:1:"0";s:3:"iso";s:1:"0";s:13:"shutter_speed";s:1:"0";s:5:"title";s:0:"";s:11:"orientation";s:1:"0";s:8:"keywords";a:0:{}s:3:"alt";s:0:"";}}'),
(164, 51, '_wp_attached_file', '2026/10/banners-hero.jpg'),
(165, 51, '_renewplus_asset', 'banners/hero.jpg'),
(166, 51, '_wp_attachment_image_alt', 'Hero'),
(167, 51, '_wp_attachment_metadata', 'a:6:{s:5:"width";i:954;s:6:"height";i:766;s:4:"file";s:24:"2026/10/banners-hero.jpg";s:8:"filesize";i:114378;s:5:"sizes";a:3:{s:6:"medium";a:5:{s:4:"file";s:24:"banners-hero-300x241.jpg";s:5:"width";i:300;s:6:"height";i:241;s:9:"mime-type";s:10:"image/jpeg";s:8:"filesize";i:16152;}s:9:"thumbnail";a:5:{s:4:"file";s:24:"banners-hero-150x150.jpg";s:5:"width";i:150;s:6:"height";i:150;s:9:"mime-type";s:10:"image/jpeg";s:8:"filesize";i:7174;}s:12:"medium_large";a:5:{s:4:"file";s:24:"banners-hero-768x617.jpg";s:5:"width";i:768;s:6:"height";i:617;s:9:"mime-type";s:10:"image/jpeg";s:8:"filesize";i:58263;}}s:10:"image_meta";a:13:{s:8:"aperture";s:1:"0";s:6:"credit";s:0:"";s:6:"camera";s:0:"";s:7:"caption";s:0:"";s:17:"created_timestamp";s:1:"0";s:9:"copyright";s:0:"";s:12:"focal_length";s:1:"0";s:3:"iso";s:1:"0";s:13:"shutter_speed";s:1:"0";s:5:"title";s:0:"";s:11:"orientation";s:1:"0";s:8:"keywords";a:0:{}s:3:"alt";s:0:"";}}'),
(168, 52, '_wp_attached_file', '2026/10/brand-logo-3d.png'),
(169, 52, '_renewplus_asset', 'brand/logo-3d.png'),
(170, 52, '_wp_attachment_image_alt', 'Logo 3d'),
(171, 52, '_wp_attachment_metadata', 'a:6:{s:5:"width";i:200;s:6:"height";i:200;s:4:"file";s:25:"2026/10/brand-logo-3d.png";s:8:"filesize";i:59921;s:5:"sizes";a:1:{s:9:"thumbnail";a:5:{s:4:"file";s:25:"brand-logo-3d-150x150.png";s:5:"width";i:150;s:6:"height";i:150;s:9:"mime-type";s:9:"image/png";s:8:"filesize";i:37798;}}s:10:"image_meta";a:13:{s:8:"aperture";s:1:"0";s:6:"credit";s:0:"";s:6:"camera";s:0:"";s:7:"caption";s:0:"";s:17:"created_timestamp";s:1:"0";s:9:"copyright";s:0:"";s:12:"focal_length";s:1:"0";s:3:"iso";s:1:"0";s:13:"shutter_speed";s:1:"0";s:5:"title";s:0:"";s:11:"orientation";s:1:"0";s:8:"keywords";a:0:{}s:3:"alt";s:0:"";}}'),
(172, 53, '_wp_attached_file', '2026/10/brand-logo-renew-scaled.png'),
(173, 53, '_renewplus_asset', 'brand/logo-renew.png'),
(174, 53, '_wp_attachment_image_alt', 'Logo Renew'),
(175, 53, '_wp_attachment_metadata', 'a:7:{s:5:"width";i:2560;s:6:"height";i:721;s:4:"file";s:35:"2026/10/brand-logo-renew-scaled.png";s:8:"filesize";i:676863;s:5:"sizes";a:6:{s:6:"medium";a:5:{s:4:"file";s:27:"brand-logo-renew-300x85.png";s:5:"width";i:300;s:6:"height";i:85;s:9:"mime-type";s:9:"image/png";s:8:"filesize";i:23420;}s:5:"large";a:5:{s:4:"file";s:29:"brand-logo-renew-1024x288.png";s:5:"width";i:1024;s:6:"height";i:288;s:9:"mime-type";s:9:"image/png";s:8:"filesize";i:142477;}s:9:"thumbnail";a:5:{s:4:"file";s:28:"brand-logo-renew-150x150.png";s:5:"width";i:150;s:6:"height";i:150;s:9:"mime-type";s:9:"image/png";s:8:"filesize";i:15007;}s:12:"medium_large";a:5:{s:4:"file";s:28:"brand-logo-renew-768x216.png";s:5:"width";i:768;s:6:"height";i:216;s:9:"mime-type";s:9:"image/png";s:8:"filesize";i:89930;}s:9:"1536x1536";a:5:{s:4:"file";s:29:"brand-logo-renew-1536x433.png";s:5:"width";i:1536;s:6:"height";i:433;s:9:"mime-type";s:9:"image/png";s:8:"filesize";i:278537;}s:9:"2048x2048";a:5:{s:4:"file";s:29:"brand-logo-renew-2048x577.png";s:5:"width";i:2048;s:6:"height";i:577;s:9:"mime-type";s:9:"image/png";s:8:"filesize";i:458877;}}s:10:"image_meta";a:13:{s:8:"aperture";s:1:"0";s:6:"credit";s:0:"";s:6:"camera";s:0:"";s:7:"caption";s:0:"";s:17:"created_timestamp";s:1:"0";s:9:"copyright";s:0:"";s:12:"focal_length";s:1:"0";s:3:"iso";s:1:"0";s:13:"shutter_speed";s:1:"0";s:5:"title";s:0:"";s:11:"orientation";s:1:"0";s:8:"keywords";a:0:{}s:3:"alt";s:0:"";}s:14:"original_image";s:20:"brand-logo-renew.png";}'),
(176, 54, '_wp_attached_file', '2026/10/brand-logo-renew_v1.png'),
(177, 54, '_renewplus_asset', 'brand/logo-renew_v1.png'),
(178, 54, '_wp_attachment_image_alt', 'Logo Renew V1'),
(179, 54, '_wp_attachment_metadata', 'a:6:{s:5:"width";i:900;s:6:"height";i:773;s:4:"file";s:31:"2026/10/brand-logo-renew_v1.png";s:8:"filesize";i:298678;s:5:"sizes";a:3:{s:6:"medium";a:5:{s:4:"file";s:31:"brand-logo-renew_v1-300x258.png";s:5:"width";i:300;s:6:"height";i:258;s:9:"mime-type";s:9:"image/png";s:8:"filesize";i:44938;}s:9:"thumbnail";a:5:{s:4:"file";s:31:"brand-logo-renew_v1-150x150.png";s:5:"width";i:150;s:6:"height";i:150;s:9:"mime-type";s:9:"image/png";s:8:"filesize";i:19996;}s:12:"medium_large";a:5:{s:4:"file";s:31:"brand-logo-renew_v1-768x660.png";s:5:"width";i:768;s:6:"height";i:660;s:9:"mime-type";s:9:"image/png";s:8:"filesize";i:200132;}}s:10:"image_meta";a:13:{s:8:"aperture";s:1:"0";s:6:"credit";s:0:"";s:6:"camera";s:0:"";s:7:"caption";s:0:"";s:17:"created_timestamp";s:1:"0";s:9:"copyright";s:0:"";s:12:"focal_length";s:1:"0";s:3:"iso";s:1:"0";s:13:"shutter_speed";s:1:"0";s:5:"title";s:0:"";s:11:"orientation";s:1:"0";s:8:"keywords";a:0:{}s:3:"alt";s:0:"";}}'),
(180, 55, '_wp_attached_file', '2026/10/brand-logo-renew_v2-scaled.png'),
(181, 55, '_renewplus_asset', 'brand/logo-renew_v2.png'),
(182, 55, '_wp_attachment_image_alt', 'Logo Renew V2'),
(183, 55, '_wp_attachment_metadata', 'a:7:{s:5:"width";i:2560;s:6:"height";i:1021;s:4:"file";s:38:"2026/10/brand-logo-renew_v2-scaled.png";s:8:"filesize";i:519132;s:5:"sizes";a:6:{s:6:"medium";a:5:{s:4:"file";s:31:"brand-logo-renew_v2-300x120.png";s:5:"width";i:300;s:6:"height";i:120;s:9:"mime-type";s:9:"image/png";s:8:"filesize";i:19497;}s:5:"large";a:5:{s:4:"file";s:32:"brand-logo-renew_v2-1024x409.png";s:5:"width";i:1024;s:6:"height";i:409;s:9:"mime-type";s:9:"image/png";s:8:"filesize";i:125640;}s:9:"thumbnail";a:5:{s:4:"file";s:31:"brand-logo-renew_v2-150x150.png";s:5:"width";i:150;s:6:"height";i:150;s:9:"mime-type";s:9:"image/png";s:8:"filesize";i:9331;}s:12:"medium_large";a:5:{s:4:"file";s:31:"brand-logo-renew_v2-768x306.png";s:5:"width";i:768;s:6:"height";i:306;s:9:"mime-type";s:9:"image/png";s:8:"filesize";i:79455;}s:9:"1536x1536";a:5:{s:4:"file";s:32:"brand-logo-renew_v2-1536x613.png";s:5:"width";i:1536;s:6:"height";i:613;s:9:"mime-type";s:9:"image/png";s:8:"filesize";i:240573;}s:9:"2048x2048";a:5:{s:4:"file";s:32:"brand-logo-renew_v2-2048x817.png";s:5:"width";i:2048;s:6:"height";i:817;s:9:"mime-type";s:9:"image/png";s:8:"filesize";i:374787;}}s:10:"image_meta";a:13:{s:8:"aperture";s:1:"0";s:6:"credit";s:0:"";s:6:"camera";s:0:"";s:7:"caption";s:0:"";s:17:"created_timestamp";s:1:"0";s:9:"copyright";s:0:"";s:12:"focal_length";s:1:"0";s:3:"iso";s:1:"0";s:13:"shutter_speed";s:1:"0";s:5:"title";s:0:"";s:11:"orientation";s:1:"0";s:8:"keywords";a:0:{}s:3:"alt";s:0:"";}s:14:"original_image";s:23:"brand-logo-renew_v2.png";}'),
(184, 56, '_wp_attached_file', '2026/10/brand-logo.png'),
(185, 56, '_renewplus_asset', 'brand/logo.png'),
(186, 56, '_wp_attachment_image_alt', 'Logo'),
(187, 56, '_wp_attachment_metadata', 'a:6:{s:5:"width";i:185;s:6:"height";i:75;s:4:"file";s:22:"2026/10/brand-logo.png";s:8:"filesize";i:17772;s:5:"sizes";a:1:{s:9:"thumbnail";a:5:{s:4:"file";s:21:"brand-logo-150x75.png";s:5:"width";i:150;s:6:"height";i:75;s:9:"mime-type";s:9:"image/png";s:8:"filesize";i:17754;}}s:10:"image_meta";a:13:{s:8:"aperture";s:1:"0";s:6:"credit";s:0:"";s:6:"camera";s:0:"";s:7:"caption";s:0:"";s:17:"created_timestamp";s:1:"0";s:9:"copyright";s:0:"";s:12:"focal_length";s:1:"0";s:3:"iso";s:1:"0";s:13:"shutter_speed";s:1:"0";s:5:"title";s:0:"";s:11:"orientation";s:1:"0";s:8:"keywords";a:0:{}s:3:"alt";s:0:"";}}'),
(188, 57, '_wp_attached_file', '2026/10/brand-mood-1.svg'),
(189, 57, '_renewplus_asset', 'brand/mood-1.svg'),
(190, 57, '_wp_attachment_image_alt', 'Mood 1'),
(191, 58, '_wp_attached_file', '2026/10/brand-mood-2.svg'),
(192, 58, '_renewplus_asset', 'brand/mood-2.svg'),
(193, 58, '_wp_attachment_image_alt', 'Mood 2'),
(194, 59, '_wp_attached_file', '2026/10/brand-mood-3.svg'),
(195, 59, '_renewplus_asset', 'brand/mood-3.svg'),
(196, 59, '_wp_attachment_image_alt', 'Mood 3'),
(197, 60, '_wp_attached_file', '2026/10/brand-renew-logo.png'),
(198, 60, '_renewplus_asset', 'brand/renew+ logo.png'),
(199, 60, '_wp_attachment_image_alt', 'Renew Logo'),
(200, 60, '_wp_attachment_metadata', 'a:6:{s:5:"width";i:447;s:6:"height";i:447;s:4:"file";s:28:"2026/10/brand-renew-logo.png";s:8:"filesize";i:24702;s:5:"sizes";a:2:{s:6:"medium";a:5:{s:4:"file";s:28:"brand-renew-logo-300x300.png";s:5:"width";i:300;s:6:"height";i:300;s:9:"mime-type";s:9:"image/png";s:8:"filesize";i:44997;}s:9:"thumbnail";a:5:{s:4:"file";s:28:"brand-renew-logo-150x150.png";s:5:"width";i:150;s:6:"height";i:150;s:9:"mime-type";s:9:"image/png";s:8:"filesize";i:15194;}}s:10:"image_meta";a:13:{s:8:"aperture";s:1:"0";s:6:"credit";s:0:"";s:6:"camera";s:0:"";s:7:"caption";s:0:"";s:17:"created_timestamp";s:1:"0";s:9:"copyright";s:0:"";s:12:"focal_length";s:1:"0";s:3:"iso";s:1:"0";s:13:"shutter_speed";s:1:"0";s:5:"title";s:0:"";s:11:"orientation";s:1:"0";s:8:"keywords";a:0:{}s:3:"alt";s:0:"";}}'),
(201, 61, '_wp_attached_file', '2026/10/brand-smile.svg'),
(202, 61, '_renewplus_asset', 'brand/smile.svg'),
(203, 61, '_wp_attachment_image_alt', 'Smile'),
(204, 62, '_wp_attached_file', '2026/10/brand-smileys-amazed.svg'),
(205, 62, '_renewplus_asset', 'brand/smileys/amazed.svg') ;
INSERT INTO `rp_postmeta` ( `meta_id`, `post_id`, `meta_key`, `meta_value`) VALUES
(206, 62, '_wp_attachment_image_alt', 'Amazed'),
(207, 63, '_wp_attached_file', '2026/10/brand-smileys-calm.svg'),
(208, 63, '_renewplus_asset', 'brand/smileys/calm.svg'),
(209, 63, '_wp_attachment_image_alt', 'Calm'),
(210, 64, '_wp_attached_file', '2026/10/brand-smileys-concerned.svg'),
(211, 64, '_renewplus_asset', 'brand/smileys/concerned.svg'),
(212, 64, '_wp_attachment_image_alt', 'Concerned'),
(213, 65, '_wp_attached_file', '2026/10/brand-smileys-content.svg'),
(214, 65, '_renewplus_asset', 'brand/smileys/content.svg'),
(215, 65, '_wp_attachment_image_alt', 'Content'),
(216, 66, '_wp_attached_file', '2026/10/brand-smileys-cool.svg'),
(217, 66, '_renewplus_asset', 'brand/smileys/cool.svg'),
(218, 66, '_wp_attachment_image_alt', 'Cool'),
(219, 67, '_wp_attached_file', '2026/10/brand-smileys-gentle.svg'),
(220, 67, '_renewplus_asset', 'brand/smileys/gentle.svg'),
(221, 67, '_wp_attachment_image_alt', 'Gentle'),
(222, 68, '_wp_attached_file', '2026/10/brand-smileys-grin.svg'),
(223, 68, '_renewplus_asset', 'brand/smileys/grin.svg'),
(224, 68, '_wp_attachment_image_alt', 'Grin'),
(225, 69, '_wp_attached_file', '2026/10/brand-smileys-happy.svg'),
(226, 69, '_renewplus_asset', 'brand/smileys/happy.svg'),
(227, 69, '_wp_attachment_image_alt', 'Happy'),
(228, 70, '_wp_attached_file', '2026/10/brand-smileys-joyful.svg'),
(229, 70, '_renewplus_asset', 'brand/smileys/joyful.svg'),
(230, 70, '_wp_attachment_image_alt', 'Joyful'),
(231, 71, '_wp_attached_file', '2026/10/brand-smileys-laugh.svg'),
(232, 71, '_renewplus_asset', 'brand/smileys/laugh.svg'),
(233, 71, '_wp_attachment_image_alt', 'Laugh'),
(234, 72, '_wp_attached_file', '2026/10/brand-smileys-love.svg'),
(235, 72, '_renewplus_asset', 'brand/smileys/love.svg'),
(236, 72, '_wp_attachment_image_alt', 'Love'),
(237, 73, '_wp_attached_file', '2026/10/brand-smileys-neutral.svg'),
(238, 73, '_renewplus_asset', 'brand/smileys/neutral.svg'),
(239, 73, '_wp_attachment_image_alt', 'Neutral'),
(240, 74, '_wp_attached_file', '2026/10/brand-smileys-okay.svg'),
(241, 74, '_renewplus_asset', 'brand/smileys/okay.svg'),
(242, 74, '_wp_attachment_image_alt', 'Okay'),
(243, 75, '_wp_attached_file', '2026/10/brand-smileys-sad.svg'),
(244, 75, '_renewplus_asset', 'brand/smileys/sad.svg'),
(245, 75, '_wp_attachment_image_alt', 'Sad'),
(246, 76, '_wp_attached_file', '2026/10/brand-smileys-starstruck.svg'),
(247, 76, '_renewplus_asset', 'brand/smileys/starstruck.svg'),
(248, 76, '_wp_attachment_image_alt', 'Starstruck'),
(249, 77, '_wp_attached_file', '2026/10/brand-smileys-wink.svg'),
(250, 77, '_renewplus_asset', 'brand/smileys/wink.svg'),
(251, 77, '_wp_attachment_image_alt', 'Wink'),
(252, 78, '_wp_attached_file', '2026/10/brand-smileys-worried.svg'),
(253, 78, '_renewplus_asset', 'brand/smileys/worried.svg'),
(254, 78, '_wp_attachment_image_alt', 'Worried'),
(255, 79, '_wp_attached_file', '2026/10/cities-bengaluru.png'),
(256, 79, '_renewplus_asset', 'cities/bengaluru.png'),
(257, 79, '_wp_attachment_image_alt', 'Bengaluru'),
(258, 79, '_wp_attachment_metadata', 'a:6:{s:5:"width";i:200;s:6:"height";i:200;s:4:"file";s:28:"2026/10/cities-bengaluru.png";s:8:"filesize";i:66743;s:5:"sizes";a:1:{s:9:"thumbnail";a:5:{s:4:"file";s:28:"cities-bengaluru-150x150.png";s:5:"width";i:150;s:6:"height";i:150;s:9:"mime-type";s:9:"image/png";s:8:"filesize";i:40603;}}s:10:"image_meta";a:13:{s:8:"aperture";s:1:"0";s:6:"credit";s:0:"";s:6:"camera";s:0:"";s:7:"caption";s:0:"";s:17:"created_timestamp";s:1:"0";s:9:"copyright";s:0:"";s:12:"focal_length";s:1:"0";s:3:"iso";s:1:"0";s:13:"shutter_speed";s:1:"0";s:5:"title";s:0:"";s:11:"orientation";s:1:"0";s:8:"keywords";a:0:{}s:3:"alt";s:0:"";}}'),
(259, 80, '_wp_attached_file', '2026/10/cities-chennai.png'),
(260, 80, '_renewplus_asset', 'cities/chennai.png'),
(261, 80, '_wp_attachment_image_alt', 'Chennai'),
(262, 80, '_wp_attachment_metadata', 'a:6:{s:5:"width";i:200;s:6:"height";i:200;s:4:"file";s:26:"2026/10/cities-chennai.png";s:8:"filesize";i:73621;s:5:"sizes";a:1:{s:9:"thumbnail";a:5:{s:4:"file";s:26:"cities-chennai-150x150.png";s:5:"width";i:150;s:6:"height";i:150;s:9:"mime-type";s:9:"image/png";s:8:"filesize";i:44704;}}s:10:"image_meta";a:13:{s:8:"aperture";s:1:"0";s:6:"credit";s:0:"";s:6:"camera";s:0:"";s:7:"caption";s:0:"";s:17:"created_timestamp";s:1:"0";s:9:"copyright";s:0:"";s:12:"focal_length";s:1:"0";s:3:"iso";s:1:"0";s:13:"shutter_speed";s:1:"0";s:5:"title";s:0:"";s:11:"orientation";s:1:"0";s:8:"keywords";a:0:{}s:3:"alt";s:0:"";}}'),
(263, 81, '_wp_attached_file', '2026/10/cities-coimbatore.png'),
(264, 81, '_renewplus_asset', 'cities/coimbatore.png'),
(265, 81, '_wp_attachment_image_alt', 'Coimbatore'),
(266, 81, '_wp_attachment_metadata', 'a:6:{s:5:"width";i:200;s:6:"height";i:200;s:4:"file";s:29:"2026/10/cities-coimbatore.png";s:8:"filesize";i:59817;s:5:"sizes";a:1:{s:9:"thumbnail";a:5:{s:4:"file";s:29:"cities-coimbatore-150x150.png";s:5:"width";i:150;s:6:"height";i:150;s:9:"mime-type";s:9:"image/png";s:8:"filesize";i:36891;}}s:10:"image_meta";a:13:{s:8:"aperture";s:1:"0";s:6:"credit";s:0:"";s:6:"camera";s:0:"";s:7:"caption";s:0:"";s:17:"created_timestamp";s:1:"0";s:9:"copyright";s:0:"";s:12:"focal_length";s:1:"0";s:3:"iso";s:1:"0";s:13:"shutter_speed";s:1:"0";s:5:"title";s:0:"";s:11:"orientation";s:1:"0";s:8:"keywords";a:0:{}s:3:"alt";s:0:"";}}'),
(267, 82, '_wp_attached_file', '2026/10/cities-karaikal.png'),
(268, 82, '_renewplus_asset', 'cities/karaikal.png'),
(269, 82, '_wp_attachment_image_alt', 'Karaikal'),
(270, 82, '_wp_attachment_metadata', 'a:6:{s:5:"width";i:200;s:6:"height";i:200;s:4:"file";s:27:"2026/10/cities-karaikal.png";s:8:"filesize";i:57097;s:5:"sizes";a:1:{s:9:"thumbnail";a:5:{s:4:"file";s:27:"cities-karaikal-150x150.png";s:5:"width";i:150;s:6:"height";i:150;s:9:"mime-type";s:9:"image/png";s:8:"filesize";i:34706;}}s:10:"image_meta";a:13:{s:8:"aperture";s:1:"0";s:6:"credit";s:0:"";s:6:"camera";s:0:"";s:7:"caption";s:0:"";s:17:"created_timestamp";s:1:"0";s:9:"copyright";s:0:"";s:12:"focal_length";s:1:"0";s:3:"iso";s:1:"0";s:13:"shutter_speed";s:1:"0";s:5:"title";s:0:"";s:11:"orientation";s:1:"0";s:8:"keywords";a:0:{}s:3:"alt";s:0:"";}}'),
(271, 83, '_wp_attached_file', '2026/10/cities-madurai.png'),
(272, 83, '_renewplus_asset', 'cities/madurai.png'),
(273, 83, '_wp_attachment_image_alt', 'Madurai'),
(274, 83, '_wp_attachment_metadata', 'a:6:{s:5:"width";i:200;s:6:"height";i:200;s:4:"file";s:26:"2026/10/cities-madurai.png";s:8:"filesize";i:67870;s:5:"sizes";a:1:{s:9:"thumbnail";a:5:{s:4:"file";s:26:"cities-madurai-150x150.png";s:5:"width";i:150;s:6:"height";i:150;s:9:"mime-type";s:9:"image/png";s:8:"filesize";i:41409;}}s:10:"image_meta";a:13:{s:8:"aperture";s:1:"0";s:6:"credit";s:0:"";s:6:"camera";s:0:"";s:7:"caption";s:0:"";s:17:"created_timestamp";s:1:"0";s:9:"copyright";s:0:"";s:12:"focal_length";s:1:"0";s:3:"iso";s:1:"0";s:13:"shutter_speed";s:1:"0";s:5:"title";s:0:"";s:11:"orientation";s:1:"0";s:8:"keywords";a:0:{}s:3:"alt";s:0:"";}}'),
(275, 84, '_wp_attached_file', '2026/10/cities-salem.png'),
(276, 84, '_renewplus_asset', 'cities/salem.png'),
(277, 84, '_wp_attachment_image_alt', 'Salem'),
(278, 84, '_wp_attachment_metadata', 'a:6:{s:5:"width";i:200;s:6:"height";i:200;s:4:"file";s:24:"2026/10/cities-salem.png";s:8:"filesize";i:40281;s:5:"sizes";a:1:{s:9:"thumbnail";a:5:{s:4:"file";s:24:"cities-salem-150x150.png";s:5:"width";i:150;s:6:"height";i:150;s:9:"mime-type";s:9:"image/png";s:8:"filesize";i:23555;}}s:10:"image_meta";a:13:{s:8:"aperture";s:1:"0";s:6:"credit";s:0:"";s:6:"camera";s:0:"";s:7:"caption";s:0:"";s:17:"created_timestamp";s:1:"0";s:9:"copyright";s:0:"";s:12:"focal_length";s:1:"0";s:3:"iso";s:1:"0";s:13:"shutter_speed";s:1:"0";s:5:"title";s:0:"";s:11:"orientation";s:1:"0";s:8:"keywords";a:0:{}s:3:"alt";s:0:"";}}'),
(279, 85, '_wp_attached_file', '2026/10/cities-thanjavur.png'),
(280, 85, '_renewplus_asset', 'cities/thanjavur.png'),
(281, 85, '_wp_attachment_image_alt', 'Thanjavur'),
(282, 85, '_wp_attachment_metadata', 'a:6:{s:5:"width";i:200;s:6:"height";i:200;s:4:"file";s:28:"2026/10/cities-thanjavur.png";s:8:"filesize";i:58848;s:5:"sizes";a:1:{s:9:"thumbnail";a:5:{s:4:"file";s:28:"cities-thanjavur-150x150.png";s:5:"width";i:150;s:6:"height";i:150;s:9:"mime-type";s:9:"image/png";s:8:"filesize";i:35434;}}s:10:"image_meta";a:13:{s:8:"aperture";s:1:"0";s:6:"credit";s:0:"";s:6:"camera";s:0:"";s:7:"caption";s:0:"";s:17:"created_timestamp";s:1:"0";s:9:"copyright";s:0:"";s:12:"focal_length";s:1:"0";s:3:"iso";s:1:"0";s:13:"shutter_speed";s:1:"0";s:5:"title";s:0:"";s:11:"orientation";s:1:"0";s:8:"keywords";a:0:{}s:3:"alt";s:0:"";}}'),
(283, 86, '_wp_attached_file', '2026/10/cities-thenkasi.png'),
(284, 86, '_renewplus_asset', 'cities/thenkasi.png'),
(285, 86, '_wp_attachment_image_alt', 'Thenkasi'),
(286, 86, '_wp_attachment_metadata', 'a:6:{s:5:"width";i:200;s:6:"height";i:200;s:4:"file";s:27:"2026/10/cities-thenkasi.png";s:8:"filesize";i:71525;s:5:"sizes";a:1:{s:9:"thumbnail";a:5:{s:4:"file";s:27:"cities-thenkasi-150x150.png";s:5:"width";i:150;s:6:"height";i:150;s:9:"mime-type";s:9:"image/png";s:8:"filesize";i:43619;}}s:10:"image_meta";a:13:{s:8:"aperture";s:1:"0";s:6:"credit";s:0:"";s:6:"camera";s:0:"";s:7:"caption";s:0:"";s:17:"created_timestamp";s:1:"0";s:9:"copyright";s:0:"";s:12:"focal_length";s:1:"0";s:3:"iso";s:1:"0";s:13:"shutter_speed";s:1:"0";s:5:"title";s:0:"";s:11:"orientation";s:1:"0";s:8:"keywords";a:0:{}s:3:"alt";s:0:"";}}'),
(287, 87, '_wp_attached_file', '2026/10/cities-thiruvallur.png'),
(288, 87, '_renewplus_asset', 'cities/thiruvallur.png'),
(289, 87, '_wp_attachment_image_alt', 'Thiruvallur'),
(290, 87, '_wp_attachment_metadata', 'a:6:{s:5:"width";i:200;s:6:"height";i:200;s:4:"file";s:30:"2026/10/cities-thiruvallur.png";s:8:"filesize";i:64475;s:5:"sizes";a:1:{s:9:"thumbnail";a:5:{s:4:"file";s:30:"cities-thiruvallur-150x150.png";s:5:"width";i:150;s:6:"height";i:150;s:9:"mime-type";s:9:"image/png";s:8:"filesize";i:39597;}}s:10:"image_meta";a:13:{s:8:"aperture";s:1:"0";s:6:"credit";s:0:"";s:6:"camera";s:0:"";s:7:"caption";s:0:"";s:17:"created_timestamp";s:1:"0";s:9:"copyright";s:0:"";s:12:"focal_length";s:1:"0";s:3:"iso";s:1:"0";s:13:"shutter_speed";s:1:"0";s:5:"title";s:0:"";s:11:"orientation";s:1:"0";s:8:"keywords";a:0:{}s:3:"alt";s:0:"";}}'),
(291, 88, '_wp_attached_file', '2026/10/cities-tirunelveli.png'),
(292, 88, '_renewplus_asset', 'cities/tirunelveli.png'),
(293, 88, '_wp_attachment_image_alt', 'Tirunelveli'),
(294, 88, '_wp_attachment_metadata', 'a:6:{s:5:"width";i:200;s:6:"height";i:200;s:4:"file";s:30:"2026/10/cities-tirunelveli.png";s:8:"filesize";i:63335;s:5:"sizes";a:1:{s:9:"thumbnail";a:5:{s:4:"file";s:30:"cities-tirunelveli-150x150.png";s:5:"width";i:150;s:6:"height";i:150;s:9:"mime-type";s:9:"image/png";s:8:"filesize";i:38595;}}s:10:"image_meta";a:13:{s:8:"aperture";s:1:"0";s:6:"credit";s:0:"";s:6:"camera";s:0:"";s:7:"caption";s:0:"";s:17:"created_timestamp";s:1:"0";s:9:"copyright";s:0:"";s:12:"focal_length";s:1:"0";s:3:"iso";s:1:"0";s:13:"shutter_speed";s:1:"0";s:5:"title";s:0:"";s:11:"orientation";s:1:"0";s:8:"keywords";a:0:{}s:3:"alt";s:0:"";}}'),
(295, 89, '_wp_attached_file', '2026/10/cities-tiruppur.png'),
(296, 89, '_renewplus_asset', 'cities/tiruppur.png'),
(297, 89, '_wp_attachment_image_alt', 'Tiruppur'),
(298, 89, '_wp_attachment_metadata', 'a:6:{s:5:"width";i:200;s:6:"height";i:200;s:4:"file";s:27:"2026/10/cities-tiruppur.png";s:8:"filesize";i:50797;s:5:"sizes";a:1:{s:9:"thumbnail";a:5:{s:4:"file";s:27:"cities-tiruppur-150x150.png";s:5:"width";i:150;s:6:"height";i:150;s:9:"mime-type";s:9:"image/png";s:8:"filesize";i:30682;}}s:10:"image_meta";a:13:{s:8:"aperture";s:1:"0";s:6:"credit";s:0:"";s:6:"camera";s:0:"";s:7:"caption";s:0:"";s:17:"created_timestamp";s:1:"0";s:9:"copyright";s:0:"";s:12:"focal_length";s:1:"0";s:3:"iso";s:1:"0";s:13:"shutter_speed";s:1:"0";s:5:"title";s:0:"";s:11:"orientation";s:1:"0";s:8:"keywords";a:0:{}s:3:"alt";s:0:"";}}'),
(299, 90, '_wp_attached_file', '2026/10/cities-trichy.png'),
(300, 90, '_renewplus_asset', 'cities/trichy.png'),
(301, 90, '_wp_attachment_image_alt', 'Trichy'),
(302, 90, '_wp_attachment_metadata', 'a:6:{s:5:"width";i:200;s:6:"height";i:200;s:4:"file";s:25:"2026/10/cities-trichy.png";s:8:"filesize";i:65670;s:5:"sizes";a:1:{s:9:"thumbnail";a:5:{s:4:"file";s:25:"cities-trichy-150x150.png";s:5:"width";i:150;s:6:"height";i:150;s:9:"mime-type";s:9:"image/png";s:8:"filesize";i:40010;}}s:10:"image_meta";a:13:{s:8:"aperture";s:1:"0";s:6:"credit";s:0:"";s:6:"camera";s:0:"";s:7:"caption";s:0:"";s:17:"created_timestamp";s:1:"0";s:9:"copyright";s:0:"";s:12:"focal_length";s:1:"0";s:3:"iso";s:1:"0";s:13:"shutter_speed";s:1:"0";s:5:"title";s:0:"";s:11:"orientation";s:1:"0";s:8:"keywords";a:0:{}s:3:"alt";s:0:"";}}'),
(303, 91, '_wp_attached_file', '2026/10/cities-your-city.png'),
(304, 91, '_renewplus_asset', 'cities/your-city.png'),
(305, 91, '_wp_attachment_image_alt', 'Your City') ;
INSERT INTO `rp_postmeta` ( `meta_id`, `post_id`, `meta_key`, `meta_value`) VALUES
(306, 91, '_wp_attachment_metadata', 'a:6:{s:5:"width";i:200;s:6:"height";i:200;s:4:"file";s:28:"2026/10/cities-your-city.png";s:8:"filesize";i:52932;s:5:"sizes";a:1:{s:9:"thumbnail";a:5:{s:4:"file";s:28:"cities-your-city-150x150.png";s:5:"width";i:150;s:6:"height";i:150;s:9:"mime-type";s:9:"image/png";s:8:"filesize";i:32399;}}s:10:"image_meta";a:13:{s:8:"aperture";s:1:"0";s:6:"credit";s:0:"";s:6:"camera";s:0:"";s:7:"caption";s:0:"";s:17:"created_timestamp";s:1:"0";s:9:"copyright";s:0:"";s:12:"focal_length";s:1:"0";s:3:"iso";s:1:"0";s:13:"shutter_speed";s:1:"0";s:5:"title";s:0:"";s:11:"orientation";s:1:"0";s:8:"keywords";a:0:{}s:3:"alt";s:0:"";}}'),
(307, 92, '_wp_attached_file', '2026/10/clinics-clinic-bengaluru.jpg'),
(308, 92, '_renewplus_asset', 'clinics/clinic-bengaluru.jpg'),
(309, 92, '_wp_attachment_image_alt', 'Clinic Bengaluru'),
(310, 92, '_wp_attachment_metadata', 'a:6:{s:5:"width";i:495;s:6:"height";i:237;s:4:"file";s:36:"2026/10/clinics-clinic-bengaluru.jpg";s:8:"filesize";i:25313;s:5:"sizes";a:2:{s:6:"medium";a:5:{s:4:"file";s:36:"clinics-clinic-bengaluru-300x144.jpg";s:5:"width";i:300;s:6:"height";i:144;s:9:"mime-type";s:10:"image/jpeg";s:8:"filesize";i:9663;}s:9:"thumbnail";a:5:{s:4:"file";s:36:"clinics-clinic-bengaluru-150x150.jpg";s:5:"width";i:150;s:6:"height";i:150;s:9:"mime-type";s:10:"image/jpeg";s:8:"filesize";i:6059;}}s:10:"image_meta";a:13:{s:8:"aperture";s:1:"0";s:6:"credit";s:0:"";s:6:"camera";s:0:"";s:7:"caption";s:0:"";s:17:"created_timestamp";s:1:"0";s:9:"copyright";s:0:"";s:12:"focal_length";s:1:"0";s:3:"iso";s:1:"0";s:13:"shutter_speed";s:1:"0";s:5:"title";s:0:"";s:11:"orientation";s:1:"0";s:8:"keywords";a:0:{}s:3:"alt";s:0:"";}}'),
(311, 93, '_wp_attached_file', '2026/10/clinics-clinic-chennai.jpg'),
(312, 93, '_renewplus_asset', 'clinics/clinic-chennai.jpg'),
(313, 93, '_wp_attachment_image_alt', 'Clinic Chennai'),
(314, 93, '_wp_attachment_metadata', 'a:6:{s:5:"width";i:495;s:6:"height";i:237;s:4:"file";s:34:"2026/10/clinics-clinic-chennai.jpg";s:8:"filesize";i:25445;s:5:"sizes";a:2:{s:6:"medium";a:5:{s:4:"file";s:34:"clinics-clinic-chennai-300x144.jpg";s:5:"width";i:300;s:6:"height";i:144;s:9:"mime-type";s:10:"image/jpeg";s:8:"filesize";i:9621;}s:9:"thumbnail";a:5:{s:4:"file";s:34:"clinics-clinic-chennai-150x150.jpg";s:5:"width";i:150;s:6:"height";i:150;s:9:"mime-type";s:10:"image/jpeg";s:8:"filesize";i:5809;}}s:10:"image_meta";a:13:{s:8:"aperture";s:1:"0";s:6:"credit";s:0:"";s:6:"camera";s:0:"";s:7:"caption";s:0:"";s:17:"created_timestamp";s:1:"0";s:9:"copyright";s:0:"";s:12:"focal_length";s:1:"0";s:3:"iso";s:1:"0";s:13:"shutter_speed";s:1:"0";s:5:"title";s:0:"";s:11:"orientation";s:1:"0";s:8:"keywords";a:0:{}s:3:"alt";s:0:"";}}'),
(315, 94, '_wp_attached_file', '2026/10/clinics-clinic-coimbatore.jpg'),
(316, 94, '_renewplus_asset', 'clinics/clinic-coimbatore.jpg'),
(317, 94, '_wp_attachment_image_alt', 'Clinic Coimbatore'),
(318, 94, '_wp_attachment_metadata', 'a:6:{s:5:"width";i:495;s:6:"height";i:237;s:4:"file";s:37:"2026/10/clinics-clinic-coimbatore.jpg";s:8:"filesize";i:23614;s:5:"sizes";a:2:{s:6:"medium";a:5:{s:4:"file";s:37:"clinics-clinic-coimbatore-300x144.jpg";s:5:"width";i:300;s:6:"height";i:144;s:9:"mime-type";s:10:"image/jpeg";s:8:"filesize";i:8827;}s:9:"thumbnail";a:5:{s:4:"file";s:37:"clinics-clinic-coimbatore-150x150.jpg";s:5:"width";i:150;s:6:"height";i:150;s:9:"mime-type";s:10:"image/jpeg";s:8:"filesize";i:5427;}}s:10:"image_meta";a:13:{s:8:"aperture";s:1:"0";s:6:"credit";s:0:"";s:6:"camera";s:0:"";s:7:"caption";s:0:"";s:17:"created_timestamp";s:1:"0";s:9:"copyright";s:0:"";s:12:"focal_length";s:1:"0";s:3:"iso";s:1:"0";s:13:"shutter_speed";s:1:"0";s:5:"title";s:0:"";s:11:"orientation";s:1:"0";s:8:"keywords";a:0:{}s:3:"alt";s:0:"";}}'),
(319, 95, '_wp_attached_file', '2026/10/clinics-clinic-madurai.jpg'),
(320, 95, '_renewplus_asset', 'clinics/clinic-madurai.jpg'),
(321, 95, '_wp_attachment_image_alt', 'Clinic Madurai'),
(322, 95, '_wp_attachment_metadata', 'a:6:{s:5:"width";i:495;s:6:"height";i:237;s:4:"file";s:34:"2026/10/clinics-clinic-madurai.jpg";s:8:"filesize";i:23470;s:5:"sizes";a:2:{s:6:"medium";a:5:{s:4:"file";s:34:"clinics-clinic-madurai-300x144.jpg";s:5:"width";i:300;s:6:"height";i:144;s:9:"mime-type";s:10:"image/jpeg";s:8:"filesize";i:8833;}s:9:"thumbnail";a:5:{s:4:"file";s:34:"clinics-clinic-madurai-150x150.jpg";s:5:"width";i:150;s:6:"height";i:150;s:9:"mime-type";s:10:"image/jpeg";s:8:"filesize";i:5391;}}s:10:"image_meta";a:13:{s:8:"aperture";s:1:"0";s:6:"credit";s:0:"";s:6:"camera";s:0:"";s:7:"caption";s:0:"";s:17:"created_timestamp";s:1:"0";s:9:"copyright";s:0:"";s:12:"focal_length";s:1:"0";s:3:"iso";s:1:"0";s:13:"shutter_speed";s:1:"0";s:5:"title";s:0:"";s:11:"orientation";s:1:"0";s:8:"keywords";a:0:{}s:3:"alt";s:0:"";}}'),
(323, 96, '_wp_attached_file', '2026/10/favicon-favicon-180.png'),
(324, 96, '_renewplus_asset', 'favicon/favicon-180.png'),
(325, 96, '_wp_attachment_image_alt', 'Favicon 180'),
(326, 96, '_wp_attachment_metadata', 'a:6:{s:5:"width";i:180;s:6:"height";i:180;s:4:"file";s:31:"2026/10/favicon-favicon-180.png";s:8:"filesize";i:22951;s:5:"sizes";a:1:{s:9:"thumbnail";a:5:{s:4:"file";s:31:"favicon-favicon-180-150x150.png";s:5:"width";i:150;s:6:"height";i:150;s:9:"mime-type";s:9:"image/png";s:8:"filesize";i:20974;}}s:10:"image_meta";a:13:{s:8:"aperture";s:1:"0";s:6:"credit";s:0:"";s:6:"camera";s:0:"";s:7:"caption";s:0:"";s:17:"created_timestamp";s:1:"0";s:9:"copyright";s:0:"";s:12:"focal_length";s:1:"0";s:3:"iso";s:1:"0";s:13:"shutter_speed";s:1:"0";s:5:"title";s:0:"";s:11:"orientation";s:1:"0";s:8:"keywords";a:0:{}s:3:"alt";s:0:"";}}'),
(327, 97, '_wp_attached_file', '2026/10/favicon-favicon-192.png'),
(328, 97, '_renewplus_asset', 'favicon/favicon-192.png'),
(329, 97, '_wp_attachment_image_alt', 'Favicon 192'),
(330, 97, '_wp_attachment_metadata', 'a:6:{s:5:"width";i:192;s:6:"height";i:192;s:4:"file";s:31:"2026/10/favicon-favicon-192.png";s:8:"filesize";i:26851;s:5:"sizes";a:1:{s:9:"thumbnail";a:5:{s:4:"file";s:31:"favicon-favicon-192-150x150.png";s:5:"width";i:150;s:6:"height";i:150;s:9:"mime-type";s:9:"image/png";s:8:"filesize";i:23254;}}s:10:"image_meta";a:13:{s:8:"aperture";s:1:"0";s:6:"credit";s:0:"";s:6:"camera";s:0:"";s:7:"caption";s:0:"";s:17:"created_timestamp";s:1:"0";s:9:"copyright";s:0:"";s:12:"focal_length";s:1:"0";s:3:"iso";s:1:"0";s:13:"shutter_speed";s:1:"0";s:5:"title";s:0:"";s:11:"orientation";s:1:"0";s:8:"keywords";a:0:{}s:3:"alt";s:0:"";}}'),
(331, 98, '_wp_attached_file', '2026/10/favicon-favicon-32.png'),
(332, 98, '_renewplus_asset', 'favicon/favicon-32.png'),
(333, 98, '_wp_attachment_image_alt', 'Favicon 32'),
(334, 98, '_wp_attachment_metadata', 'a:6:{s:5:"width";i:32;s:6:"height";i:32;s:4:"file";s:30:"2026/10/favicon-favicon-32.png";s:8:"filesize";i:2272;s:5:"sizes";a:0:{}s:10:"image_meta";a:13:{s:8:"aperture";s:1:"0";s:6:"credit";s:0:"";s:6:"camera";s:0:"";s:7:"caption";s:0:"";s:17:"created_timestamp";s:1:"0";s:9:"copyright";s:0:"";s:12:"focal_length";s:1:"0";s:3:"iso";s:1:"0";s:13:"shutter_speed";s:1:"0";s:5:"title";s:0:"";s:11:"orientation";s:1:"0";s:8:"keywords";a:0:{}s:3:"alt";s:0:"";}}'),
(335, 99, '_wp_attached_file', '2026/10/favicon-favicon-48.png'),
(336, 99, '_renewplus_asset', 'favicon/favicon-48.png'),
(337, 99, '_wp_attachment_image_alt', 'Favicon 48'),
(338, 99, '_wp_attachment_metadata', 'a:6:{s:5:"width";i:48;s:6:"height";i:48;s:4:"file";s:30:"2026/10/favicon-favicon-48.png";s:8:"filesize";i:3931;s:5:"sizes";a:0:{}s:10:"image_meta";a:13:{s:8:"aperture";s:1:"0";s:6:"credit";s:0:"";s:6:"camera";s:0:"";s:7:"caption";s:0:"";s:17:"created_timestamp";s:1:"0";s:9:"copyright";s:0:"";s:12:"focal_length";s:1:"0";s:3:"iso";s:1:"0";s:13:"shutter_speed";s:1:"0";s:5:"title";s:0:"";s:11:"orientation";s:1:"0";s:8:"keywords";a:0:{}s:3:"alt";s:0:"";}}'),
(339, 100, '_wp_attached_file', '2026/10/favicon-favicon-512.png'),
(340, 100, '_renewplus_asset', 'favicon/favicon-512.png'),
(341, 100, '_wp_attachment_image_alt', 'Favicon 512'),
(342, 100, '_wp_attachment_metadata', 'a:6:{s:5:"width";i:512;s:6:"height";i:512;s:4:"file";s:31:"2026/10/favicon-favicon-512.png";s:8:"filesize";i:138803;s:5:"sizes";a:2:{s:6:"medium";a:5:{s:4:"file";s:31:"favicon-favicon-512-300x300.png";s:5:"width";i:300;s:6:"height";i:300;s:9:"mime-type";s:9:"image/png";s:8:"filesize";i:59224;}s:9:"thumbnail";a:5:{s:4:"file";s:31:"favicon-favicon-512-150x150.png";s:5:"width";i:150;s:6:"height";i:150;s:9:"mime-type";s:9:"image/png";s:8:"filesize";i:20851;}}s:10:"image_meta";a:13:{s:8:"aperture";s:1:"0";s:6:"credit";s:0:"";s:6:"camera";s:0:"";s:7:"caption";s:0:"";s:17:"created_timestamp";s:1:"0";s:9:"copyright";s:0:"";s:12:"focal_length";s:1:"0";s:3:"iso";s:1:"0";s:13:"shutter_speed";s:1:"0";s:5:"title";s:0:"";s:11:"orientation";s:1:"0";s:8:"keywords";a:0:{}s:3:"alt";s:0:"";}}'),
(343, 101, '_wp_attached_file', '2026/10/leaves-cta-leaf-l.png'),
(344, 101, '_renewplus_asset', 'leaves/cta-leaf-l.png'),
(345, 101, '_wp_attachment_image_alt', 'Cta Leaf L'),
(346, 101, '_wp_attachment_metadata', 'a:6:{s:5:"width";i:176;s:6:"height";i:304;s:4:"file";s:29:"2026/10/leaves-cta-leaf-l.png";s:8:"filesize";i:102861;s:5:"sizes";a:2:{s:6:"medium";a:5:{s:4:"file";s:29:"leaves-cta-leaf-l-174x300.png";s:5:"width";i:174;s:6:"height";i:300;s:9:"mime-type";s:9:"image/png";s:8:"filesize";i:45049;}s:9:"thumbnail";a:5:{s:4:"file";s:29:"leaves-cta-leaf-l-150x150.png";s:5:"width";i:150;s:6:"height";i:150;s:9:"mime-type";s:9:"image/png";s:8:"filesize";i:22512;}}s:10:"image_meta";a:13:{s:8:"aperture";s:1:"0";s:6:"credit";s:0:"";s:6:"camera";s:0:"";s:7:"caption";s:0:"";s:17:"created_timestamp";s:1:"0";s:9:"copyright";s:0:"";s:12:"focal_length";s:1:"0";s:3:"iso";s:1:"0";s:13:"shutter_speed";s:1:"0";s:5:"title";s:0:"";s:11:"orientation";s:1:"0";s:8:"keywords";a:0:{}s:3:"alt";s:0:"";}}'),
(347, 102, '_wp_attached_file', '2026/10/leaves-leaf-clinic-l.png'),
(348, 102, '_renewplus_asset', 'leaves/leaf-clinic-l.png'),
(349, 102, '_wp_attachment_image_alt', 'Leaf Clinic L'),
(350, 102, '_wp_attachment_metadata', 'a:6:{s:5:"width";i:152;s:6:"height";i:292;s:4:"file";s:32:"2026/10/leaves-leaf-clinic-l.png";s:8:"filesize";i:74877;s:5:"sizes";a:1:{s:9:"thumbnail";a:5:{s:4:"file";s:32:"leaves-leaf-clinic-l-150x150.png";s:5:"width";i:150;s:6:"height";i:150;s:9:"mime-type";s:9:"image/png";s:8:"filesize";i:23499;}}s:10:"image_meta";a:13:{s:8:"aperture";s:1:"0";s:6:"credit";s:0:"";s:6:"camera";s:0:"";s:7:"caption";s:0:"";s:17:"created_timestamp";s:1:"0";s:9:"copyright";s:0:"";s:12:"focal_length";s:1:"0";s:3:"iso";s:1:"0";s:13:"shutter_speed";s:1:"0";s:5:"title";s:0:"";s:11:"orientation";s:1:"0";s:8:"keywords";a:0:{}s:3:"alt";s:0:"";}}'),
(351, 103, '_wp_attached_file', '2026/10/leaves-leaf-clinic-r.png'),
(352, 103, '_renewplus_asset', 'leaves/leaf-clinic-r.png'),
(353, 103, '_wp_attachment_image_alt', 'Leaf Clinic R'),
(354, 103, '_wp_attachment_metadata', 'a:6:{s:5:"width";i:152;s:6:"height";i:384;s:4:"file";s:32:"2026/10/leaves-leaf-clinic-r.png";s:8:"filesize";i:95657;s:5:"sizes";a:2:{s:6:"medium";a:5:{s:4:"file";s:32:"leaves-leaf-clinic-r-119x300.png";s:5:"width";i:119;s:6:"height";i:300;s:9:"mime-type";s:9:"image/png";s:8:"filesize";i:43157;}s:9:"thumbnail";a:5:{s:4:"file";s:32:"leaves-leaf-clinic-r-150x150.png";s:5:"width";i:150;s:6:"height";i:150;s:9:"mime-type";s:9:"image/png";s:8:"filesize";i:28879;}}s:10:"image_meta";a:13:{s:8:"aperture";s:1:"0";s:6:"credit";s:0:"";s:6:"camera";s:0:"";s:7:"caption";s:0:"";s:17:"created_timestamp";s:1:"0";s:9:"copyright";s:0:"";s:12:"focal_length";s:1:"0";s:3:"iso";s:1:"0";s:13:"shutter_speed";s:1:"0";s:5:"title";s:0:"";s:11:"orientation";s:1:"0";s:8:"keywords";a:0:{}s:3:"alt";s:0:"";}}'),
(355, 104, '_wp_attached_file', '2026/10/leaves-leaf-journey-l.png'),
(356, 104, '_renewplus_asset', 'leaves/leaf-journey-l.png'),
(357, 104, '_wp_attachment_image_alt', 'Leaf Journey L'),
(358, 104, '_wp_attachment_metadata', 'a:6:{s:5:"width";i:396;s:6:"height";i:380;s:4:"file";s:33:"2026/10/leaves-leaf-journey-l.png";s:8:"filesize";i:255212;s:5:"sizes";a:2:{s:6:"medium";a:5:{s:4:"file";s:33:"leaves-leaf-journey-l-300x288.png";s:5:"width";i:300;s:6:"height";i:288;s:9:"mime-type";s:9:"image/png";s:8:"filesize";i:100032;}s:9:"thumbnail";a:5:{s:4:"file";s:33:"leaves-leaf-journey-l-150x150.png";s:5:"width";i:150;s:6:"height";i:150;s:9:"mime-type";s:9:"image/png";s:8:"filesize";i:35541;}}s:10:"image_meta";a:13:{s:8:"aperture";s:1:"0";s:6:"credit";s:0:"";s:6:"camera";s:0:"";s:7:"caption";s:0:"";s:17:"created_timestamp";s:1:"0";s:9:"copyright";s:0:"";s:12:"focal_length";s:1:"0";s:3:"iso";s:1:"0";s:13:"shutter_speed";s:1:"0";s:5:"title";s:0:"";s:11:"orientation";s:1:"0";s:8:"keywords";a:0:{}s:3:"alt";s:0:"";}}'),
(359, 105, '_wp_attached_file', '2026/10/leaves-leaf-journey-r.png'),
(360, 105, '_renewplus_asset', 'leaves/leaf-journey-r.png'),
(361, 105, '_wp_attachment_image_alt', 'Leaf Journey R'),
(362, 105, '_wp_attachment_metadata', 'a:6:{s:5:"width";i:328;s:6:"height";i:372;s:4:"file";s:33:"2026/10/leaves-leaf-journey-r.png";s:8:"filesize";i:206584;s:5:"sizes";a:2:{s:6:"medium";a:5:{s:4:"file";s:33:"leaves-leaf-journey-r-265x300.png";s:5:"width";i:265;s:6:"height";i:300;s:9:"mime-type";s:9:"image/png";s:8:"filesize";i:77155;}s:9:"thumbnail";a:5:{s:4:"file";s:33:"leaves-leaf-journey-r-150x150.png";s:5:"width";i:150;s:6:"height";i:150;s:9:"mime-type";s:9:"image/png";s:8:"filesize";i:29997;}}s:10:"image_meta";a:13:{s:8:"aperture";s:1:"0";s:6:"credit";s:0:"";s:6:"camera";s:0:"";s:7:"caption";s:0:"";s:17:"created_timestamp";s:1:"0";s:9:"copyright";s:0:"";s:12:"focal_length";s:1:"0";s:3:"iso";s:1:"0";s:13:"shutter_speed";s:1:"0";s:5:"title";s:0:"";s:11:"orientation";s:1:"0";s:8:"keywords";a:0:{}s:3:"alt";s:0:"";}}'),
(363, 106, '_wp_attached_file', '2026/10/reference-clinics-sheet.jpg'),
(364, 106, '_renewplus_asset', 'reference/clinics-sheet.jpg'),
(365, 106, '_wp_attachment_image_alt', 'Clinics Sheet'),
(366, 106, '_wp_attachment_metadata', 'a:6:{s:5:"width";i:780;s:6:"height";i:280;s:4:"file";s:35:"2026/10/reference-clinics-sheet.jpg";s:8:"filesize";i:57758;s:5:"sizes";a:3:{s:6:"medium";a:5:{s:4:"file";s:35:"reference-clinics-sheet-300x108.jpg";s:5:"width";i:300;s:6:"height";i:108;s:9:"mime-type";s:10:"image/jpeg";s:8:"filesize";i:8784;}s:9:"thumbnail";a:5:{s:4:"file";s:35:"reference-clinics-sheet-150x150.jpg";s:5:"width";i:150;s:6:"height";i:150;s:9:"mime-type";s:10:"image/jpeg";s:8:"filesize";i:5116;}s:12:"medium_large";a:5:{s:4:"file";s:35:"reference-clinics-sheet-768x276.jpg";s:5:"width";i:768;s:6:"height";i:276;s:9:"mime-type";s:10:"image/jpeg";s:8:"filesize";i:34511;}}s:10:"image_meta";a:13:{s:8:"aperture";s:1:"0";s:6:"credit";s:0:"";s:6:"camera";s:0:"";s:7:"caption";s:0:"";s:17:"created_timestamp";s:1:"0";s:9:"copyright";s:0:"";s:12:"focal_length";s:1:"0";s:3:"iso";s:1:"0";s:13:"shutter_speed";s:1:"0";s:5:"title";s:0:"";s:11:"orientation";s:1:"0";s:8:"keywords";a:0:{}s:3:"alt";s:0:"";}}'),
(367, 107, '_wp_attached_file', '2026/10/reference-cta-sheet.jpg'),
(368, 107, '_renewplus_asset', 'reference/cta-sheet.jpg'),
(369, 107, '_wp_attachment_image_alt', 'Cta Sheet'),
(370, 107, '_wp_attachment_metadata', 'a:6:{s:5:"width";i:780;s:6:"height";i:257;s:4:"file";s:31:"2026/10/reference-cta-sheet.jpg";s:8:"filesize";i:53649;s:5:"sizes";a:3:{s:6:"medium";a:5:{s:4:"file";s:30:"reference-cta-sheet-300x99.jpg";s:5:"width";i:300;s:6:"height";i:99;s:9:"mime-type";s:10:"image/jpeg";s:8:"filesize";i:8671;}s:9:"thumbnail";a:5:{s:4:"file";s:31:"reference-cta-sheet-150x150.jpg";s:5:"width";i:150;s:6:"height";i:150;s:9:"mime-type";s:10:"image/jpeg";s:8:"filesize";i:5361;}s:12:"medium_large";a:5:{s:4:"file";s:31:"reference-cta-sheet-768x253.jpg";s:5:"width";i:768;s:6:"height";i:253;s:9:"mime-type";s:10:"image/jpeg";s:8:"filesize";i:33007;}}s:10:"image_meta";a:13:{s:8:"aperture";s:1:"0";s:6:"credit";s:0:"";s:6:"camera";s:0:"";s:7:"caption";s:0:"";s:17:"created_timestamp";s:1:"0";s:9:"copyright";s:0:"";s:12:"focal_length";s:1:"0";s:3:"iso";s:1:"0";s:13:"shutter_speed";s:1:"0";s:5:"title";s:0:"";s:11:"orientation";s:1:"0";s:8:"keywords";a:0:{}s:3:"alt";s:0:"";}}'),
(371, 108, '_wp_attached_file', '2026/10/reference-portraits-clinics-sheet.webp'),
(372, 108, '_renewplus_asset', 'reference/portraits-clinics-sheet.webp'),
(373, 108, '_wp_attachment_image_alt', 'Portraits Clinics Sheet'),
(374, 108, '_wp_attachment_metadata', 'a:6:{s:5:"width";i:512;s:6:"height";i:285;s:4:"file";s:46:"2026/10/reference-portraits-clinics-sheet.webp";s:8:"filesize";i:29904;s:5:"sizes";a:2:{s:6:"medium";a:5:{s:4:"file";s:46:"reference-portraits-clinics-sheet-300x167.webp";s:5:"width";i:300;s:6:"height";i:167;s:9:"mime-type";s:10:"image/webp";s:8:"filesize";i:14882;}s:9:"thumbnail";a:5:{s:4:"file";s:46:"reference-portraits-clinics-sheet-150x150.webp";s:5:"width";i:150;s:6:"height";i:150;s:9:"mime-type";s:10:"image/webp";s:8:"filesize";i:6856;}}s:10:"image_meta";a:13:{s:8:"aperture";s:1:"0";s:6:"credit";s:0:"";s:6:"camera";s:0:"";s:7:"caption";s:0:"";s:17:"created_timestamp";s:1:"0";s:9:"copyright";s:0:"";s:12:"focal_length";s:1:"0";s:3:"iso";s:1:"0";s:13:"shutter_speed";s:1:"0";s:5:"title";s:0:"";s:11:"orientation";s:1:"0";s:8:"keywords";a:0:{}s:3:"alt";s:0:"";}}'),
(375, 109, '_wp_attached_file', '2026/10/reference-reference-design.png'),
(376, 109, '_renewplus_asset', 'reference/reference-design.png'),
(377, 109, '_wp_attachment_image_alt', 'Reference Design'),
(378, 109, '_wp_attachment_metadata', 'a:6:{s:5:"width";i:780;s:6:"height";i:2017;s:4:"file";s:38:"2026/10/reference-reference-design.png";s:8:"filesize";i:2682413;s:5:"sizes";a:5:{s:6:"medium";a:5:{s:4:"file";s:38:"reference-reference-design-116x300.png";s:5:"width";i:116;s:6:"height";i:300;s:9:"mime-type";s:9:"image/png";s:8:"filesize";i:64940;}s:5:"large";a:5:{s:4:"file";s:39:"reference-reference-design-396x1024.png";s:5:"width";i:396;s:6:"height";i:1024;s:9:"mime-type";s:9:"image/png";s:8:"filesize";i:615735;}s:9:"thumbnail";a:5:{s:4:"file";s:38:"reference-reference-design-150x150.png";s:5:"width";i:150;s:6:"height";i:150;s:9:"mime-type";s:9:"image/png";s:8:"filesize";i:38030;}s:12:"medium_large";a:5:{s:4:"file";s:39:"reference-reference-design-768x1986.png";s:5:"width";i:768;s:6:"height";i:1986;s:9:"mime-type";s:9:"image/png";s:8:"filesize";i:1931049;}s:9:"1536x1536";a:5:{s:4:"file";s:39:"reference-reference-design-594x1536.png";s:5:"width";i:594;s:6:"height";i:1536;s:9:"mime-type";s:9:"image/png";s:8:"filesize";i:1255044;}}s:10:"image_meta";a:13:{s:8:"aperture";s:1:"0";s:6:"credit";s:0:"";s:6:"camera";s:0:"";s:7:"caption";s:0:"";s:17:"created_timestamp";s:1:"0";s:9:"copyright";s:0:"";s:12:"focal_length";s:1:"0";s:3:"iso";s:1:"0";s:13:"shutter_speed";s:1:"0";s:5:"title";s:0:"";s:11:"orientation";s:1:"0";s:8:"keywords";a:0:{}s:3:"alt";s:0:"";}}'),
(379, 110, '_wp_attached_file', '2026/10/reference-transformations-crop.jpg'),
(380, 110, '_renewplus_asset', 'reference/transformations-crop.jpg'),
(381, 110, '_wp_attachment_image_alt', 'Transformations Crop'),
(382, 110, '_wp_attachment_metadata', 'a:6:{s:5:"width";i:780;s:6:"height";i:280;s:4:"file";s:42:"2026/10/reference-transformations-crop.jpg";s:8:"filesize";i:52891;s:5:"sizes";a:3:{s:6:"medium";a:5:{s:4:"file";s:42:"reference-transformations-crop-300x108.jpg";s:5:"width";i:300;s:6:"height";i:108;s:9:"mime-type";s:10:"image/jpeg";s:8:"filesize";i:8129;}s:9:"thumbnail";a:5:{s:4:"file";s:42:"reference-transformations-crop-150x150.jpg";s:5:"width";i:150;s:6:"height";i:150;s:9:"mime-type";s:10:"image/jpeg";s:8:"filesize";i:5284;}s:12:"medium_large";a:5:{s:4:"file";s:42:"reference-transformations-crop-768x276.jpg";s:5:"width";i:768;s:6:"height";i:276;s:9:"mime-type";s:10:"image/jpeg";s:8:"filesize";i:31838;}}s:10:"image_meta";a:13:{s:8:"aperture";s:1:"0";s:6:"credit";s:0:"";s:6:"camera";s:0:"";s:7:"caption";s:0:"";s:17:"created_timestamp";s:1:"0";s:9:"copyright";s:0:"";s:12:"focal_length";s:1:"0";s:3:"iso";s:1:"0";s:13:"shutter_speed";s:1:"0";s:5:"title";s:0:"";s:11:"orientation";s:1:"0";s:8:"keywords";a:0:{}s:3:"alt";s:0:"";}}'),
(383, 111, '_wp_attached_file', '2026/10/reference-treatments-crop.jpg'),
(384, 111, '_renewplus_asset', 'reference/treatments-crop.jpg'),
(385, 111, '_wp_attachment_image_alt', 'Treatments Crop'),
(386, 111, '_wp_attachment_metadata', 'a:6:{s:5:"width";i:780;s:6:"height";i:410;s:4:"file";s:37:"2026/10/reference-treatments-crop.jpg";s:8:"filesize";i:87019;s:5:"sizes";a:3:{s:6:"medium";a:5:{s:4:"file";s:37:"reference-treatments-crop-300x158.jpg";s:5:"width";i:300;s:6:"height";i:158;s:9:"mime-type";s:10:"image/jpeg";s:8:"filesize";i:13576;}s:9:"thumbnail";a:5:{s:4:"file";s:37:"reference-treatments-crop-150x150.jpg";s:5:"width";i:150;s:6:"height";i:150;s:9:"mime-type";s:10:"image/jpeg";s:8:"filesize";i:6858;}s:12:"medium_large";a:5:{s:4:"file";s:37:"reference-treatments-crop-768x404.jpg";s:5:"width";i:768;s:6:"height";i:404;s:9:"mime-type";s:10:"image/jpeg";s:8:"filesize";i:54027;}}s:10:"image_meta";a:13:{s:8:"aperture";s:1:"0";s:6:"credit";s:0:"";s:6:"camera";s:0:"";s:7:"caption";s:0:"";s:17:"created_timestamp";s:1:"0";s:9:"copyright";s:0:"";s:12:"focal_length";s:1:"0";s:3:"iso";s:1:"0";s:13:"shutter_speed";s:1:"0";s:5:"title";s:0:"";s:11:"orientation";s:1:"0";s:8:"keywords";a:0:{}s:3:"alt";s:0:"";}}'),
(387, 112, '_wp_attached_file', '2026/10/reference-treatments-sheet.webp'),
(388, 112, '_renewplus_asset', 'reference/treatments-sheet.webp'),
(389, 112, '_wp_attachment_image_alt', 'Treatments Sheet'),
(390, 112, '_wp_attachment_metadata', 'a:6:{s:5:"width";i:512;s:6:"height";i:285;s:4:"file";s:39:"2026/10/reference-treatments-sheet.webp";s:8:"filesize";i:25060;s:5:"sizes";a:2:{s:6:"medium";a:5:{s:4:"file";s:39:"reference-treatments-sheet-300x167.webp";s:5:"width";i:300;s:6:"height";i:167;s:9:"mime-type";s:10:"image/webp";s:8:"filesize";i:13078;}s:9:"thumbnail";a:5:{s:4:"file";s:39:"reference-treatments-sheet-150x150.webp";s:5:"width";i:150;s:6:"height";i:150;s:9:"mime-type";s:10:"image/webp";s:8:"filesize";i:6660;}}s:10:"image_meta";a:13:{s:8:"aperture";s:1:"0";s:6:"credit";s:0:"";s:6:"camera";s:0:"";s:7:"caption";s:0:"";s:17:"created_timestamp";s:1:"0";s:9:"copyright";s:0:"";s:12:"focal_length";s:1:"0";s:3:"iso";s:1:"0";s:13:"shutter_speed";s:1:"0";s:5:"title";s:0:"";s:11:"orientation";s:1:"0";s:8:"keywords";a:0:{}s:3:"alt";s:0:"";}}'),
(391, 113, '_wp_attached_file', '2026/10/results-result-acne.jpg'),
(392, 113, '_renewplus_asset', 'results/result-acne.jpg'),
(393, 113, '_wp_attachment_image_alt', 'Result Acne'),
(394, 113, '_wp_attachment_metadata', 'a:6:{s:5:"width";i:768;s:6:"height";i:512;s:4:"file";s:31:"2026/10/results-result-acne.jpg";s:8:"filesize";i:140695;s:5:"sizes";a:2:{s:6:"medium";a:5:{s:4:"file";s:31:"results-result-acne-300x200.jpg";s:5:"width";i:300;s:6:"height";i:200;s:9:"mime-type";s:10:"image/jpeg";s:8:"filesize";i:11089;}s:9:"thumbnail";a:5:{s:4:"file";s:31:"results-result-acne-150x150.jpg";s:5:"width";i:150;s:6:"height";i:150;s:9:"mime-type";s:10:"image/jpeg";s:8:"filesize";i:5126;}}s:10:"image_meta";a:13:{s:8:"aperture";s:1:"0";s:6:"credit";s:0:"";s:6:"camera";s:0:"";s:7:"caption";s:0:"";s:17:"created_timestamp";s:1:"0";s:9:"copyright";s:0:"";s:12:"focal_length";s:1:"0";s:3:"iso";s:1:"0";s:13:"shutter_speed";s:1:"0";s:5:"title";s:0:"";s:11:"orientation";s:1:"0";s:8:"keywords";a:0:{}s:3:"alt";s:0:"";}}'),
(395, 114, '_wp_attached_file', '2026/10/results-result-hair.jpg'),
(396, 114, '_renewplus_asset', 'results/result-hair.jpg'),
(397, 114, '_wp_attachment_image_alt', 'Result Hair'),
(398, 114, '_wp_attachment_metadata', 'a:6:{s:5:"width";i:768;s:6:"height";i:512;s:4:"file";s:31:"2026/10/results-result-hair.jpg";s:8:"filesize";i:177321;s:5:"sizes";a:2:{s:6:"medium";a:5:{s:4:"file";s:31:"results-result-hair-300x200.jpg";s:5:"width";i:300;s:6:"height";i:200;s:9:"mime-type";s:10:"image/jpeg";s:8:"filesize";i:15539;}s:9:"thumbnail";a:5:{s:4:"file";s:31:"results-result-hair-150x150.jpg";s:5:"width";i:150;s:6:"height";i:150;s:9:"mime-type";s:10:"image/jpeg";s:8:"filesize";i:6636;}}s:10:"image_meta";a:13:{s:8:"aperture";s:1:"0";s:6:"credit";s:0:"";s:6:"camera";s:0:"";s:7:"caption";s:0:"";s:17:"created_timestamp";s:1:"0";s:9:"copyright";s:0:"";s:12:"focal_length";s:1:"0";s:3:"iso";s:1:"0";s:13:"shutter_speed";s:1:"0";s:5:"title";s:0:"";s:11:"orientation";s:1:"0";s:8:"keywords";a:0:{}s:3:"alt";s:0:"";}}'),
(399, 115, '_wp_attached_file', '2026/10/results-result-prp.jpg'),
(400, 115, '_renewplus_asset', 'results/result-prp.jpg'),
(401, 115, '_wp_attachment_image_alt', 'Result Prp'),
(402, 115, '_wp_attachment_metadata', 'a:6:{s:5:"width";i:768;s:6:"height";i:512;s:4:"file";s:30:"2026/10/results-result-prp.jpg";s:8:"filesize";i:184107;s:5:"sizes";a:2:{s:6:"medium";a:5:{s:4:"file";s:30:"results-result-prp-300x200.jpg";s:5:"width";i:300;s:6:"height";i:200;s:9:"mime-type";s:10:"image/jpeg";s:8:"filesize";i:15748;}s:9:"thumbnail";a:5:{s:4:"file";s:30:"results-result-prp-150x150.jpg";s:5:"width";i:150;s:6:"height";i:150;s:9:"mime-type";s:10:"image/jpeg";s:8:"filesize";i:6929;}}s:10:"image_meta";a:13:{s:8:"aperture";s:1:"0";s:6:"credit";s:0:"";s:6:"camera";s:0:"";s:7:"caption";s:0:"";s:17:"created_timestamp";s:1:"0";s:9:"copyright";s:0:"";s:12:"focal_length";s:1:"0";s:3:"iso";s:1:"0";s:13:"shutter_speed";s:1:"0";s:5:"title";s:0:"";s:11:"orientation";s:1:"0";s:8:"keywords";a:0:{}s:3:"alt";s:0:"";}}'),
(403, 116, '_wp_attached_file', '2026/10/results-result-skin.jpg'),
(404, 116, '_renewplus_asset', 'results/result-skin.jpg'),
(405, 116, '_wp_attachment_image_alt', 'Result Skin') ;
INSERT INTO `rp_postmeta` ( `meta_id`, `post_id`, `meta_key`, `meta_value`) VALUES
(406, 116, '_wp_attachment_metadata', 'a:6:{s:5:"width";i:768;s:6:"height";i:512;s:4:"file";s:31:"2026/10/results-result-skin.jpg";s:8:"filesize";i:137490;s:5:"sizes";a:2:{s:6:"medium";a:5:{s:4:"file";s:31:"results-result-skin-300x200.jpg";s:5:"width";i:300;s:6:"height";i:200;s:9:"mime-type";s:10:"image/jpeg";s:8:"filesize";i:10522;}s:9:"thumbnail";a:5:{s:4:"file";s:31:"results-result-skin-150x150.jpg";s:5:"width";i:150;s:6:"height";i:150;s:9:"mime-type";s:10:"image/jpeg";s:8:"filesize";i:4866;}}s:10:"image_meta";a:13:{s:8:"aperture";s:1:"0";s:6:"credit";s:0:"";s:6:"camera";s:0:"";s:7:"caption";s:0:"";s:17:"created_timestamp";s:1:"0";s:9:"copyright";s:0:"";s:12:"focal_length";s:1:"0";s:3:"iso";s:1:"0";s:13:"shutter_speed";s:1:"0";s:5:"title";s:0:"";s:11:"orientation";s:1:"0";s:8:"keywords";a:0:{}s:3:"alt";s:0:"";}}'),
(407, 117, '_wp_attached_file', '2026/10/team-divya-rajendran.jpg'),
(408, 117, '_renewplus_asset', 'team/divya-rajendran.jpg'),
(409, 117, '_wp_attachment_image_alt', 'Divya Rajendran'),
(410, 117, '_wp_attachment_metadata', 'a:6:{s:5:"width";i:1080;s:6:"height";i:1080;s:4:"file";s:32:"2026/10/team-divya-rajendran.jpg";s:8:"filesize";i:417998;s:5:"sizes";a:4:{s:6:"medium";a:5:{s:4:"file";s:32:"team-divya-rajendran-300x300.jpg";s:5:"width";i:300;s:6:"height";i:300;s:9:"mime-type";s:10:"image/jpeg";s:8:"filesize";i:18710;}s:5:"large";a:5:{s:4:"file";s:34:"team-divya-rajendran-1024x1024.jpg";s:5:"width";i:1024;s:6:"height";i:1024;s:9:"mime-type";s:10:"image/jpeg";s:8:"filesize";i:115486;}s:9:"thumbnail";a:5:{s:4:"file";s:32:"team-divya-rajendran-150x150.jpg";s:5:"width";i:150;s:6:"height";i:150;s:9:"mime-type";s:10:"image/jpeg";s:8:"filesize";i:6406;}s:12:"medium_large";a:5:{s:4:"file";s:32:"team-divya-rajendran-768x768.jpg";s:5:"width";i:768;s:6:"height";i:768;s:9:"mime-type";s:10:"image/jpeg";s:8:"filesize";i:77122;}}s:10:"image_meta";a:13:{s:8:"aperture";s:1:"0";s:6:"credit";s:0:"";s:6:"camera";s:0:"";s:7:"caption";s:0:"";s:17:"created_timestamp";s:1:"0";s:9:"copyright";s:0:"";s:12:"focal_length";s:1:"0";s:3:"iso";s:1:"0";s:13:"shutter_speed";s:1:"0";s:5:"title";s:0:"";s:11:"orientation";s:1:"1";s:8:"keywords";a:0:{}s:3:"alt";s:0:"";}}'),
(411, 118, '_wp_attached_file', '2026/10/team-lokesh-balakrishnan.png'),
(412, 118, '_renewplus_asset', 'team/lokesh-balakrishnan.png'),
(413, 118, '_wp_attachment_image_alt', 'Lokesh Balakrishnan'),
(414, 118, '_wp_attachment_metadata', 'a:6:{s:5:"width";i:1080;s:6:"height";i:1080;s:4:"file";s:36:"2026/10/team-lokesh-balakrishnan.png";s:8:"filesize";i:1371888;s:5:"sizes";a:4:{s:6:"medium";a:5:{s:4:"file";s:36:"team-lokesh-balakrishnan-300x300.png";s:5:"width";i:300;s:6:"height";i:300;s:9:"mime-type";s:9:"image/png";s:8:"filesize";i:90388;}s:5:"large";a:5:{s:4:"file";s:38:"team-lokesh-balakrishnan-1024x1024.png";s:5:"width";i:1024;s:6:"height";i:1024;s:9:"mime-type";s:9:"image/png";s:8:"filesize";i:949425;}s:9:"thumbnail";a:5:{s:4:"file";s:36:"team-lokesh-balakrishnan-150x150.png";s:5:"width";i:150;s:6:"height";i:150;s:9:"mime-type";s:9:"image/png";s:8:"filesize";i:25212;}s:12:"medium_large";a:5:{s:4:"file";s:36:"team-lokesh-balakrishnan-768x768.png";s:5:"width";i:768;s:6:"height";i:768;s:9:"mime-type";s:9:"image/png";s:8:"filesize";i:564508;}}s:10:"image_meta";a:13:{s:8:"aperture";s:1:"0";s:6:"credit";s:0:"";s:6:"camera";s:0:"";s:7:"caption";s:0:"";s:17:"created_timestamp";s:1:"0";s:9:"copyright";s:0:"";s:12:"focal_length";s:1:"0";s:3:"iso";s:1:"0";s:13:"shutter_speed";s:1:"0";s:5:"title";s:0:"";s:11:"orientation";s:1:"0";s:8:"keywords";a:0:{}s:3:"alt";s:0:"";}}'),
(415, 119, '_wp_attached_file', '2026/10/treatments-acne-scar.jpg'),
(416, 119, '_renewplus_asset', 'treatments/acne-scar.jpg'),
(417, 119, '_wp_attachment_image_alt', 'Acne Scar'),
(418, 119, '_wp_attachment_metadata', 'a:6:{s:5:"width";i:500;s:6:"height";i:373;s:4:"file";s:32:"2026/10/treatments-acne-scar.jpg";s:8:"filesize";i:52680;s:5:"sizes";a:2:{s:6:"medium";a:5:{s:4:"file";s:32:"treatments-acne-scar-300x224.jpg";s:5:"width";i:300;s:6:"height";i:224;s:9:"mime-type";s:10:"image/jpeg";s:8:"filesize";i:10624;}s:9:"thumbnail";a:5:{s:4:"file";s:32:"treatments-acne-scar-150x150.jpg";s:5:"width";i:150;s:6:"height";i:150;s:9:"mime-type";s:10:"image/jpeg";s:8:"filesize";i:4837;}}s:10:"image_meta";a:13:{s:8:"aperture";s:1:"0";s:6:"credit";s:0:"";s:6:"camera";s:0:"";s:7:"caption";s:0:"";s:17:"created_timestamp";s:1:"0";s:9:"copyright";s:0:"";s:12:"focal_length";s:1:"0";s:3:"iso";s:1:"0";s:13:"shutter_speed";s:1:"0";s:5:"title";s:0:"";s:11:"orientation";s:1:"0";s:8:"keywords";a:0:{}s:3:"alt";s:0:"";}}'),
(419, 120, '_wp_attached_file', '2026/10/treatments-anti-aging.jpg'),
(420, 120, '_renewplus_asset', 'treatments/anti-aging.jpg'),
(421, 120, '_wp_attachment_image_alt', 'Anti Aging'),
(422, 120, '_wp_attachment_metadata', 'a:6:{s:5:"width";i:501;s:6:"height";i:373;s:4:"file";s:33:"2026/10/treatments-anti-aging.jpg";s:8:"filesize";i:55583;s:5:"sizes";a:2:{s:6:"medium";a:5:{s:4:"file";s:33:"treatments-anti-aging-300x223.jpg";s:5:"width";i:300;s:6:"height";i:223;s:9:"mime-type";s:10:"image/jpeg";s:8:"filesize";i:11282;}s:9:"thumbnail";a:5:{s:4:"file";s:33:"treatments-anti-aging-150x150.jpg";s:5:"width";i:150;s:6:"height";i:150;s:9:"mime-type";s:10:"image/jpeg";s:8:"filesize";i:4646;}}s:10:"image_meta";a:13:{s:8:"aperture";s:1:"0";s:6:"credit";s:0:"";s:6:"camera";s:0:"";s:7:"caption";s:0:"";s:17:"created_timestamp";s:1:"0";s:9:"copyright";s:0:"";s:12:"focal_length";s:1:"0";s:3:"iso";s:1:"0";s:13:"shutter_speed";s:1:"0";s:5:"title";s:0:"";s:11:"orientation";s:1:"0";s:8:"keywords";a:0:{}s:3:"alt";s:0:"";}}'),
(423, 121, '_wp_attached_file', '2026/10/treatments-beard-transplant.jpg'),
(424, 121, '_renewplus_asset', 'treatments/beard-transplant.jpg'),
(425, 121, '_wp_attachment_image_alt', 'Beard Transplant'),
(426, 121, '_wp_attachment_metadata', 'a:6:{s:5:"width";i:504;s:6:"height";i:248;s:4:"file";s:39:"2026/10/treatments-beard-transplant.jpg";s:8:"filesize";i:44529;s:5:"sizes";a:2:{s:6:"medium";a:5:{s:4:"file";s:39:"treatments-beard-transplant-300x148.jpg";s:5:"width";i:300;s:6:"height";i:148;s:9:"mime-type";s:10:"image/jpeg";s:8:"filesize";i:9888;}s:9:"thumbnail";a:5:{s:4:"file";s:39:"treatments-beard-transplant-150x150.jpg";s:5:"width";i:150;s:6:"height";i:150;s:9:"mime-type";s:10:"image/jpeg";s:8:"filesize";i:6172;}}s:10:"image_meta";a:13:{s:8:"aperture";s:1:"0";s:6:"credit";s:0:"";s:6:"camera";s:0:"";s:7:"caption";s:0:"";s:17:"created_timestamp";s:1:"0";s:9:"copyright";s:0:"";s:12:"focal_length";s:1:"0";s:3:"iso";s:1:"0";s:13:"shutter_speed";s:1:"0";s:5:"title";s:0:"";s:11:"orientation";s:1:"0";s:8:"keywords";a:0:{}s:3:"alt";s:0:"";}}'),
(427, 122, '_wp_attached_file', '2026/10/treatments-chemical-peel-treatment.jpg'),
(428, 122, '_renewplus_asset', 'treatments/chemical-peel-treatment.jpg'),
(429, 122, '_wp_attachment_image_alt', 'Chemical Peel Treatment'),
(430, 122, '_wp_attachment_metadata', 'a:6:{s:5:"width";i:504;s:6:"height";i:248;s:4:"file";s:46:"2026/10/treatments-chemical-peel-treatment.jpg";s:8:"filesize";i:38473;s:5:"sizes";a:2:{s:6:"medium";a:5:{s:4:"file";s:46:"treatments-chemical-peel-treatment-300x148.jpg";s:5:"width";i:300;s:6:"height";i:148;s:9:"mime-type";s:10:"image/jpeg";s:8:"filesize";i:8940;}s:9:"thumbnail";a:5:{s:4:"file";s:46:"treatments-chemical-peel-treatment-150x150.jpg";s:5:"width";i:150;s:6:"height";i:150;s:9:"mime-type";s:10:"image/jpeg";s:8:"filesize";i:5336;}}s:10:"image_meta";a:13:{s:8:"aperture";s:1:"0";s:6:"credit";s:0:"";s:6:"camera";s:0:"";s:7:"caption";s:0:"";s:17:"created_timestamp";s:1:"0";s:9:"copyright";s:0:"";s:12:"focal_length";s:1:"0";s:3:"iso";s:1:"0";s:13:"shutter_speed";s:1:"0";s:5:"title";s:0:"";s:11:"orientation";s:1:"0";s:8:"keywords";a:0:{}s:3:"alt";s:0:"";}}'),
(431, 123, '_wp_attached_file', '2026/10/treatments-dermaplaning-treatment.jpg'),
(432, 123, '_renewplus_asset', 'treatments/dermaplaning-treatment.jpg'),
(433, 123, '_wp_attachment_image_alt', 'Dermaplaning Treatment'),
(434, 123, '_wp_attachment_metadata', 'a:6:{s:5:"width";i:504;s:6:"height";i:248;s:4:"file";s:45:"2026/10/treatments-dermaplaning-treatment.jpg";s:8:"filesize";i:40137;s:5:"sizes";a:2:{s:6:"medium";a:5:{s:4:"file";s:45:"treatments-dermaplaning-treatment-300x148.jpg";s:5:"width";i:300;s:6:"height";i:148;s:9:"mime-type";s:10:"image/jpeg";s:8:"filesize";i:9336;}s:9:"thumbnail";a:5:{s:4:"file";s:45:"treatments-dermaplaning-treatment-150x150.jpg";s:5:"width";i:150;s:6:"height";i:150;s:9:"mime-type";s:10:"image/jpeg";s:8:"filesize";i:5024;}}s:10:"image_meta";a:13:{s:8:"aperture";s:1:"0";s:6:"credit";s:0:"";s:6:"camera";s:0:"";s:7:"caption";s:0:"";s:17:"created_timestamp";s:1:"0";s:9:"copyright";s:0:"";s:12:"focal_length";s:1:"0";s:3:"iso";s:1:"0";s:13:"shutter_speed";s:1:"0";s:5:"title";s:0:"";s:11:"orientation";s:1:"0";s:8:"keywords";a:0:{}s:3:"alt";s:0:"";}}'),
(435, 124, '_wp_attached_file', '2026/10/treatments-female-hair-transplant.jpg'),
(436, 124, '_renewplus_asset', 'treatments/female-hair-transplant.jpg'),
(437, 124, '_wp_attachment_image_alt', 'Female Hair Transplant'),
(438, 124, '_wp_attachment_metadata', 'a:6:{s:5:"width";i:504;s:6:"height";i:248;s:4:"file";s:45:"2026/10/treatments-female-hair-transplant.jpg";s:8:"filesize";i:43664;s:5:"sizes";a:2:{s:6:"medium";a:5:{s:4:"file";s:45:"treatments-female-hair-transplant-300x148.jpg";s:5:"width";i:300;s:6:"height";i:148;s:9:"mime-type";s:10:"image/jpeg";s:8:"filesize";i:9890;}s:9:"thumbnail";a:5:{s:4:"file";s:45:"treatments-female-hair-transplant-150x150.jpg";s:5:"width";i:150;s:6:"height";i:150;s:9:"mime-type";s:10:"image/jpeg";s:8:"filesize";i:6096;}}s:10:"image_meta";a:13:{s:8:"aperture";s:1:"0";s:6:"credit";s:0:"";s:6:"camera";s:0:"";s:7:"caption";s:0:"";s:17:"created_timestamp";s:1:"0";s:9:"copyright";s:0:"";s:12:"focal_length";s:1:"0";s:3:"iso";s:1:"0";s:13:"shutter_speed";s:1:"0";s:5:"title";s:0:"";s:11:"orientation";s:1:"0";s:8:"keywords";a:0:{}s:3:"alt";s:0:"";}}'),
(439, 125, '_wp_attached_file', '2026/10/treatments-fue-hair-treatment.jpg'),
(440, 125, '_renewplus_asset', 'treatments/fue-hair-treatment.jpg'),
(441, 125, '_wp_attachment_image_alt', 'Fue Hair Treatment'),
(442, 125, '_wp_attachment_metadata', 'a:6:{s:5:"width";i:504;s:6:"height";i:248;s:4:"file";s:41:"2026/10/treatments-fue-hair-treatment.jpg";s:8:"filesize";i:46529;s:5:"sizes";a:2:{s:6:"medium";a:5:{s:4:"file";s:41:"treatments-fue-hair-treatment-300x148.jpg";s:5:"width";i:300;s:6:"height";i:148;s:9:"mime-type";s:10:"image/jpeg";s:8:"filesize";i:10441;}s:9:"thumbnail";a:5:{s:4:"file";s:41:"treatments-fue-hair-treatment-150x150.jpg";s:5:"width";i:150;s:6:"height";i:150;s:9:"mime-type";s:10:"image/jpeg";s:8:"filesize";i:6550;}}s:10:"image_meta";a:13:{s:8:"aperture";s:1:"0";s:6:"credit";s:0:"";s:6:"camera";s:0:"";s:7:"caption";s:0:"";s:17:"created_timestamp";s:1:"0";s:9:"copyright";s:0:"";s:12:"focal_length";s:1:"0";s:3:"iso";s:1:"0";s:13:"shutter_speed";s:1:"0";s:5:"title";s:0:"";s:11:"orientation";s:1:"0";s:8:"keywords";a:0:{}s:3:"alt";s:0:"";}}'),
(443, 126, '_wp_attached_file', '2026/10/treatments-gfc-treatment.jpg'),
(444, 126, '_renewplus_asset', 'treatments/gfc-treatment.jpg'),
(445, 126, '_wp_attachment_image_alt', 'Gfc Treatment'),
(446, 126, '_wp_attachment_metadata', 'a:6:{s:5:"width";i:504;s:6:"height";i:248;s:4:"file";s:36:"2026/10/treatments-gfc-treatment.jpg";s:8:"filesize";i:39592;s:5:"sizes";a:2:{s:6:"medium";a:5:{s:4:"file";s:36:"treatments-gfc-treatment-300x148.jpg";s:5:"width";i:300;s:6:"height";i:148;s:9:"mime-type";s:10:"image/jpeg";s:8:"filesize";i:10171;}s:9:"thumbnail";a:5:{s:4:"file";s:36:"treatments-gfc-treatment-150x150.jpg";s:5:"width";i:150;s:6:"height";i:150;s:9:"mime-type";s:10:"image/jpeg";s:8:"filesize";i:5598;}}s:10:"image_meta";a:13:{s:8:"aperture";s:1:"0";s:6:"credit";s:0:"";s:6:"camera";s:0:"";s:7:"caption";s:0:"";s:17:"created_timestamp";s:1:"0";s:9:"copyright";s:0:"";s:12:"focal_length";s:1:"0";s:3:"iso";s:1:"0";s:13:"shutter_speed";s:1:"0";s:5:"title";s:0:"";s:11:"orientation";s:1:"0";s:8:"keywords";a:0:{}s:3:"alt";s:0:"";}}'),
(447, 127, '_wp_attached_file', '2026/10/treatments-gfc.jpg'),
(448, 127, '_renewplus_asset', 'treatments/gfc.jpg'),
(449, 127, '_wp_attachment_image_alt', 'Gfc'),
(450, 127, '_wp_attachment_metadata', 'a:6:{s:5:"width";i:501;s:6:"height";i:373;s:4:"file";s:26:"2026/10/treatments-gfc.jpg";s:8:"filesize";i:50510;s:5:"sizes";a:2:{s:6:"medium";a:5:{s:4:"file";s:26:"treatments-gfc-300x223.jpg";s:5:"width";i:300;s:6:"height";i:223;s:9:"mime-type";s:10:"image/jpeg";s:8:"filesize";i:12311;}s:9:"thumbnail";a:5:{s:4:"file";s:26:"treatments-gfc-150x150.jpg";s:5:"width";i:150;s:6:"height";i:150;s:9:"mime-type";s:10:"image/jpeg";s:8:"filesize";i:5875;}}s:10:"image_meta";a:13:{s:8:"aperture";s:1:"0";s:6:"credit";s:0:"";s:6:"camera";s:0:"";s:7:"caption";s:0:"";s:17:"created_timestamp";s:1:"0";s:9:"copyright";s:0:"";s:12:"focal_length";s:1:"0";s:3:"iso";s:1:"0";s:13:"shutter_speed";s:1:"0";s:5:"title";s:0:"";s:11:"orientation";s:1:"0";s:8:"keywords";a:0:{}s:3:"alt";s:0:"";}}'),
(451, 128, '_wp_attached_file', '2026/10/treatments-hair-transplant.jpg'),
(452, 128, '_renewplus_asset', 'treatments/hair-transplant.jpg'),
(453, 128, '_wp_attachment_image_alt', 'Hair Transplant'),
(454, 128, '_wp_attachment_metadata', 'a:6:{s:5:"width";i:501;s:6:"height";i:373;s:4:"file";s:38:"2026/10/treatments-hair-transplant.jpg";s:8:"filesize";i:66123;s:5:"sizes";a:2:{s:6:"medium";a:5:{s:4:"file";s:38:"treatments-hair-transplant-300x223.jpg";s:5:"width";i:300;s:6:"height";i:223;s:9:"mime-type";s:10:"image/jpeg";s:8:"filesize";i:14072;}s:9:"thumbnail";a:5:{s:4:"file";s:38:"treatments-hair-transplant-150x150.jpg";s:5:"width";i:150;s:6:"height";i:150;s:9:"mime-type";s:10:"image/jpeg";s:8:"filesize";i:6402;}}s:10:"image_meta";a:13:{s:8:"aperture";s:1:"0";s:6:"credit";s:0:"";s:6:"camera";s:0:"";s:7:"caption";s:0:"";s:17:"created_timestamp";s:1:"0";s:9:"copyright";s:0:"";s:12:"focal_length";s:1:"0";s:3:"iso";s:1:"0";s:13:"shutter_speed";s:1:"0";s:5:"title";s:0:"";s:11:"orientation";s:1:"0";s:8:"keywords";a:0:{}s:3:"alt";s:0:"";}}'),
(455, 129, '_wp_attached_file', '2026/10/treatments-hydrafacial-treatment.jpg'),
(456, 129, '_renewplus_asset', 'treatments/hydrafacial-treatment.jpg'),
(457, 129, '_wp_attachment_image_alt', 'Hydrafacial Treatment'),
(458, 129, '_wp_attachment_metadata', 'a:6:{s:5:"width";i:504;s:6:"height";i:248;s:4:"file";s:44:"2026/10/treatments-hydrafacial-treatment.jpg";s:8:"filesize";i:35289;s:5:"sizes";a:2:{s:6:"medium";a:5:{s:4:"file";s:44:"treatments-hydrafacial-treatment-300x148.jpg";s:5:"width";i:300;s:6:"height";i:148;s:9:"mime-type";s:10:"image/jpeg";s:8:"filesize";i:8682;}s:9:"thumbnail";a:5:{s:4:"file";s:44:"treatments-hydrafacial-treatment-150x150.jpg";s:5:"width";i:150;s:6:"height";i:150;s:9:"mime-type";s:10:"image/jpeg";s:8:"filesize";i:4934;}}s:10:"image_meta";a:13:{s:8:"aperture";s:1:"0";s:6:"credit";s:0:"";s:6:"camera";s:0:"";s:7:"caption";s:0:"";s:17:"created_timestamp";s:1:"0";s:9:"copyright";s:0:"";s:12:"focal_length";s:1:"0";s:3:"iso";s:1:"0";s:13:"shutter_speed";s:1:"0";s:5:"title";s:0:"";s:11:"orientation";s:1:"0";s:8:"keywords";a:0:{}s:3:"alt";s:0:"";}}'),
(459, 130, '_wp_attached_file', '2026/10/treatments-iv-glutathione-treatment.jpg'),
(460, 130, '_renewplus_asset', 'treatments/iv-glutathione-treatment.jpg'),
(461, 130, '_wp_attachment_image_alt', 'Iv Glutathione Treatment'),
(462, 130, '_wp_attachment_metadata', 'a:6:{s:5:"width";i:760;s:6:"height";i:248;s:4:"file";s:47:"2026/10/treatments-iv-glutathione-treatment.jpg";s:8:"filesize";i:49272;s:5:"sizes";a:2:{s:6:"medium";a:5:{s:4:"file";s:46:"treatments-iv-glutathione-treatment-300x98.jpg";s:5:"width";i:300;s:6:"height";i:98;s:9:"mime-type";s:10:"image/jpeg";s:8:"filesize";i:6443;}s:9:"thumbnail";a:5:{s:4:"file";s:47:"treatments-iv-glutathione-treatment-150x150.jpg";s:5:"width";i:150;s:6:"height";i:150;s:9:"mime-type";s:10:"image/jpeg";s:8:"filesize";i:4660;}}s:10:"image_meta";a:13:{s:8:"aperture";s:1:"0";s:6:"credit";s:0:"";s:6:"camera";s:0:"";s:7:"caption";s:0:"";s:17:"created_timestamp";s:1:"0";s:9:"copyright";s:0:"";s:12:"focal_length";s:1:"0";s:3:"iso";s:1:"0";s:13:"shutter_speed";s:1:"0";s:5:"title";s:0:"";s:11:"orientation";s:1:"0";s:8:"keywords";a:0:{}s:3:"alt";s:0:"";}}'),
(463, 131, '_wp_attached_file', '2026/10/treatments-laser.jpg'),
(464, 131, '_renewplus_asset', 'treatments/laser.jpg'),
(465, 131, '_wp_attachment_image_alt', 'Laser'),
(466, 131, '_wp_attachment_metadata', 'a:6:{s:5:"width";i:500;s:6:"height";i:389;s:4:"file";s:28:"2026/10/treatments-laser.jpg";s:8:"filesize";i:50642;s:5:"sizes";a:2:{s:6:"medium";a:5:{s:4:"file";s:28:"treatments-laser-300x233.jpg";s:5:"width";i:300;s:6:"height";i:233;s:9:"mime-type";s:10:"image/jpeg";s:8:"filesize";i:12065;}s:9:"thumbnail";a:5:{s:4:"file";s:28:"treatments-laser-150x150.jpg";s:5:"width";i:150;s:6:"height";i:150;s:9:"mime-type";s:10:"image/jpeg";s:8:"filesize";i:5246;}}s:10:"image_meta";a:13:{s:8:"aperture";s:1:"0";s:6:"credit";s:0:"";s:6:"camera";s:0:"";s:7:"caption";s:0:"";s:17:"created_timestamp";s:1:"0";s:9:"copyright";s:0:"";s:12:"focal_length";s:1:"0";s:3:"iso";s:1:"0";s:13:"shutter_speed";s:1:"0";s:5:"title";s:0:"";s:11:"orientation";s:1:"0";s:8:"keywords";a:0:{}s:3:"alt";s:0:"";}}'),
(467, 132, '_wp_attached_file', '2026/10/treatments-mesotherapy-hair-treatment.jpg'),
(468, 132, '_renewplus_asset', 'treatments/mesotherapy-hair-treatment.jpg'),
(469, 132, '_wp_attachment_image_alt', 'Mesotherapy Hair Treatment'),
(470, 132, '_wp_attachment_metadata', 'a:6:{s:5:"width";i:504;s:6:"height";i:248;s:4:"file";s:49:"2026/10/treatments-mesotherapy-hair-treatment.jpg";s:8:"filesize";i:56092;s:5:"sizes";a:2:{s:6:"medium";a:5:{s:4:"file";s:49:"treatments-mesotherapy-hair-treatment-300x148.jpg";s:5:"width";i:300;s:6:"height";i:148;s:9:"mime-type";s:10:"image/jpeg";s:8:"filesize";i:13053;}s:9:"thumbnail";a:5:{s:4:"file";s:49:"treatments-mesotherapy-hair-treatment-150x150.jpg";s:5:"width";i:150;s:6:"height";i:150;s:9:"mime-type";s:10:"image/jpeg";s:8:"filesize";i:7887;}}s:10:"image_meta";a:13:{s:8:"aperture";s:1:"0";s:6:"credit";s:0:"";s:6:"camera";s:0:"";s:7:"caption";s:0:"";s:17:"created_timestamp";s:1:"0";s:9:"copyright";s:0:"";s:12:"focal_length";s:1:"0";s:3:"iso";s:1:"0";s:13:"shutter_speed";s:1:"0";s:5:"title";s:0:"";s:11:"orientation";s:1:"0";s:8:"keywords";a:0:{}s:3:"alt";s:0:"";}}'),
(471, 133, '_wp_attached_file', '2026/10/treatments-prp-treatment.jpg'),
(472, 133, '_renewplus_asset', 'treatments/prp-treatment.jpg'),
(473, 133, '_wp_attachment_image_alt', 'Prp Treatment'),
(474, 133, '_wp_attachment_metadata', 'a:6:{s:5:"width";i:504;s:6:"height";i:248;s:4:"file";s:36:"2026/10/treatments-prp-treatment.jpg";s:8:"filesize";i:37797;s:5:"sizes";a:2:{s:6:"medium";a:5:{s:4:"file";s:36:"treatments-prp-treatment-300x148.jpg";s:5:"width";i:300;s:6:"height";i:148;s:9:"mime-type";s:10:"image/jpeg";s:8:"filesize";i:9893;}s:9:"thumbnail";a:5:{s:4:"file";s:36:"treatments-prp-treatment-150x150.jpg";s:5:"width";i:150;s:6:"height";i:150;s:9:"mime-type";s:10:"image/jpeg";s:8:"filesize";i:5898;}}s:10:"image_meta";a:13:{s:8:"aperture";s:1:"0";s:6:"credit";s:0:"";s:6:"camera";s:0:"";s:7:"caption";s:0:"";s:17:"created_timestamp";s:1:"0";s:9:"copyright";s:0:"";s:12:"focal_length";s:1:"0";s:3:"iso";s:1:"0";s:13:"shutter_speed";s:1:"0";s:5:"title";s:0:"";s:11:"orientation";s:1:"0";s:8:"keywords";a:0:{}s:3:"alt";s:0:"";}}'),
(475, 134, '_wp_attached_file', '2026/10/treatments-prp.jpg'),
(476, 134, '_renewplus_asset', 'treatments/prp.jpg'),
(477, 134, '_wp_attachment_image_alt', 'Prp'),
(478, 134, '_wp_attachment_metadata', 'a:6:{s:5:"width";i:501;s:6:"height";i:389;s:4:"file";s:26:"2026/10/treatments-prp.jpg";s:8:"filesize";i:51308;s:5:"sizes";a:2:{s:6:"medium";a:5:{s:4:"file";s:26:"treatments-prp-300x233.jpg";s:5:"width";i:300;s:6:"height";i:233;s:9:"mime-type";s:10:"image/jpeg";s:8:"filesize";i:12610;}s:9:"thumbnail";a:5:{s:4:"file";s:26:"treatments-prp-150x150.jpg";s:5:"width";i:150;s:6:"height";i:150;s:9:"mime-type";s:10:"image/jpeg";s:8:"filesize";i:5754;}}s:10:"image_meta";a:13:{s:8:"aperture";s:1:"0";s:6:"credit";s:0:"";s:6:"camera";s:0:"";s:7:"caption";s:0:"";s:17:"created_timestamp";s:1:"0";s:9:"copyright";s:0:"";s:12:"focal_length";s:1:"0";s:3:"iso";s:1:"0";s:13:"shutter_speed";s:1:"0";s:5:"title";s:0:"";s:11:"orientation";s:1:"0";s:8:"keywords";a:0:{}s:3:"alt";s:0:"";}}'),
(479, 135, '_wp_attached_file', '2026/10/treatments-q-switch-laser-treatment.jpg'),
(480, 135, '_renewplus_asset', 'treatments/q-switch-laser-treatment.jpg'),
(481, 135, '_wp_attachment_image_alt', 'Q Switch Laser Treatment'),
(482, 135, '_wp_attachment_metadata', 'a:6:{s:5:"width";i:760;s:6:"height";i:248;s:4:"file";s:47:"2026/10/treatments-q-switch-laser-treatment.jpg";s:8:"filesize";i:56441;s:5:"sizes";a:2:{s:6:"medium";a:5:{s:4:"file";s:46:"treatments-q-switch-laser-treatment-300x98.jpg";s:5:"width";i:300;s:6:"height";i:98;s:9:"mime-type";s:10:"image/jpeg";s:8:"filesize";i:7849;}s:9:"thumbnail";a:5:{s:4:"file";s:47:"treatments-q-switch-laser-treatment-150x150.jpg";s:5:"width";i:150;s:6:"height";i:150;s:9:"mime-type";s:10:"image/jpeg";s:8:"filesize";i:5199;}}s:10:"image_meta";a:13:{s:8:"aperture";s:1:"0";s:6:"credit";s:0:"";s:6:"camera";s:0:"";s:7:"caption";s:0:"";s:17:"created_timestamp";s:1:"0";s:9:"copyright";s:0:"";s:12:"focal_length";s:1:"0";s:3:"iso";s:1:"0";s:13:"shutter_speed";s:1:"0";s:5:"title";s:0:"";s:11:"orientation";s:1:"0";s:8:"keywords";a:0:{}s:3:"alt";s:0:"";}}'),
(483, 136, '_wp_attached_file', '2026/10/treatments-scalp.jpg'),
(484, 136, '_renewplus_asset', 'treatments/scalp.jpg'),
(485, 136, '_wp_attachment_image_alt', 'Scalp'),
(486, 136, '_wp_attachment_metadata', 'a:6:{s:5:"width";i:501;s:6:"height";i:389;s:4:"file";s:28:"2026/10/treatments-scalp.jpg";s:8:"filesize";i:80775;s:5:"sizes";a:2:{s:6:"medium";a:5:{s:4:"file";s:28:"treatments-scalp-300x233.jpg";s:5:"width";i:300;s:6:"height";i:233;s:9:"mime-type";s:10:"image/jpeg";s:8:"filesize";i:18295;}s:9:"thumbnail";a:5:{s:4:"file";s:28:"treatments-scalp-150x150.jpg";s:5:"width";i:150;s:6:"height";i:150;s:9:"mime-type";s:10:"image/jpeg";s:8:"filesize";i:7239;}}s:10:"image_meta";a:13:{s:8:"aperture";s:1:"0";s:6:"credit";s:0:"";s:6:"camera";s:0:"";s:7:"caption";s:0:"";s:17:"created_timestamp";s:1:"0";s:9:"copyright";s:0:"";s:12:"focal_length";s:1:"0";s:3:"iso";s:1:"0";s:13:"shutter_speed";s:1:"0";s:5:"title";s:0:"";s:11:"orientation";s:1:"0";s:8:"keywords";a:0:{}s:3:"alt";s:0:"";}}'),
(487, 137, '_wp_attached_file', '2026/10/treatments-skin-rejuvenation.jpg'),
(488, 137, '_renewplus_asset', 'treatments/skin-rejuvenation.jpg'),
(489, 137, '_wp_attachment_image_alt', 'Skin Rejuvenation'),
(490, 137, '_wp_attachment_metadata', 'a:6:{s:5:"width";i:501;s:6:"height";i:389;s:4:"file";s:40:"2026/10/treatments-skin-rejuvenation.jpg";s:8:"filesize";i:49251;s:5:"sizes";a:2:{s:6:"medium";a:5:{s:4:"file";s:40:"treatments-skin-rejuvenation-300x233.jpg";s:5:"width";i:300;s:6:"height";i:233;s:9:"mime-type";s:10:"image/jpeg";s:8:"filesize";i:10636;}s:9:"thumbnail";a:5:{s:4:"file";s:40:"treatments-skin-rejuvenation-150x150.jpg";s:5:"width";i:150;s:6:"height";i:150;s:9:"mime-type";s:10:"image/jpeg";s:8:"filesize";i:4832;}}s:10:"image_meta";a:13:{s:8:"aperture";s:1:"0";s:6:"credit";s:0:"";s:6:"camera";s:0:"";s:7:"caption";s:0:"";s:17:"created_timestamp";s:1:"0";s:9:"copyright";s:0:"";s:12:"focal_length";s:1:"0";s:3:"iso";s:1:"0";s:13:"shutter_speed";s:1:"0";s:5:"title";s:0:"";s:11:"orientation";s:1:"0";s:8:"keywords";a:0:{}s:3:"alt";s:0:"";}}'),
(492, 138, '_edit_lock', '1791627699:1'),
(493, 138, '_wp_page_template', 'page-treatment-details.php'),
(494, 140, '_wp_page_template', 'page-treatment-details.php'),
(495, 140, '_renewplus_service_sample_slug', 'gfc-treatment'),
(498, 142, '_wp_page_template', 'page-treatment-details.php'),
(499, 142, '_renewplus_service_sample_slug', 'fue-hair-treatment'),
(500, 143, '_wp_page_template', 'page-treatment-details.php'),
(501, 143, '_renewplus_service_sample_slug', 'beard-transplant'),
(502, 144, '_wp_page_template', 'page-treatment-details.php'),
(503, 144, '_renewplus_service_sample_slug', 'mesotherapy-hair-treatment'),
(504, 145, '_wp_page_template', 'page-treatment-details.php'),
(505, 145, '_renewplus_service_sample_slug', 'female-hair-transplant'),
(506, 146, '_wp_page_template', 'page-treatment-details.php'),
(507, 146, '_renewplus_service_sample_slug', 'hydrafacial-treatment'),
(508, 147, '_wp_page_template', 'page-treatment-details.php') ;
INSERT INTO `rp_postmeta` ( `meta_id`, `post_id`, `meta_key`, `meta_value`) VALUES
(509, 147, '_renewplus_service_sample_slug', 'derma-planing-treatment'),
(510, 148, '_wp_page_template', 'page-treatment-details.php'),
(511, 148, '_renewplus_service_sample_slug', 'chemical-peel-treatment'),
(512, 149, '_wp_page_template', 'page-treatment-details.php'),
(513, 149, '_renewplus_service_sample_slug', 'q-switch-laser-treatment'),
(514, 150, '_wp_page_template', 'page-treatment-details.php'),
(515, 150, '_renewplus_service_sample_slug', 'iv-glutathione-treatment'),
(516, 138, '_renewplus_service_sample_slug', 'prp-treatment'),
(517, 142, '_edit_lock', '1791627813:1'),
(518, 151, '_wp_page_template', 'page-treatment-list.php'),
(519, 151, '_renewplus_treatment_category', 'hair'),
(520, 152, '_wp_page_template', 'page-treatment-list.php'),
(521, 152, '_renewplus_treatment_category', 'skin'),
(522, 151, '_edit_lock', '1791630334:1'),
(523, 153, '_renewplus_category_label', 'Non-surgical'),
(524, 153, '_renewplus_subtitle', 'Growth Factor Concentrate'),
(525, 153, '_renewplus_detail_page_url', 'https://renewgroups.com/renewplus/gfc-treatment-2/?treatment=gfc-treatment'),
(526, 153, '_thumbnail_id', '126'),
(527, 154, '_renewplus_category_label', 'Non-surgical'),
(528, 154, '_renewplus_subtitle', 'Platelet-Rich Plasma'),
(529, 154, '_renewplus_detail_page_url', 'https://renewgroups.com/renewplus/prp-treatment-2/?treatment=prp-treatment'),
(530, 154, '_thumbnail_id', '133'),
(531, 155, '_renewplus_category_label', 'Surgical'),
(532, 155, '_renewplus_subtitle', 'Follicular Unit Extraction'),
(533, 155, '_renewplus_detail_page_url', 'https://renewgroups.com/renewplus/fue-hair-treatment-2/?treatment=fue-hair-treatment'),
(534, 155, '_thumbnail_id', '125'),
(535, 156, '_renewplus_category_label', 'Surgical'),
(536, 156, '_renewplus_subtitle', 'Natural Beard Restoration'),
(537, 156, '_renewplus_detail_page_url', 'https://renewgroups.com/renewplus/beard-transplant-2/?treatment=beard-transplant'),
(538, 156, '_thumbnail_id', '121'),
(539, 157, '_renewplus_category_label', 'Non-surgical'),
(540, 157, '_renewplus_subtitle', 'Nutrient Scalp Therapy'),
(541, 157, '_renewplus_detail_page_url', 'https://renewgroups.com/renewplus/mesotherapy-hair-treatment-2/?treatment=mesotherapy-hair-treatment'),
(542, 157, '_thumbnail_id', '132'),
(543, 158, '_renewplus_category_label', 'Surgical'),
(544, 158, '_renewplus_subtitle', 'Restoration Designed for Women'),
(545, 158, '_renewplus_detail_page_url', 'https://renewgroups.com/renewplus/female-hair-transplant-2/?treatment=female-hair-transplant'),
(546, 158, '_thumbnail_id', '124'),
(547, 159, '_renewplus_category_label', 'Non-surgical'),
(548, 159, '_renewplus_subtitle', 'Cleanse, Extract & Hydrate'),
(549, 159, '_renewplus_detail_page_url', 'https://renewgroups.com/renewplus/hydrafacial-treatment-2/?treatment=hydrafacial-treatment'),
(550, 159, '_thumbnail_id', '129'),
(551, 160, '_renewplus_category_label', 'Non-surgical'),
(552, 160, '_renewplus_subtitle', 'Smooth & Brighten'),
(553, 160, '_renewplus_detail_page_url', 'https://renewgroups.com/renewplus/derma-planing-treatment/?treatment=derma-planing-treatment'),
(554, 160, '_thumbnail_id', '123'),
(555, 161, '_renewplus_category_label', 'Non-surgical'),
(556, 161, '_renewplus_subtitle', 'Targeted Skin Renewal'),
(557, 161, '_renewplus_detail_page_url', 'https://renewgroups.com/renewplus/chemical-peel-treatment-2/?treatment=chemical-peel-treatment'),
(558, 161, '_thumbnail_id', '122'),
(559, 162, '_renewplus_category_label', 'Non-surgical'),
(560, 162, '_renewplus_subtitle', 'Pigmentation & Tattoo Care'),
(561, 162, '_renewplus_detail_page_url', 'https://renewgroups.com/renewplus/q-switch-laser-treatment-2/?treatment=q-switch-laser-treatment'),
(562, 162, '_thumbnail_id', '135'),
(563, 163, '_renewplus_category_label', 'Non-surgical'),
(564, 163, '_renewplus_subtitle', 'Antioxidant Skin Support'),
(565, 163, '_renewplus_detail_page_url', 'https://renewgroups.com/renewplus/iv-glutathione-treatment-2/?treatment=iv-glutathione-treatment'),
(566, 163, '_thumbnail_id', '130'),
(567, 162, '_edit_lock', '1791629499:1'),
(568, 164, '_edit_lock', '1791629464:1'),
(569, 167, '_renewplus_city', 'Madurai'),
(570, 167, '_renewplus_state', 'Tamil Nadu'),
(571, 167, '_renewplus_phone_number', '+91 90800 86365'),
(572, 167, '_thumbnail_id', '95'),
(573, 168, '_renewplus_city', 'Chennai'),
(574, 168, '_renewplus_state', 'Tamil Nadu'),
(575, 168, '_renewplus_phone_number', '+91 90800 86365'),
(576, 168, '_thumbnail_id', '279'),
(577, 169, '_renewplus_city', 'Thiruvallur'),
(578, 169, '_renewplus_state', 'Tamil Nadu'),
(579, 169, '_renewplus_phone_number', '+91 90800 86365'),
(580, 169, '_thumbnail_id', '281'),
(581, 170, '_renewplus_city', 'Thanjavur'),
(582, 170, '_renewplus_state', 'Tamil Nadu'),
(583, 170, '_renewplus_phone_number', '+91 90800 86365'),
(584, 170, '_thumbnail_id', '283'),
(585, 171, '_renewplus_city', 'Salem'),
(586, 171, '_renewplus_state', 'Tamil Nadu'),
(587, 171, '_renewplus_phone_number', '+91 90800 86365'),
(588, 171, '_thumbnail_id', '84'),
(589, 172, '_renewplus_city', 'Karaikal'),
(590, 172, '_renewplus_state', 'Puducherry'),
(591, 172, '_renewplus_phone_number', '+91 90800 86365'),
(592, 172, '_thumbnail_id', '82'),
(593, 173, '_renewplus_city', 'Coimbatore'),
(594, 173, '_renewplus_state', 'Tamil Nadu'),
(595, 173, '_renewplus_phone_number', '+91 90800 86365'),
(596, 173, '_thumbnail_id', '94'),
(597, 174, '_renewplus_city', 'Tirunelveli'),
(598, 174, '_renewplus_state', 'Tamil Nadu'),
(599, 174, '_renewplus_phone_number', '+91 90800 86365'),
(600, 174, '_thumbnail_id', '282'),
(601, 175, '_renewplus_city', 'Bengaluru'),
(602, 175, '_renewplus_state', 'Karnataka'),
(603, 175, '_renewplus_phone_number', '+91 90800 86365'),
(604, 175, '_thumbnail_id', '280'),
(605, 176, '_renewplus_city', 'Trichy'),
(606, 176, '_renewplus_state', 'Tamil Nadu'),
(607, 176, '_renewplus_phone_number', '+91 90800 86365'),
(608, 176, '_thumbnail_id', '284') ;
INSERT INTO `rp_postmeta` ( `meta_id`, `post_id`, `meta_key`, `meta_value`) VALUES
(609, 177, '_renewplus_city', 'Tiruppur'),
(610, 177, '_renewplus_state', 'Tamil Nadu'),
(611, 177, '_renewplus_phone_number', '+91 90800 86365'),
(612, 177, '_thumbnail_id', '285'),
(613, 178, '_renewplus_city', 'Thenkasi'),
(614, 178, '_renewplus_state', 'Tamil Nadu'),
(615, 178, '_renewplus_phone_number', '+91 90800 86365'),
(616, 178, '_thumbnail_id', '86'),
(617, 179, '_renewplus_treatment_name', 'Hair Transplant Results'),
(618, 179, '_renewplus_category_hairskin', 'hair'),
(619, 179, '_thumbnail_id', '114'),
(620, 180, '_renewplus_treatment_name', 'PRP Therapy Results'),
(621, 180, '_renewplus_category_hairskin', 'hair'),
(622, 180, '_thumbnail_id', '115'),
(623, 181, '_renewplus_treatment_name', 'Acne Scar Treatment'),
(624, 181, '_renewplus_category_hairskin', 'skin'),
(625, 181, '_thumbnail_id', '113'),
(626, 182, '_renewplus_treatment_name', 'Skin Rejuvenation'),
(627, 182, '_renewplus_category_hairskin', 'skin'),
(628, 182, '_thumbnail_id', '116'),
(629, 183, '_wp_page_template', 'page-clinics.php'),
(630, 183, '_renewplus_listing_eyebrow', 'OUR CENTRES'),
(631, 184, '_wp_page_template', 'page-core-list.php'),
(632, 184, '_renewplus_listing_eyebrow', 'REAL RESULTS'),
(633, 178, '_edit_lock', '1791631494:1'),
(634, 172, '_edit_lock', '1791631698:1'),
(635, 168, '_renewplus_area', 'Medavakkam'),
(636, 168, '_renewplus_full_address', 'Second Floor, 4/799, Velachery Main Rd, Near Jeyachandran Textiles, Medavakkam, Chennai, Tamil Nadu - 600100'),
(637, 168, '_renewplus_latitude', '12.9249'),
(638, 168, '_renewplus_longitude', '80.1'),
(639, 168, '_renewplus_opening_hours', '9:00 AM – 8:00 PM'),
(640, 168, '_renewplus_popular_tag_yes_or_empty', 'yes'),
(641, 168, '_renewplus_map_label_on_left_yes_or_empty', ''),
(642, 168, '_renewplus_coming_soon_yes_or_empty', ''),
(643, 167, '_renewplus_area', 'KK Nagar'),
(644, 167, '_renewplus_full_address', 'No: 155, Second Floor, 80 Feet Rd, LIG Colony, KK Nagar, Madurai, Tamil Nadu - 625020'),
(645, 167, '_renewplus_latitude', '9.9252'),
(646, 167, '_renewplus_longitude', '78.1198'),
(647, 167, '_renewplus_opening_hours', '9:00 AM – 8:00 PM'),
(648, 167, '_renewplus_popular_tag_yes_or_empty', 'yes'),
(649, 167, '_renewplus_map_label_on_left_yes_or_empty', ''),
(650, 167, '_renewplus_coming_soon_yes_or_empty', ''),
(651, 173, '_renewplus_area', 'R.S. Puram'),
(652, 173, '_renewplus_full_address', 'No. 36/21A, 4th Floor, Ashirwad Complex, Diwan Bahadur Rd, R.S. Puram, Coimbatore, Tamil Nadu - 641002'),
(653, 173, '_renewplus_latitude', '11.0168'),
(654, 173, '_renewplus_longitude', '76.9558'),
(655, 173, '_renewplus_opening_hours', '9:00 AM – 8:00 PM'),
(656, 173, '_renewplus_popular_tag_yes_or_empty', ''),
(657, 173, '_renewplus_map_label_on_left_yes_or_empty', 'yes'),
(658, 173, '_renewplus_coming_soon_yes_or_empty', ''),
(659, 175, '_renewplus_area', 'Rajaji Nagar'),
(660, 175, '_renewplus_full_address', '277/42, 1st Floor, BDA 67th Cross Road, 5th Block, Rajaji Nagar, Bengaluru, Karnataka - 560010'),
(661, 175, '_renewplus_latitude', '12.9961'),
(662, 175, '_renewplus_longitude', '77.57'),
(663, 175, '_renewplus_opening_hours', '9:00 AM – 8:00 PM'),
(664, 175, '_renewplus_popular_tag_yes_or_empty', ''),
(665, 175, '_renewplus_map_label_on_left_yes_or_empty', ''),
(666, 175, '_renewplus_coming_soon_yes_or_empty', ''),
(667, 171, '_renewplus_area', 'Swarnapuri'),
(668, 171, '_renewplus_full_address', '270/1, Bharathi St, Swarnapuri, Salem, Tamil Nadu - 636004'),
(669, 171, '_renewplus_latitude', '11.6643'),
(670, 171, '_renewplus_longitude', '78.146'),
(671, 171, '_renewplus_opening_hours', '9:00 AM – 8:00 PM'),
(672, 171, '_renewplus_popular_tag_yes_or_empty', ''),
(673, 171, '_renewplus_map_label_on_left_yes_or_empty', ''),
(674, 171, '_renewplus_coming_soon_yes_or_empty', ''),
(675, 169, '_renewplus_area', 'Kakkalur'),
(676, 169, '_renewplus_full_address', 'RSR Complex, Plot no 3689, Kakkalur Bypass Rd, next to ICICI Bank, near Indian Oil petrol pump, Ma. Po. Si. Nagar, Kakkalur, Tamil Nadu - 602001'),
(677, 169, '_renewplus_latitude', '13.1431'),
(678, 169, '_renewplus_longitude', '79.908'),
(679, 169, '_renewplus_opening_hours', '9:00 AM – 8:00 PM'),
(680, 169, '_renewplus_popular_tag_yes_or_empty', ''),
(681, 169, '_renewplus_map_label_on_left_yes_or_empty', 'yes'),
(682, 169, '_renewplus_coming_soon_yes_or_empty', ''),
(683, 174, '_renewplus_area', 'Palayamkottai'),
(684, 174, '_renewplus_full_address', '1st Floor, 20 A, Tiruchendur Main Rd, Murugankurichi, Tirunelveli-2, Palayamkottai, Tirunelveli, Tamil Nadu - 627002'),
(685, 174, '_renewplus_latitude', '8.7139'),
(686, 174, '_renewplus_longitude', '77.7567'),
(687, 174, '_renewplus_opening_hours', '9:00 AM – 8:00 PM'),
(688, 174, '_renewplus_popular_tag_yes_or_empty', ''),
(689, 174, '_renewplus_map_label_on_left_yes_or_empty', ''),
(690, 174, '_renewplus_coming_soon_yes_or_empty', ''),
(691, 172, '_renewplus_area', 'P.K. Salai'),
(692, 172, '_renewplus_full_address', '64/7 E, P.K. Salai, Karaikal, Puducherry - 609602'),
(693, 172, '_renewplus_latitude', '10.9254'),
(694, 172, '_renewplus_longitude', '79.838'),
(695, 172, '_renewplus_opening_hours', '9:00 AM – 8:00 PM'),
(696, 172, '_renewplus_popular_tag_yes_or_empty', ''),
(697, 172, '_renewplus_map_label_on_left_yes_or_empty', ''),
(698, 172, '_renewplus_coming_soon_yes_or_empty', ''),
(699, 170, '_renewplus_area', 'Medical College Rd'),
(700, 170, '_renewplus_full_address', '30, Medical College Rd, Rajjappa Nagar, Selvam Nagar, Eiswari Nagar, Thanjavur, Tamil Nadu - 613007'),
(701, 170, '_renewplus_latitude', '10.787'),
(702, 170, '_renewplus_longitude', '79.1378'),
(703, 170, '_renewplus_opening_hours', '9:00 AM – 8:00 PM'),
(704, 170, '_renewplus_popular_tag_yes_or_empty', ''),
(705, 170, '_renewplus_map_label_on_left_yes_or_empty', ''),
(706, 170, '_renewplus_coming_soon_yes_or_empty', ''),
(707, 176, '_renewplus_area', 'Thillai Nagar'),
(708, 176, '_renewplus_full_address', 'Door no -23, Second Floor, Dina Tower, 9th Cross Rd E, Thillai Nagar, Tennur, Tiruchirappalli, Tamil Nadu - 620018') ;
INSERT INTO `rp_postmeta` ( `meta_id`, `post_id`, `meta_key`, `meta_value`) VALUES
(709, 176, '_renewplus_latitude', '10.805'),
(710, 176, '_renewplus_longitude', '78.6856'),
(711, 176, '_renewplus_opening_hours', '9:00 AM – 8:00 PM'),
(712, 176, '_renewplus_popular_tag_yes_or_empty', ''),
(713, 176, '_renewplus_map_label_on_left_yes_or_empty', 'yes'),
(714, 176, '_renewplus_coming_soon_yes_or_empty', ''),
(715, 177, '_renewplus_area', 'Marudhasalapuram'),
(716, 177, '_renewplus_full_address', 'Ground Floor, 164/18, SIVAHARI VALAGAM, Marudhasalapuram Main Road, M G R Nagar, Weavers Colony, Tiruppur, Tamil Nadu - 641603'),
(717, 177, '_renewplus_latitude', '11.1085'),
(718, 177, '_renewplus_longitude', '77.3411'),
(719, 177, '_renewplus_opening_hours', '9:00 AM – 8:00 PM'),
(720, 177, '_renewplus_popular_tag_yes_or_empty', ''),
(721, 177, '_renewplus_map_label_on_left_yes_or_empty', ''),
(722, 177, '_renewplus_coming_soon_yes_or_empty', ''),
(723, 178, '_renewplus_area', ''),
(724, 178, '_renewplus_full_address', ''),
(725, 178, '_renewplus_latitude', '8.96'),
(726, 178, '_renewplus_longitude', '77.315'),
(727, 178, '_renewplus_opening_hours', '9:00 AM – 8:00 PM'),
(728, 178, '_renewplus_coming_soon_yes_or_empty', 'yes'),
(729, 179, '_edit_lock', '1791631533:1'),
(730, 183, '_edit_lock', '1791805117:1'),
(731, 172, '_renewplus_google_maps_url', 'https://www.google.com/maps/search/?api=1&query=Renew%20Plus%20Hair%20and%20Skin%20Care%2C%2064%2F7%20E%2C%20P.K.%20Salai%2C%20Karaikal%2C%20Puducherry%20-%20609602'),
(732, 173, '_renewplus_google_maps_url', 'https://www.google.com/maps/search/?api=1&query=Renew%20Plus%20Hair%20and%20Skin%20Care%2C%20No.%2036%2F21A%2C%204th%20Floor%2C%20Ashirwad%20Complex%2C%20Diwan%20Bahadur%20Rd%2C%20R.S.%20Puram%2C%20Coimbatore%2C%20Tamil%20Nadu%20-%20641002'),
(733, 174, '_renewplus_google_maps_url', 'https://www.google.com/maps/search/?api=1&query=Renew%20Plus%20Hair%20and%20Skin%20Care%2C%201st%20Floor%2C%2020%20A%2C%20Tiruchendur%20Main%20Rd%2C%20Murugankurichi%2C%20Tirunelveli-2%2C%20Palayamkottai%2C%20Tirunelveli%2C%20Tamil%20Nadu%20-%20627002'),
(734, 175, '_renewplus_google_maps_url', 'https://www.google.com/maps/search/?api=1&query=Renew%20Plus%20Hair%20and%20Skin%20Care%2C%20277%2F42%2C%201st%20Floor%2C%20BDA%2067th%20Cross%20Road%2C%205th%20Block%2C%20Rajaji%20Nagar%2C%20Bengaluru%2C%20Karnataka%20-%20560010'),
(735, 176, '_renewplus_google_maps_url', 'https://www.google.com/maps/search/?api=1&query=Renew%20Plus%20Hair%20and%20Skin%20Care%2C%20Door%20no%20-23%2C%20Second%20Floor%2C%20Dina%20Tower%2C%209th%20Cross%20Rd%20E%2C%20Thillai%20Nagar%2C%20Tennur%2C%20Tiruchirappalli%2C%20Tamil%20Nadu%20-%20620018'),
(736, 177, '_renewplus_google_maps_url', 'https://www.google.com/maps/search/?api=1&query=Renew%20Plus%20Hair%20and%20Skin%20Care%2C%20Ground%20Floor%2C%20164%2F18%2C%20SIVAHARI%20VALAGAM%2C%20Marudhasalapuram%20Main%20Road%2C%20M%20G%20R%20Nagar%2C%20Weavers%20Colony%2C%20Tiruppur%2C%20Tamil%20Nadu%20-%20641603'),
(737, 167, '_renewplus_google_maps_url', 'https://www.google.com/maps/search/?api=1&query=Renew%20Plus%20Hair%20and%20Skin%20Care%2C%20No%3A%20155%2C%20Second%20Floor%2C%2080%20Feet%20Rd%2C%20LIG%20Colony%2C%20KK%20Nagar%2C%20Madurai%2C%20Tamil%20Nadu%20-%20625020'),
(738, 168, '_renewplus_google_maps_url', 'https://www.google.com/maps/search/?api=1&query=Renew%20Plus%20Hair%20and%20Skin%20Care%2C%20Second%20Floor%2C%204%2F799%2C%20Velachery%20Main%20Rd%2C%20Near%20Jeyachandran%20Textiles%2C%20Medavakkam%2C%20Chennai%2C%20Tamil%20Nadu%20-%20600100'),
(739, 169, '_renewplus_google_maps_url', 'https://www.google.com/maps/search/?api=1&query=Renew%20Plus%20Hair%20and%20Skin%20Care%2C%20RSR%20Complex%2C%20Plot%20no%203689%2C%20Kakkalur%20Bypass%20Rd%2C%20next%20to%20ICICI%20Bank%2C%20near%20Indian%20Oil%20petrol%20pump%2C%20Ma.%20Po.%20Si.%20Nagar%2C%20Kakkalur%2C%20Tamil%20Nadu%20-%20602001'),
(740, 170, '_renewplus_google_maps_url', 'https://www.google.com/maps/search/?api=1&query=Renew%20Plus%20Hair%20and%20Skin%20Care%2C%2030%2C%20Medical%20College%20Rd%2C%20Rajjappa%20Nagar%2C%20Selvam%20Nagar%2C%20Eiswari%20Nagar%2C%20Thanjavur%2C%20Tamil%20Nadu%20-%20613007'),
(741, 171, '_renewplus_google_maps_url', 'https://www.google.com/maps/search/?api=1&query=Renew%20Plus%20Hair%20and%20Skin%20Care%2C%20270%2F1%2C%20Bharathi%20St%2C%20Swarnapuri%2C%20Salem%2C%20Tamil%20Nadu%20-%20636004'),
(742, 167, '_edit_lock', '1791632543:1'),
(743, 167, '_edit_last', '1'),
(744, 186, '_renewplus_year', '2024'),
(745, 186, '_thumbnail_id', '35'),
(746, 187, '_renewplus_year', '2024'),
(747, 187, '_thumbnail_id', '36'),
(748, 188, '_renewplus_year', '2023'),
(749, 188, '_thumbnail_id', '37'),
(750, 189, '_renewplus_year', '2023'),
(751, 189, '_thumbnail_id', '38'),
(752, 190, '_renewplus_year', '2022'),
(753, 190, '_thumbnail_id', '39'),
(754, 191, '_renewplus_year', '2022'),
(755, 191, '_thumbnail_id', '40'),
(756, 192, '_renewplus_year', '2021'),
(757, 192, '_thumbnail_id', '41'),
(758, 193, '_renewplus_year', '2021'),
(759, 193, '_thumbnail_id', '42'),
(760, 194, '_wp_page_template', 'page-awards.php'),
(761, 194, '_renewplus_listing_eyebrow', 'ABOUT · AWARDS'),
(762, 186, '_edit_lock', '1791632710:1'),
(763, 194, '_edit_lock', '1791801024:1'),
(764, 153, '_renewplus_icon_class', 'cell'),
(765, 154, '_renewplus_icon_class', 'drop'),
(766, 155, '_renewplus_icon_class', 'hair'),
(767, 156, '_renewplus_icon_class', 'person'),
(768, 157, '_renewplus_icon_class', 'scalp'),
(769, 158, '_renewplus_icon_class', 'hair'),
(770, 159, '_renewplus_icon_class', 'face'),
(771, 160, '_renewplus_icon_class', 'sparkle'),
(772, 161, '_renewplus_icon_class', 'spot'),
(773, 162, '_renewplus_icon_class', 'laser'),
(774, 163, '_renewplus_icon_class', 'drop'),
(775, 140, '_edit_lock', '1791635637:1'),
(776, 140, '_edit_last', '1'),
(777, 140, '_renewplus_service_hero_eyebrow', 'NON-SURGICAL · GROWTH FACTOR CONCENTRATE'),
(778, 140, '_renewplus_service_hero_title', 'GFC Treatment'),
(779, 140, '_renewplus_service_hero_description', 'A refined, concentrated growth-factor serum that reduces hair fall and builds density.'),
(780, 140, '_renewplus_service_hero_image', 'https://renewgroups.com/renewplus/wp-content/uploads/2026/10/treatments-gfc-treatment.jpg'),
(781, 140, '_renewplus_service_facts', 'Type | Non-surgical\r\nSessions | Personalised plan\r\nDowntime | Minimal\r\nSuitable for | Men & women'),
(782, 140, '_renewplus_service_overview', 'A refined, concentrated growth-factor serum that reduces hair fall and builds density.'),
(783, 140, '_renewplus_service_procedure', 'Your specialist assesses your concerns, explains the plan and performs the procedure with comfort and safety in mind.\r\nThis refined preparation is then delivered into the areas of thinning to support follicle activity and promote regrowth.\r\nA topical numbing cream keeps the session comfortable.'),
(784, 140, '_renewplus_service_candidates', 'Best for people with weakened or miniaturized follicles that are still active. Suitability depends on the cause and stage of hair loss and is confirmed at your consultation.'),
(785, 140, '_renewplus_service_benefits', 'Faster regrowth – highly concentrated growth factors stimulate follicles quickly\r\nReduces ongoing hair fall from the early sessions\r\nImproves hair thickness and density\r\nUses only naturally derived components – no chemicals\r\nMinimal recovery – return to normal activities immediately\r\nMore refined than traditional PRP, with a reduced inflammatory response'),
(786, 140, '_renewplus_service_faqs', 'Is this treatment right for me? | Your specialist will recommend a treatment plan after your consultation.\r\nHow is GFC different from PRP? | Both use your own blood. GFC is a more refined, concentrated preparation of growth factors, with a reduced inflammatory response.\r\nHow many sessions will I need? | Both use your own blood. GFC is a more refined, concentrated preparation of growth factors, with a reduced inflammatory response.\r\nAre there side effects? | GFC is generally well tolerated. Temporary redness, mild swelling or tenderness can occur and usually settles quickly.'),
(787, 140, '_renewplus_service_overview_heading', ''),
(788, 140, '_renewplus_service_procedure_heading', ''),
(789, 140, '_renewplus_service_compare_title', ''),
(790, 140, '_renewplus_service_related_title', ''),
(791, 140, '_renewplus_service_show_hero', '1'),
(792, 140, '_renewplus_service_show_facts', '1'),
(793, 140, '_renewplus_service_show_overview', '1'),
(794, 140, '_renewplus_service_show_procedure', '1'),
(795, 140, '_renewplus_service_show_benefits', '1'),
(796, 140, '_renewplus_service_show_faqs', '1'),
(797, 140, '_renewplus_service_show_compare', '1'),
(798, 140, '_renewplus_service_show_related', '1'),
(799, 196, '_renewplus_caption_detail', 'Before & after'),
(800, 196, '_thumbnail_id', '114'),
(801, 197, '_renewplus_caption_detail', 'Hairline restoration'),
(802, 197, '_thumbnail_id', '128'),
(803, 198, '_renewplus_caption_detail', 'Before & after'),
(804, 198, '_thumbnail_id', '115'),
(805, 199, '_renewplus_caption_detail', 'Platelet-rich plasma'),
(806, 199, '_thumbnail_id', '134'),
(807, 200, '_renewplus_caption_detail', 'Growth factor concentrate'),
(808, 200, '_thumbnail_id', '127') ;
INSERT INTO `rp_postmeta` ( `meta_id`, `post_id`, `meta_key`, `meta_value`) VALUES
(809, 201, '_renewplus_caption_detail', 'Scalp therapy'),
(810, 201, '_thumbnail_id', '136'),
(811, 202, '_renewplus_caption_detail', 'Before & after'),
(812, 202, '_thumbnail_id', '113'),
(813, 203, '_renewplus_caption_detail', 'Clearer, smoother skin'),
(814, 203, '_thumbnail_id', '119'),
(815, 204, '_renewplus_caption_detail', 'Before & after'),
(816, 204, '_thumbnail_id', '116'),
(817, 205, '_renewplus_caption_detail', 'Brighter, youthful skin'),
(818, 205, '_thumbnail_id', '137'),
(819, 206, '_renewplus_caption_detail', 'Skin renewal'),
(820, 206, '_thumbnail_id', '120'),
(821, 207, '_renewplus_caption_detail', 'Pigmentation care'),
(822, 207, '_thumbnail_id', '131'),
(823, 208, '_wp_page_template', 'page-gallery.php'),
(824, 208, '_renewplus_listing_eyebrow', 'RESULTS & CLINICAL EXAMPLES'),
(825, 207, '_edit_lock', '1791633557:1'),
(826, 140, '_renewplus_service_candidates_note', 'Results vary from person to person. Your specialist will confirm the right plan after examining you'),
(827, 209, '_menu_item_type', 'custom'),
(828, 209, '_menu_item_menu_item_parent', '0'),
(829, 209, '_menu_item_object_id', '209'),
(830, 209, '_menu_item_object', 'custom'),
(831, 209, '_menu_item_target', ''),
(832, 209, '_menu_item_classes', 'a:1:{i:0;s:0:"";}'),
(833, 209, '_menu_item_xfn', ''),
(834, 209, '_menu_item_url', 'https://renewgroups.com/renewplus/'),
(835, 210, '_menu_item_type', 'post_type'),
(836, 210, '_menu_item_menu_item_parent', '0'),
(837, 210, '_menu_item_object_id', '20'),
(838, 210, '_menu_item_object', 'page'),
(839, 210, '_menu_item_target', ''),
(840, 210, '_menu_item_classes', 'a:1:{i:0;s:0:"";}'),
(841, 210, '_menu_item_xfn', ''),
(842, 210, '_menu_item_url', ''),
(843, 211, '_menu_item_type', 'post_type'),
(844, 211, '_menu_item_menu_item_parent', '0'),
(845, 211, '_menu_item_object_id', '151'),
(846, 211, '_menu_item_object', 'page'),
(847, 211, '_menu_item_target', ''),
(848, 211, '_menu_item_classes', 'a:1:{i:0;s:0:"";}'),
(849, 211, '_menu_item_xfn', ''),
(850, 211, '_menu_item_url', ''),
(851, 212, '_menu_item_type', 'post_type'),
(852, 212, '_menu_item_menu_item_parent', '211'),
(853, 212, '_menu_item_object_id', '151'),
(854, 212, '_menu_item_object', 'page'),
(855, 212, '_menu_item_target', ''),
(856, 212, '_menu_item_classes', 'a:1:{i:0;s:0:"";}'),
(857, 212, '_menu_item_xfn', ''),
(858, 212, '_menu_item_url', ''),
(859, 213, '_menu_item_type', 'post_type'),
(860, 213, '_menu_item_menu_item_parent', '211'),
(861, 213, '_menu_item_object_id', '140'),
(862, 213, '_menu_item_object', 'page'),
(863, 213, '_menu_item_target', ''),
(864, 213, '_menu_item_classes', 'a:1:{i:0;s:0:"";}'),
(865, 213, '_menu_item_xfn', ''),
(866, 213, '_menu_item_url', ''),
(867, 214, '_menu_item_type', 'post_type'),
(868, 214, '_menu_item_menu_item_parent', '211'),
(869, 214, '_menu_item_object_id', '138'),
(870, 214, '_menu_item_object', 'page'),
(871, 214, '_menu_item_target', ''),
(872, 214, '_menu_item_classes', 'a:1:{i:0;s:0:"";}'),
(873, 214, '_menu_item_xfn', ''),
(874, 214, '_menu_item_url', ''),
(875, 215, '_menu_item_type', 'post_type'),
(876, 215, '_menu_item_menu_item_parent', '211'),
(877, 215, '_menu_item_object_id', '142'),
(878, 215, '_menu_item_object', 'page'),
(879, 215, '_menu_item_target', ''),
(880, 215, '_menu_item_classes', 'a:1:{i:0;s:0:"";}'),
(881, 215, '_menu_item_xfn', ''),
(882, 215, '_menu_item_url', ''),
(883, 216, '_menu_item_type', 'post_type'),
(884, 216, '_menu_item_menu_item_parent', '211'),
(885, 216, '_menu_item_object_id', '143'),
(886, 216, '_menu_item_object', 'page'),
(887, 216, '_menu_item_target', ''),
(888, 216, '_menu_item_classes', 'a:1:{i:0;s:0:"";}'),
(889, 216, '_menu_item_xfn', ''),
(890, 216, '_menu_item_url', ''),
(891, 217, '_menu_item_type', 'post_type'),
(892, 217, '_menu_item_menu_item_parent', '211'),
(893, 217, '_menu_item_object_id', '144'),
(894, 217, '_menu_item_object', 'page'),
(895, 217, '_menu_item_target', ''),
(896, 217, '_menu_item_classes', 'a:1:{i:0;s:0:"";}'),
(897, 217, '_menu_item_xfn', ''),
(898, 217, '_menu_item_url', ''),
(899, 218, '_menu_item_type', 'post_type'),
(900, 218, '_menu_item_menu_item_parent', '211'),
(901, 218, '_menu_item_object_id', '145'),
(902, 218, '_menu_item_object', 'page'),
(903, 218, '_menu_item_target', ''),
(904, 218, '_menu_item_classes', 'a:1:{i:0;s:0:"";}'),
(905, 218, '_menu_item_xfn', ''),
(906, 218, '_menu_item_url', ''),
(907, 219, '_menu_item_type', 'post_type'),
(908, 219, '_menu_item_menu_item_parent', '0') ;
INSERT INTO `rp_postmeta` ( `meta_id`, `post_id`, `meta_key`, `meta_value`) VALUES
(909, 219, '_menu_item_object_id', '152'),
(910, 219, '_menu_item_object', 'page'),
(911, 219, '_menu_item_target', ''),
(912, 219, '_menu_item_classes', 'a:1:{i:0;s:0:"";}'),
(913, 219, '_menu_item_xfn', ''),
(914, 219, '_menu_item_url', ''),
(915, 220, '_menu_item_type', 'post_type'),
(916, 220, '_menu_item_menu_item_parent', '219'),
(917, 220, '_menu_item_object_id', '152'),
(918, 220, '_menu_item_object', 'page'),
(919, 220, '_menu_item_target', ''),
(920, 220, '_menu_item_classes', 'a:1:{i:0;s:0:"";}'),
(921, 220, '_menu_item_xfn', ''),
(922, 220, '_menu_item_url', ''),
(923, 221, '_menu_item_type', 'post_type'),
(924, 221, '_menu_item_menu_item_parent', '219'),
(925, 221, '_menu_item_object_id', '146'),
(926, 221, '_menu_item_object', 'page'),
(927, 221, '_menu_item_target', ''),
(928, 221, '_menu_item_classes', 'a:1:{i:0;s:0:"";}'),
(929, 221, '_menu_item_xfn', ''),
(930, 221, '_menu_item_url', ''),
(931, 222, '_menu_item_type', 'post_type'),
(932, 222, '_menu_item_menu_item_parent', '219'),
(933, 222, '_menu_item_object_id', '147'),
(934, 222, '_menu_item_object', 'page'),
(935, 222, '_menu_item_target', ''),
(936, 222, '_menu_item_classes', 'a:1:{i:0;s:0:"";}'),
(937, 222, '_menu_item_xfn', ''),
(938, 222, '_menu_item_url', ''),
(939, 223, '_menu_item_type', 'post_type'),
(940, 223, '_menu_item_menu_item_parent', '219'),
(941, 223, '_menu_item_object_id', '148'),
(942, 223, '_menu_item_object', 'page'),
(943, 223, '_menu_item_target', ''),
(944, 223, '_menu_item_classes', 'a:1:{i:0;s:0:"";}'),
(945, 223, '_menu_item_xfn', ''),
(946, 223, '_menu_item_url', ''),
(947, 224, '_menu_item_type', 'post_type'),
(948, 224, '_menu_item_menu_item_parent', '219'),
(949, 224, '_menu_item_object_id', '149'),
(950, 224, '_menu_item_object', 'page'),
(951, 224, '_menu_item_target', ''),
(952, 224, '_menu_item_classes', 'a:1:{i:0;s:0:"";}'),
(953, 224, '_menu_item_xfn', ''),
(954, 224, '_menu_item_url', ''),
(955, 225, '_menu_item_type', 'post_type'),
(956, 225, '_menu_item_menu_item_parent', '219'),
(957, 225, '_menu_item_object_id', '150'),
(958, 225, '_menu_item_object', 'page'),
(959, 225, '_menu_item_target', ''),
(960, 225, '_menu_item_classes', 'a:1:{i:0;s:0:"";}'),
(961, 225, '_menu_item_xfn', ''),
(962, 225, '_menu_item_url', ''),
(963, 226, '_menu_item_type', 'post_type'),
(964, 226, '_menu_item_menu_item_parent', '0'),
(965, 226, '_menu_item_object_id', '208'),
(966, 226, '_menu_item_object', 'page'),
(967, 226, '_menu_item_target', ''),
(968, 226, '_menu_item_classes', 'a:1:{i:0;s:0:"";}'),
(969, 226, '_menu_item_xfn', ''),
(970, 226, '_menu_item_url', ''),
(971, 227, '_menu_item_type', 'post_type'),
(972, 227, '_menu_item_menu_item_parent', '0'),
(973, 227, '_menu_item_object_id', '183'),
(974, 227, '_menu_item_object', 'page'),
(975, 227, '_menu_item_target', ''),
(976, 227, '_menu_item_classes', 'a:1:{i:0;s:0:"";}'),
(977, 227, '_menu_item_xfn', ''),
(978, 227, '_menu_item_url', ''),
(979, 228, '_menu_item_type', 'post_type'),
(980, 228, '_menu_item_menu_item_parent', '0'),
(981, 228, '_menu_item_object_id', '140'),
(982, 228, '_menu_item_object', 'page'),
(983, 228, '_menu_item_target', ''),
(984, 228, '_menu_item_classes', 'a:1:{i:0;s:0:"";}'),
(985, 228, '_menu_item_xfn', ''),
(986, 228, '_menu_item_url', ''),
(987, 229, '_menu_item_type', 'post_type'),
(988, 229, '_menu_item_menu_item_parent', '0'),
(989, 229, '_menu_item_object_id', '138'),
(990, 229, '_menu_item_object', 'page'),
(991, 229, '_menu_item_target', ''),
(992, 229, '_menu_item_classes', 'a:1:{i:0;s:0:"";}'),
(993, 229, '_menu_item_xfn', ''),
(994, 229, '_menu_item_url', ''),
(995, 230, '_menu_item_type', 'post_type'),
(996, 230, '_menu_item_menu_item_parent', '0'),
(997, 230, '_menu_item_object_id', '142'),
(998, 230, '_menu_item_object', 'page'),
(999, 230, '_menu_item_target', ''),
(1000, 230, '_menu_item_classes', 'a:1:{i:0;s:0:"";}'),
(1001, 230, '_menu_item_xfn', ''),
(1002, 230, '_menu_item_url', ''),
(1003, 231, '_menu_item_type', 'post_type'),
(1004, 231, '_menu_item_menu_item_parent', '0'),
(1005, 231, '_menu_item_object_id', '143'),
(1006, 231, '_menu_item_object', 'page'),
(1007, 231, '_menu_item_target', ''),
(1008, 231, '_menu_item_classes', 'a:1:{i:0;s:0:"";}') ;
INSERT INTO `rp_postmeta` ( `meta_id`, `post_id`, `meta_key`, `meta_value`) VALUES
(1009, 231, '_menu_item_xfn', ''),
(1010, 231, '_menu_item_url', ''),
(1011, 232, '_menu_item_type', 'post_type'),
(1012, 232, '_menu_item_menu_item_parent', '0'),
(1013, 232, '_menu_item_object_id', '144'),
(1014, 232, '_menu_item_object', 'page'),
(1015, 232, '_menu_item_target', ''),
(1016, 232, '_menu_item_classes', 'a:1:{i:0;s:0:"";}'),
(1017, 232, '_menu_item_xfn', ''),
(1018, 232, '_menu_item_url', ''),
(1019, 233, '_menu_item_type', 'post_type'),
(1020, 233, '_menu_item_menu_item_parent', '0'),
(1021, 233, '_menu_item_object_id', '145'),
(1022, 233, '_menu_item_object', 'page'),
(1023, 233, '_menu_item_target', ''),
(1024, 233, '_menu_item_classes', 'a:1:{i:0;s:0:"";}'),
(1025, 233, '_menu_item_xfn', ''),
(1026, 233, '_menu_item_url', ''),
(1027, 234, '_menu_item_type', 'post_type'),
(1028, 234, '_menu_item_menu_item_parent', '0'),
(1029, 234, '_menu_item_object_id', '146'),
(1030, 234, '_menu_item_object', 'page'),
(1031, 234, '_menu_item_target', ''),
(1032, 234, '_menu_item_classes', 'a:1:{i:0;s:0:"";}'),
(1033, 234, '_menu_item_xfn', ''),
(1034, 234, '_menu_item_url', ''),
(1035, 235, '_menu_item_type', 'post_type'),
(1036, 235, '_menu_item_menu_item_parent', '0'),
(1037, 235, '_menu_item_object_id', '147'),
(1038, 235, '_menu_item_object', 'page'),
(1039, 235, '_menu_item_target', ''),
(1040, 235, '_menu_item_classes', 'a:1:{i:0;s:0:"";}'),
(1041, 235, '_menu_item_xfn', ''),
(1042, 235, '_menu_item_url', ''),
(1043, 236, '_menu_item_type', 'post_type'),
(1044, 236, '_menu_item_menu_item_parent', '0'),
(1045, 236, '_menu_item_object_id', '148'),
(1046, 236, '_menu_item_object', 'page'),
(1047, 236, '_menu_item_target', ''),
(1048, 236, '_menu_item_classes', 'a:1:{i:0;s:0:"";}'),
(1049, 236, '_menu_item_xfn', ''),
(1050, 236, '_menu_item_url', ''),
(1051, 237, '_menu_item_type', 'post_type'),
(1052, 237, '_menu_item_menu_item_parent', '0'),
(1053, 237, '_menu_item_object_id', '149'),
(1054, 237, '_menu_item_object', 'page'),
(1055, 237, '_menu_item_target', ''),
(1056, 237, '_menu_item_classes', 'a:1:{i:0;s:0:"";}'),
(1057, 237, '_menu_item_xfn', ''),
(1058, 237, '_menu_item_url', ''),
(1059, 238, '_menu_item_type', 'post_type'),
(1060, 238, '_menu_item_menu_item_parent', '0'),
(1061, 238, '_menu_item_object_id', '150'),
(1062, 238, '_menu_item_object', 'page'),
(1063, 238, '_menu_item_target', ''),
(1064, 238, '_menu_item_classes', 'a:1:{i:0;s:0:"";}'),
(1065, 238, '_menu_item_xfn', ''),
(1066, 238, '_menu_item_url', ''),
(1067, 239, '_menu_item_type', 'post_type'),
(1068, 239, '_menu_item_menu_item_parent', '0'),
(1069, 239, '_menu_item_object_id', '20'),
(1070, 239, '_menu_item_object', 'page'),
(1071, 239, '_menu_item_target', ''),
(1072, 239, '_menu_item_classes', 'a:1:{i:0;s:0:"";}'),
(1073, 239, '_menu_item_xfn', ''),
(1074, 239, '_menu_item_url', ''),
(1075, 240, '_menu_item_type', 'post_type'),
(1076, 240, '_menu_item_menu_item_parent', '0'),
(1077, 240, '_menu_item_object_id', '183'),
(1078, 240, '_menu_item_object', 'page'),
(1079, 240, '_menu_item_target', ''),
(1080, 240, '_menu_item_classes', 'a:1:{i:0;s:0:"";}'),
(1081, 240, '_menu_item_xfn', ''),
(1082, 240, '_menu_item_url', ''),
(1083, 241, '_menu_item_type', 'post_type'),
(1084, 241, '_menu_item_menu_item_parent', '0'),
(1085, 241, '_menu_item_object_id', '208'),
(1086, 241, '_menu_item_object', 'page'),
(1087, 241, '_menu_item_target', ''),
(1088, 241, '_menu_item_classes', 'a:1:{i:0;s:0:"";}'),
(1089, 241, '_menu_item_xfn', ''),
(1090, 241, '_menu_item_url', ''),
(1091, 242, '_menu_item_type', 'post_type'),
(1092, 242, '_menu_item_menu_item_parent', '0'),
(1093, 242, '_menu_item_object_id', '194'),
(1094, 242, '_menu_item_object', 'page'),
(1095, 242, '_menu_item_target', ''),
(1096, 242, '_menu_item_classes', 'a:1:{i:0;s:0:"";}'),
(1097, 242, '_menu_item_xfn', ''),
(1098, 242, '_menu_item_url', ''),
(1099, 243, '_menu_item_type', 'post_type'),
(1100, 243, '_menu_item_menu_item_parent', '0'),
(1101, 243, '_menu_item_object_id', '184'),
(1102, 243, '_menu_item_object', 'page'),
(1103, 243, '_menu_item_target', ''),
(1104, 243, '_menu_item_classes', 'a:1:{i:0;s:0:"";}'),
(1105, 243, '_menu_item_xfn', ''),
(1106, 243, '_menu_item_url', ''),
(1107, 245, '_wp_page_template', 'page-login.php'),
(1110, 246, '_renewplus_blog_url', 'https://renewhairandskincare.com/blog/acne-and-scar-treatment-in-bengaluru/') ;
INSERT INTO `rp_postmeta` ( `meta_id`, `post_id`, `meta_key`, `meta_value`) VALUES
(1111, 246, '_thumbnail_id', '113'),
(1114, 247, '_renewplus_blog_url', 'https://renewhairandskincare.com/blog/wart-removal-in-bengaluru/'),
(1115, 247, '_thumbnail_id', '131'),
(1118, 248, '_renewplus_blog_url', 'https://renewhairandskincare.com/blog/chemical-peel-treatment-in-bengaluru/'),
(1119, 248, '_thumbnail_id', '119'),
(1122, 249, '_renewplus_blog_url', 'https://renewhairandskincare.com/blog/skin-doctor-in-tiruvallur/'),
(1123, 249, '_thumbnail_id', '137'),
(1126, 250, '_renewplus_blog_url', 'https://renewhairandskincare.com/blog/qr-678-treatment-in-bengaluru/'),
(1127, 250, '_thumbnail_id', '128'),
(1130, 251, '_renewplus_blog_url', 'https://renewhairandskincare.com/blog/alopecia-treatment-in-bengaluru/'),
(1131, 251, '_thumbnail_id', '114'),
(1134, 252, '_renewplus_blog_url', 'https://renewhairandskincare.com/blog/exosome-hair-treatment-in-bengaluru/'),
(1135, 252, '_thumbnail_id', '136'),
(1138, 253, '_renewplus_blog_url', 'https://renewhairandskincare.com/blog/prp-vs-gfc-for-hair-fall/'),
(1139, 253, '_thumbnail_id', '134'),
(1142, 254, '_renewplus_blog_url', 'https://renewhairandskincare.com/blog/exosome-gfc-hair-regrowth-in-madurai-what-you-should-know-before-treatment/'),
(1143, 254, '_thumbnail_id', '127'),
(1144, 255, '_wp_page_template', 'page-blogs.php'),
(1163, 246, '_edit_lock', '1791779354:1'),
(1164, 265, '_menu_item_type', 'post_type'),
(1165, 265, '_menu_item_menu_item_parent', '0'),
(1166, 265, '_menu_item_object_id', '255'),
(1167, 265, '_menu_item_object', 'page'),
(1168, 265, '_menu_item_target', ''),
(1169, 265, '_menu_item_classes', 'a:1:{i:0;s:0:"";}'),
(1170, 265, '_menu_item_xfn', ''),
(1171, 265, '_menu_item_url', ''),
(1172, 266, '_renewplus_enquiry-type', 'treatment-enquiry'),
(1173, 266, '_renewplus_email', 'saranya@mailinator.com'),
(1174, 266, '_renewplus_phone', '8456984445'),
(1175, 266, '_renewplus_status', 'new'),
(1176, 266, '_renewplus_consent', 'yes'),
(1177, 266, '_renewplus_name', 'saranya'),
(1178, 266, '_renewplus_enquiry_for', 'Hair Treatment'),
(1179, 266, '_renewplus_clinic', 'Thanjavur'),
(1180, 266, '_renewplus_treatment', 'IV Glutathione Treatment'),
(1181, 266, '_renewplus_date', '2026-10-28'),
(1182, 266, '_renewplus_recipient', 'dev@renewgroups.com'),
(1183, 266, '_renewplus_email_status', 'sent'),
(1184, 267, '_renewplus_enquiry-type', 'treatment-enquiry'),
(1185, 267, '_renewplus_email', 'saranya@mailinator.com'),
(1186, 267, '_renewplus_phone', '9876543210'),
(1187, 267, '_renewplus_status', 'new'),
(1188, 267, '_renewplus_consent', 'yes'),
(1189, 267, '_renewplus_name', 'saranya'),
(1190, 267, '_renewplus_enquiry_for', 'Skin Treatment'),
(1191, 267, '_renewplus_clinic', 'Tiruppur'),
(1192, 267, '_renewplus_treatment', 'IV Glutathione Treatment'),
(1193, 267, '_renewplus_date', ''),
(1194, 267, '_renewplus_recipient', 'support@renewhairandskincare.com'),
(1195, 267, '_renewplus_email_status', 'sent'),
(1196, 268, '_renewplus_enquiry-type', 'partner-enquiry'),
(1197, 268, '_renewplus_email', 'saranya@mailinator.com'),
(1198, 268, '_renewplus_phone', '8456984445'),
(1199, 268, '_renewplus_status', 'new'),
(1200, 268, '_renewplus_consent', 'yes'),
(1201, 268, '_renewplus_name', 'saranya'),
(1202, 268, '_renewplus_enquiry_for', 'Partner'),
(1203, 268, '_renewplus_clinic', ''),
(1204, 268, '_renewplus_treatment', ''),
(1205, 268, '_renewplus_date', ''),
(1206, 268, '_renewplus_proposed_city', 'Athikulam'),
(1207, 268, '_renewplus_investment_capacity', 'Below ₹25 lakh'),
(1208, 268, '_renewplus_background', 'Existing clinic / salon owner'),
(1209, 268, '_renewplus_recipient', 'support@renewhairandskincare.com'),
(1210, 268, '_renewplus_email_subject', 'New Partner enquiry from saranya'),
(1211, 268, '_renewplus_email_body', '<!doctype html><table role="presentation" width="100%" cellspacing="0" cellpadding="0" style="padding:28px 12px"><tr><td align="center"><table role="presentation" width="640" cellspacing="0" cellpadding="0" style="max-width:640px;background:#ffffff;border-radius:14px;overflow:hidden"><tr><td style="background:#0a4a88;padding:28px 32px;color:#ffffff"><div style="font-size:24px;font-weight:bold">Renew Plus</div><div style="margin-top:5px;color:#b8d8f0">New enquiry received</div></td></tr><tr><td style="padding:30px 32px"><h1 style="margin:0 0 18px;color:#0a4a88;font-size:22px">Partner</h1><table role="presentation" width="100%" cellspacing="0" cellpadding="7" style="border-collapse:collapse"><tr><td style="font-weight:bold;width:38%">Name</td><td>saranya</td></tr><tr><td style="font-weight:bold">Email</td><td><a href="mailto:saranya@mailinator.com" style="color:#0a4a88">saranya@mailinator.com</a></td></tr><tr><td style="font-weight:bold">Phone</td><td>8456984445</td></tr><tr><td style="font-weight:bold">Clinic</td><td>—</td></tr><tr><td style="font-weight:bold">Treatment</td><td>—</td></tr><tr><td style="font-weight:bold">Preferred date</td><td>—</td></tr><tr><td style="font-weight:bold;vertical-align:top">Message</td><td>tets<br />\n<br />\nProposed city: Athikulam<br />\nInvestment capacity: Below ₹25 lakh<br />\nBackground: Existing clinic / salon owner</td></tr></table></td></tr><tr><td style="padding:18px 32px;background:#e8f5ee;color:#24543a;font-size:13px">This notification was sent from the Renew Plus website.</td></tr></table></td></tr></table>'),
(1212, 268, '_renewplus_email_status', 'sent'),
(1213, 269, '_renewplus_enquiry-type', 'partner-enquiry'),
(1214, 269, '_renewplus_name', 'saranya'),
(1215, 269, '_renewplus_email', 'saranya@mailinator.com'),
(1216, 269, '_renewplus_phone', '8456984445'),
(1217, 269, '_renewplus_enquiry_for', 'Partner'),
(1218, 269, '_renewplus_clinic', ''),
(1219, 269, '_renewplus_treatment', ''),
(1220, 269, '_renewplus_date', ''),
(1221, 269, '_renewplus_proposed_city', 'Athikulam'),
(1222, 269, '_renewplus_investment_capacity', 'Below ₹25 lakh'),
(1223, 269, '_renewplus_background', 'Existing clinic / salon owner'),
(1224, 269, '_renewplus_recipient', 'support@renewhairandskincare.com'),
(1225, 269, '_renewplus_status', 'new'),
(1226, 269, '_renewplus_consent', 'yes'),
(1227, 269, '_renewplus_email_subject', 'New Partner enquiry from saranya'),
(1228, 269, '_renewplus_email_body', '<!doctype html><table role="presentation" width="100%" cellspacing="0" cellpadding="0" style="padding:28px 12px"><tr><td align="center"><table role="presentation" width="640" cellspacing="0" cellpadding="0" style="max-width:640px;background:#ffffff;border-radius:14px;overflow:hidden"><tr><td style="background:#0a4a88;padding:28px 32px;color:#ffffff"><div style="font-size:24px;font-weight:bold">Renew Plus</div><div style="margin-top:5px;color:#b8d8f0">New enquiry received</div></td></tr><tr><td style="padding:30px 32px"><h1 style="margin:0 0 18px;color:#0a4a88;font-size:22px">Partner</h1><table role="presentation" width="100%" cellspacing="0" cellpadding="7" style="border-collapse:collapse"><tr><td style="font-weight:bold;width:38%">Name</td><td>saranya</td></tr><tr><td style="font-weight:bold">Email</td><td><a href="mailto:saranya@mailinator.com" style="color:#0a4a88">saranya@mailinator.com</a></td></tr><tr><td style="font-weight:bold">Phone</td><td>8456984445</td></tr><tr><td style="font-weight:bold">Clinic</td><td>—</td></tr><tr><td style="font-weight:bold">Treatment</td><td>—</td></tr><tr><td style="font-weight:bold">Preferred date</td><td>—</td></tr><tr><td style="font-weight:bold;vertical-align:top">Message</td><td>test<br />\n<br />\nProposed city: Athikulam<br />\nInvestment capacity: Below ₹25 lakh<br />\nBackground: Existing clinic / salon owner</td></tr></table></td></tr><tr><td style="padding:18px 32px;background:#e8f5ee;color:#24543a;font-size:13px">This notification was sent from the Renew Plus website.</td></tr></table></td></tr></table>'),
(1229, 269, '_renewplus_email_status', 'sent'),
(1230, 270, '_renewplus_enquiry-type', 'partner-enquiry'),
(1231, 270, '_renewplus_name', 'saranya'),
(1232, 270, '_renewplus_email', 'saranya@mailinator.com'),
(1233, 270, '_renewplus_phone', '8456984445'),
(1234, 270, '_renewplus_enquiry_for', 'Partner'),
(1235, 270, '_renewplus_clinic', ''),
(1236, 270, '_renewplus_treatment', ''),
(1237, 270, '_renewplus_date', ''),
(1238, 270, '_renewplus_proposed_city', 'Athikulam'),
(1239, 270, '_renewplus_investment_capacity', 'Below ₹25 lakh'),
(1240, 270, '_renewplus_background', 'Doctor / medical professional'),
(1241, 270, '_renewplus_recipient', 'support@renewhairandskincare.com'),
(1242, 270, '_renewplus_status', 'new'),
(1243, 270, '_renewplus_consent', 'yes'),
(1244, 270, '_renewplus_email_subject', 'New Partner enquiry from saranya') ;
INSERT INTO `rp_postmeta` ( `meta_id`, `post_id`, `meta_key`, `meta_value`) VALUES
(1245, 270, '_renewplus_email_body', '&lt;!doctype html&gt;\r\n<table style="padding: 28px 12px" role="presentation" width="100%" cellspacing="0" cellpadding="0">\r\n<tbody>\r\n<tr>\r\n<td align="center">\r\n<table style="max-width: 640px;background: #ffffff;border-radius: 14px;overflow: hidden" role="presentation" width="640" cellspacing="0" cellpadding="0">\r\n<tbody>\r\n<tr>\r\n<td style="background: #0a4a88;padding: 28px 32px;color: #ffffff">\r\n<div style="font-size: 24px;font-weight: bold">Renew Plus</div>\r\n<div style="margin-top: 5px;color: #b8d8f0">New enquiry received</div></td>\r\n</tr>\r\n<tr>\r\n<td style="padding: 30px 32px">\r\n<h1 style="margin: 0 0 18px;color: #0a4a88;font-size: 22px">Partner</h1>\r\n<table style="border-collapse: collapse" role="presentation" width="100%" cellspacing="0" cellpadding="7">\r\n<tbody>\r\n<tr>\r\n<td style="font-weight: bold;width: 38%">Name</td>\r\n<td>saranya</td>\r\n</tr>\r\n<tr>\r\n<td style="font-weight: bold">Email</td>\r\n<td><a style="color: #0a4a88" href="mailto:saranya@mailinator.com">saranya@mailinator.com</a></td>\r\n</tr>\r\n<tr>\r\n<td style="font-weight: bold">Phone</td>\r\n<td>8456984445</td>\r\n</tr>\r\n<tr>\r\n<td style="font-weight: bold">Proposed city</td>\r\n<td>{city}</td>\r\n</tr>\r\n<tr>\r\n<td style="font-weight: bold">Investment capacity</td>\r\n<td>{investment}</td>\r\n</tr>\r\n<tr>\r\n<td style="font-weight: bold">Background</td>\r\n<td>{background}</td>\r\n</tr>\r\n<tr>\r\n<td style="font-weight: bold;vertical-align: top">Message</td>\r\n<td>tests<br />\n<br />\nProposed city: Athikulam<br />\nInvestment capacity: Below ₹25 lakh<br />\nBackground: Doctor / medical professional</td>\r\n</tr>\r\n</tbody>\r\n</table>\r\n</td>\r\n</tr>\r\n<tr>\r\n<td style="padding: 18px 32px;background: #e8f5ee;color: #24543a;font-size: 13px">This notification was sent from the Renew Plus website.</td>\r\n</tr>\r\n</tbody>\r\n</table>\r\n</td>\r\n</tr>\r\n</tbody>\r\n</table>'),
(1246, 270, '_renewplus_email_status', 'sent'),
(1247, 271, '_renewplus_enquiry-type', 'partner-enquiry'),
(1248, 271, '_renewplus_name', 'saranya'),
(1249, 271, '_renewplus_email', 'user@user.com'),
(1250, 271, '_renewplus_phone', '8456984445'),
(1251, 271, '_renewplus_enquiry_for', 'Partner'),
(1252, 271, '_renewplus_clinic', ''),
(1253, 271, '_renewplus_treatment', ''),
(1254, 271, '_renewplus_date', ''),
(1255, 271, '_renewplus_proposed_city', 'Athikulam'),
(1256, 271, '_renewplus_investment_capacity', 'Below ₹25 lakh'),
(1257, 271, '_renewplus_background', 'Doctor / medical professional'),
(1258, 271, '_renewplus_recipient', 'support@renewhairandskincare.com'),
(1259, 271, '_renewplus_status', 'new'),
(1260, 271, '_renewplus_consent', 'yes'),
(1261, 271, '_renewplus_email_subject', 'New Partner enquiry from saranya'),
(1262, 271, '_renewplus_email_body', '&lt;!doctype html&gt;\r\n<table style="padding: 28px 12px" role="presentation" width="100%" cellspacing="0" cellpadding="0">\r\n<tbody>\r\n<tr>\r\n<td align="center">\r\n<table style="max-width: 640px;background: #ffffff;border-radius: 14px;overflow: hidden" role="presentation" width="640" cellspacing="0" cellpadding="0">\r\n<tbody>\r\n<tr>\r\n<td style="background: #0a4a88;padding: 28px 32px;color: #ffffff">\r\n<div style="font-size: 24px;font-weight: bold">Renew Plus</div>\r\n<div style="margin-top: 5px;color: #b8d8f0">New enquiry received</div></td>\r\n</tr>\r\n<tr>\r\n<td style="padding: 30px 32px">\r\n<h1 style="margin: 0 0 18px;color: #0a4a88;font-size: 22px">Partner</h1>\r\n<table style="border-collapse: collapse" role="presentation" width="100%" cellspacing="0" cellpadding="7">\r\n<tbody>\r\n<tr>\r\n<td style="font-weight: bold;width: 38%">Name</td>\r\n<td>saranya</td>\r\n</tr>\r\n<tr>\r\n<td style="font-weight: bold">Email</td>\r\n<td><a style="color: #0a4a88" href="mailto:user@user.com">user@user.com</a></td>\r\n</tr>\r\n<tr>\r\n<td style="font-weight: bold">Phone</td>\r\n<td>8456984445</td>\r\n</tr>\r\n<tr>\r\n<td style="font-weight: bold">Proposed city</td>\r\n<td>{city}</td>\r\n</tr>\r\n<tr>\r\n<td style="font-weight: bold">Investment capacity</td>\r\n<td>{investment}</td>\r\n</tr>\r\n<tr>\r\n<td style="font-weight: bold">Background</td>\r\n<td>{background}</td>\r\n</tr>\r\n<tr>\r\n<td style="font-weight: bold;vertical-align: top">Message</td>\r\n<td>tests<br />\n<br />\nProposed city: Athikulam<br />\nInvestment capacity: Below ₹25 lakh<br />\nBackground: Doctor / medical professional</td>\r\n</tr>\r\n</tbody>\r\n</table>\r\n</td>\r\n</tr>\r\n<tr>\r\n<td style="padding: 18px 32px;background: #e8f5ee;color: #24543a;font-size: 13px">This notification was sent from the Renew Plus website.</td>\r\n</tr>\r\n</tbody>\r\n</table>\r\n</td>\r\n</tr>\r\n</tbody>\r\n</table>'),
(1263, 271, '_renewplus_email_status', 'sent'),
(1264, 272, '_renewplus_enquiry-type', 'partner-enquiry'),
(1265, 272, '_renewplus_name', 'saranya'),
(1266, 272, '_renewplus_email', 'saranya@mailinator.com'),
(1267, 272, '_renewplus_phone', '8456984445'),
(1268, 272, '_renewplus_enquiry_for', 'Partner'),
(1269, 272, '_renewplus_clinic', ''),
(1270, 272, '_renewplus_treatment', ''),
(1271, 272, '_renewplus_date', ''),
(1272, 272, '_renewplus_proposed_city', 'Athikulam'),
(1273, 272, '_renewplus_investment_capacity', 'Below ₹25 lakh'),
(1274, 272, '_renewplus_background', 'Doctor / medical professional'),
(1275, 272, '_renewplus_recipient', 'support@renewhairandskincare.com'),
(1276, 272, '_renewplus_status', 'new'),
(1277, 272, '_renewplus_consent', 'yes'),
(1278, 272, '_renewplus_email_subject', 'New Partner enquiry from saranya'),
(1279, 272, '_renewplus_email_body', '&lt;!doctype html&gt;\r\n<table style="padding: 28px 12px" role="presentation" width="100%" cellspacing="0" cellpadding="0">\r\n<tbody>\r\n<tr>\r\n<td align="center">\r\n<table style="max-width: 640px;background: #ffffff;border-radius: 14px;overflow: hidden" role="presentation" width="640" cellspacing="0" cellpadding="0">\r\n<tbody>\r\n<tr>\r\n<td style="background: #0a4a88;padding: 28px 32px;color: #ffffff">\r\n<div style="font-size: 24px;font-weight: bold">Renew Plus</div>\r\n<div style="margin-top: 5px;color: #b8d8f0">New enquiry received</div></td>\r\n</tr>\r\n<tr>\r\n<td style="padding: 30px 32px">\r\n<h1 style="margin: 0 0 18px;color: #0a4a88;font-size: 22px">Partner</h1>\r\n<table style="border-collapse: collapse" role="presentation" width="100%" cellspacing="0" cellpadding="7">\r\n<tbody>\r\n<tr>\r\n<td style="font-weight: bold;width: 38%">Name</td>\r\n<td>saranya</td>\r\n</tr>\r\n<tr>\r\n<td style="font-weight: bold">Email</td>\r\n<td><a style="color: #0a4a88" href="mailto:saranya@mailinator.com">saranya@mailinator.com</a></td>\r\n</tr>\r\n<tr>\r\n<td style="font-weight: bold">Phone</td>\r\n<td>8456984445</td>\r\n</tr>\r\n<tr>\r\n<td style="font-weight: bold">Proposed city</td>\r\n<td>{city}</td>\r\n</tr>\r\n<tr>\r\n<td style="font-weight: bold">Investment capacity</td>\r\n<td>{investment}</td>\r\n</tr>\r\n<tr>\r\n<td style="font-weight: bold">Background</td>\r\n<td>{background}</td>\r\n</tr>\r\n<tr>\r\n<td style="font-weight: bold;vertical-align: top">Message</td>\r\n<td>test<br />\n<br />\nProposed city: Athikulam<br />\nInvestment capacity: Below ₹25 lakh<br />\nBackground: Doctor / medical professional</td>\r\n</tr>\r\n</tbody>\r\n</table>\r\n</td>\r\n</tr>\r\n<tr>\r\n<td style="padding: 18px 32px;background: #e8f5ee;color: #24543a;font-size: 13px">This notification was sent from the Renew Plus website.</td>\r\n</tr>\r\n</tbody>\r\n</table>\r\n</td>\r\n</tr>\r\n</tbody>\r\n</table>'),
(1280, 272, '_renewplus_email_status', 'sent'),
(1281, 273, '_renewplus_enquiry-type', 'partner-enquiry'),
(1282, 273, '_renewplus_name', 'saranya'),
(1283, 273, '_renewplus_email', 'saranya@mailinator.com'),
(1284, 273, '_renewplus_phone', '8456984445'),
(1285, 273, '_renewplus_enquiry_for', 'Partner'),
(1286, 273, '_renewplus_clinic', ''),
(1287, 273, '_renewplus_treatment', ''),
(1288, 273, '_renewplus_date', ''),
(1289, 273, '_renewplus_proposed_city', 'Athikulam'),
(1290, 273, '_renewplus_investment_capacity', 'Below ₹25 lakh'),
(1291, 273, '_renewplus_background', 'Doctor / medical professional'),
(1292, 273, '_renewplus_recipient', 'support@renewhairandskincare.com'),
(1293, 273, '_renewplus_status', 'new'),
(1294, 273, '_renewplus_consent', 'yes'),
(1295, 273, '_renewplus_email_subject', 'New Partner enquiry from saranya'),
(1296, 273, '_renewplus_email_body', '&lt;!doctype html&gt;\r\n<table style="padding: 28px 12px" role="presentation" width="100%" cellspacing="0" cellpadding="0">\r\n<tbody>\r\n<tr>\r\n<td align="center">\r\n<table style="max-width: 640px;background: #ffffff;border-radius: 14px;overflow: hidden" role="presentation" width="640" cellspacing="0" cellpadding="0">\r\n<tbody>\r\n<tr>\r\n<td style="background: #0a4a88;padding: 28px 32px;color: #ffffff">\r\n<div style="font-size: 24px;font-weight: bold">Renew Plus</div>\r\n<div style="margin-top: 5px;color: #b8d8f0">New enquiry received</div></td>\r\n</tr>\r\n<tr>\r\n<td style="padding: 30px 32px">\r\n<h1 style="margin: 0 0 18px;color: #0a4a88;font-size: 22px">Partner</h1>\r\n<table style="border-collapse: collapse" role="presentation" width="100%" cellspacing="0" cellpadding="7">\r\n<tbody>\r\n<tr>\r\n<td style="font-weight: bold;width: 38%">Name</td>\r\n<td>saranya</td>\r\n</tr>\r\n<tr>\r\n<td style="font-weight: bold">Email</td>\r\n<td><a style="color: #0a4a88" href="mailto:saranya@mailinator.com">saranya@mailinator.com</a></td>\r\n</tr>\r\n<tr>\r\n<td style="font-weight: bold">Phone</td>\r\n<td>8456984445</td>\r\n</tr>\r\n<tr>\r\n<td style="font-weight: bold">Proposed city</td>\r\n<td>Athikulam</td>\r\n</tr>\r\n<tr>\r\n<td style="font-weight: bold">Investment capacity</td>\r\n<td>Below ₹25 lakh</td>\r\n</tr>\r\n<tr>\r\n<td style="font-weight: bold">Background</td>\r\n<td>Doctor / medical professional</td>\r\n</tr>\r\n<tr>\r\n<td style="font-weight: bold;vertical-align: top">Message</td>\r\n<td>123213<br />\n<br />\nProposed city: Athikulam<br />\nInvestment capacity: Below ₹25 lakh<br />\nBackground: Doctor / medical professional</td>\r\n</tr>\r\n</tbody>\r\n</table>\r\n</td>\r\n</tr>\r\n<tr>\r\n<td style="padding: 18px 32px;background: #e8f5ee;color: #24543a;font-size: 13px">This notification was sent from the Renew Plus website.</td>\r\n</tr>\r\n</tbody>\r\n</table>\r\n</td>\r\n</tr>\r\n</tbody>\r\n</table>'),
(1297, 273, '_renewplus_email_status', 'sent'),
(1298, 274, '_renewplus_enquiry-type', 'partner-enquiry'),
(1299, 274, '_renewplus_name', 'saranya'),
(1300, 274, '_renewplus_email', 'user@user.com'),
(1301, 274, '_renewplus_phone', '8456984445'),
(1302, 274, '_renewplus_enquiry_for', 'Partner'),
(1303, 274, '_renewplus_clinic', ''),
(1304, 274, '_renewplus_treatment', ''),
(1305, 274, '_renewplus_date', ''),
(1306, 274, '_renewplus_proposed_city', 'Athikulam'),
(1307, 274, '_renewplus_investment_capacity', 'Below ₹25 lakh'),
(1308, 274, '_renewplus_background', 'Doctor / medical professional'),
(1309, 274, '_renewplus_recipient', 'support@renewhairandskincare.com'),
(1310, 274, '_renewplus_status', 'new'),
(1311, 274, '_renewplus_consent', 'yes'),
(1312, 274, '_renewplus_email_subject', 'New Partner enquiry from saranya'),
(1313, 274, '_renewplus_email_body', '&lt;!doctype html&gt;\r\n<table style="padding: 28px 12px" role="presentation" width="100%" cellspacing="0" cellpadding="0">\r\n<tbody>\r\n<tr>\r\n<td align="center">\r\n<table style="max-width: 640px;background: #ffffff;border-radius: 14px;overflow: hidden" role="presentation" width="640" cellspacing="0" cellpadding="0">\r\n<tbody>\r\n<tr>\r\n<td style="background: #0a4a88;padding: 28px 32px;color: #ffffff">\r\n<div style="font-size: 24px;font-weight: bold">Renew Plus</div>\r\n<div style="margin-top: 5px;color: #b8d8f0">New enquiry received</div></td>\r\n</tr>\r\n<tr>\r\n<td style="padding: 30px 32px">\r\n<h1 style="margin: 0 0 18px;color: #0a4a88;font-size: 22px">Partner</h1>\r\n<table style="border-collapse: collapse" role="presentation" width="100%" cellspacing="0" cellpadding="7">\r\n<tbody>\r\n<tr>\r\n<td style="font-weight: bold;width: 38%">Name</td>\r\n<td>saranya</td>\r\n</tr>\r\n<tr>\r\n<td style="font-weight: bold">Email</td>\r\n<td><a style="color: #0a4a88" href="mailto:user@user.com">user@user.com</a></td>\r\n</tr>\r\n<tr>\r\n<td style="font-weight: bold">Phone</td>\r\n<td>8456984445</td>\r\n</tr>\r\n<tr>\r\n<td style="font-weight: bold">Proposed city</td>\r\n<td>Athikulam</td>\r\n</tr>\r\n<tr>\r\n<td style="font-weight: bold">Investment capacity</td>\r\n<td>Below ₹25 lakh</td>\r\n</tr>\r\n<tr>\r\n<td style="font-weight: bold">Background</td>\r\n<td>Doctor / medical professional</td>\r\n</tr>\r\n<tr>\r\n<td style="font-weight: bold;vertical-align: top">Message</td>\r\n<td>testest<br />\n<br />\nProposed city: Athikulam<br />\nInvestment capacity: Below ₹25 lakh<br />\nBackground: Doctor / medical professional</td>\r\n</tr>\r\n</tbody>\r\n</table>\r\n</td>\r\n</tr>\r\n<tr>\r\n<td style="padding: 18px 32px;background: #e8f5ee;color: #24543a;font-size: 13px">This notification was sent from the Renew Plus website.</td>\r\n</tr>\r\n</tbody>\r\n</table>\r\n</td>\r\n</tr>\r\n</tbody>\r\n</table>'),
(1314, 274, '_renewplus_email_status', 'sent'),
(1315, 275, '_renewplus_enquiry-type', 'partner-enquiry'),
(1316, 275, '_renewplus_name', 'saranya'),
(1317, 275, '_renewplus_email', 'user@user.com'),
(1318, 275, '_renewplus_phone', '8456984445'),
(1319, 275, '_renewplus_enquiry_for', 'Partner'),
(1320, 275, '_renewplus_clinic', ''),
(1321, 275, '_renewplus_treatment', ''),
(1322, 275, '_renewplus_date', ''),
(1323, 275, '_renewplus_proposed_city', 'Athikulam'),
(1324, 275, '_renewplus_investment_capacity', 'Below ₹25 lakh'),
(1325, 275, '_renewplus_background', 'Doctor / medical professional'),
(1326, 275, '_renewplus_recipient', 'support@renewhairandskincare.com'),
(1327, 275, '_renewplus_status', 'new'),
(1328, 275, '_renewplus_consent', 'yes'),
(1329, 275, '_renewplus_email_subject', 'New Partner enquiry from saranya'),
(1330, 275, '_renewplus_email_body', '&lt;!doctype html&gt;\r\n<table style="padding: 28px 12px" role="presentation" width="100%" cellspacing="0" cellpadding="0">\r\n<tbody>\r\n<tr>\r\n<td align="center">\r\n<table style="max-width: 640px;background: #ffffff;border-radius: 14px;overflow: hidden" role="presentation" width="640" cellspacing="0" cellpadding="0">\r\n<tbody>\r\n<tr>\r\n<td style="background: #0a4a88;padding: 28px 32px;color: #ffffff">\r\n<div style="font-size: 24px;font-weight: bold">Renew Plus</div>\r\n<div style="margin-top: 5px;color: #b8d8f0">New enquiry received</div></td>\r\n</tr>\r\n<tr>\r\n<td style="padding: 30px 32px">\r\n<h1 style="margin: 0 0 18px;color: #0a4a88;font-size: 22px">Partner</h1>\r\n<table style="border-collapse: collapse" role="presentation" width="100%" cellspacing="0" cellpadding="7">\r\n<tbody>\r\n<tr>\r\n<td style="font-weight: bold;width: 38%">Name</td>\r\n<td>saranya</td>\r\n</tr>\r\n<tr>\r\n<td style="font-weight: bold">Email</td>\r\n<td><a style="color: #0a4a88" href="mailto:user@user.com">user@user.com</a></td>\r\n</tr>\r\n<tr>\r\n<td style="font-weight: bold">Phone</td>\r\n<td>8456984445</td>\r\n</tr>\r\n<tr>\r\n<td style="font-weight: bold">Proposed city</td>\r\n<td>Athikulam</td>\r\n</tr>\r\n<tr>\r\n<td style="font-weight: bold">Investment capacity</td>\r\n<td>Below ₹25 lakh</td>\r\n</tr>\r\n<tr>\r\n<td style="font-weight: bold">Background</td>\r\n<td>Doctor / medical professional</td>\r\n</tr>\r\n<tr>\r\n<td style="font-weight: bold;vertical-align: top">Message</td>\r\n<td>teteststststs<br />\n<br />\nProposed city: Athikulam<br />\nInvestment capacity: Below ₹25 lakh<br />\nBackground: Doctor / medical professional</td>\r\n</tr>\r\n</tbody>\r\n</table>\r\n</td>\r\n</tr>\r\n<tr>\r\n<td style="padding: 18px 32px;background: #e8f5ee;color: #24543a;font-size: 13px">This notification was sent from the Renew Plus website.</td>\r\n</tr>\r\n</tbody>\r\n</table>\r\n</td>\r\n</tr>\r\n</tbody>\r\n</table>'),
(1331, 275, '_renewplus_email_status', 'sent'),
(1333, 194, '_edit_last', '1'),
(1334, 194, '_renewplus_awards_stat_1', '10+|Awards Won'),
(1335, 194, '_renewplus_awards_stat_2', '25K+|Satisfied Clients'),
(1336, 194, '_renewplus_awards_stat_3', '98%|Client Review Rating'),
(1337, 194, '_renewplus_awards_stat_4', '90–95%|Graft Survival Rate'),
(1338, 194, '_renewplus_awards_show_stats', '1'),
(1339, 278, '_renewplus_enquiry-type', 'treatment-enquiry'),
(1340, 278, '_renewplus_name', 'saranya'),
(1341, 278, '_renewplus_email', 'saranya@mailinator.com'),
(1342, 278, '_renewplus_phone', '8456984445'),
(1343, 278, '_renewplus_enquiry_for', 'Skin Treatment'),
(1344, 278, '_renewplus_clinic', 'Tiruppur'),
(1345, 278, '_renewplus_treatment', 'Chemical Peel Treatment') ;
INSERT INTO `rp_postmeta` ( `meta_id`, `post_id`, `meta_key`, `meta_value`) VALUES
(1346, 278, '_renewplus_date', ''),
(1347, 278, '_renewplus_proposed_city', ''),
(1348, 278, '_renewplus_investment_capacity', ''),
(1349, 278, '_renewplus_background', ''),
(1350, 278, '_renewplus_recipient', 'support@renewhairandskincare.com'),
(1351, 278, '_renewplus_status', 'new'),
(1352, 278, '_renewplus_consent', 'yes'),
(1353, 278, '_renewplus_email_subject', 'New Skin Treatment enquiry from saranya'),
(1354, 278, '_renewplus_email_body', '&lt;!doctype html&gt;\r\n<table style="padding: 28px 12px" role="presentation" width="100%" cellspacing="0" cellpadding="0">\r\n<tbody>\r\n<tr>\r\n<td align="center">\r\n<table style="max-width: 640px;background: #ffffff;border-radius: 14px;overflow: hidden" role="presentation" width="640" cellspacing="0" cellpadding="0">\r\n<tbody>\r\n<tr>\r\n<td style="background: #0a4a88;padding: 28px 32px;color: #ffffff">\r\n<div style="font-size: 24px;font-weight: bold">Renew Plus</div>\r\n<div style="margin-top: 5px;color: #b8d8f0">New enquiry received</div></td>\r\n</tr>\r\n<tr>\r\n<td style="padding: 30px 32px">\r\n<h1 style="margin: 0 0 18px;color: #0a4a88;font-size: 22px">Skin Treatment</h1>\r\n<table style="border-collapse: collapse" role="presentation" width="100%" cellspacing="0" cellpadding="7">\r\n<tbody>\r\n<tr>\r\n<td style="font-weight: bold;width: 38%">Name</td>\r\n<td>saranya</td>\r\n</tr>\r\n<tr>\r\n<td style="font-weight: bold">Email</td>\r\n<td><a style="color: #0a4a88" href="mailto:saranya@mailinator.com">saranya@mailinator.com</a></td>\r\n</tr>\r\n<tr>\r\n<td style="font-weight: bold">Phone</td>\r\n<td>8456984445</td>\r\n</tr>\r\n<tr>\r\n<td style="font-weight: bold">Clinic</td>\r\n<td>Tiruppur</td>\r\n</tr>\r\n<tr>\r\n<td style="font-weight: bold">Treatment</td>\r\n<td>Chemical Peel Treatment</td>\r\n</tr>\r\n<tr>\r\n<td style="font-weight: bold">Preferred date</td>\r\n<td>—</td>\r\n</tr>\r\n<tr>\r\n<td style="font-weight: bold;vertical-align: top">Message</td>\r\n<td>tettss</td>\r\n</tr>\r\n</tbody>\r\n</table>\r\n</td>\r\n</tr>\r\n<tr>\r\n<td style="padding: 18px 32px;background: #e8f5ee;color: #24543a;font-size: 13px">This notification was sent from the Renew Plus website.</td>\r\n</tr>\r\n</tbody>\r\n</table>\r\n</td>\r\n</tr>\r\n</tbody>\r\n</table>'),
(1355, 278, '_renewplus_email_status', 'sent'),
(1356, 176, '_edit_lock', '1791805569:1'),
(1357, 174, '_edit_lock', '1791805635:1'),
(1358, 279, '_wp_attached_file', '2026/10/chennai.png'),
(1359, 279, '_wp_attachment_metadata', 'a:6:{s:5:"width";i:495;s:6:"height";i:237;s:4:"file";s:19:"2026/10/chennai.png";s:8:"filesize";i:232144;s:5:"sizes";a:2:{s:6:"medium";a:5:{s:4:"file";s:19:"chennai-300x144.png";s:5:"width";i:300;s:6:"height";i:144;s:9:"mime-type";s:9:"image/png";s:8:"filesize";i:87697;}s:9:"thumbnail";a:5:{s:4:"file";s:19:"chennai-150x150.png";s:5:"width";i:150;s:6:"height";i:150;s:9:"mime-type";s:9:"image/png";s:8:"filesize";i:45415;}}s:10:"image_meta";a:13:{s:8:"aperture";s:1:"0";s:6:"credit";s:0:"";s:6:"camera";s:0:"";s:7:"caption";s:0:"";s:17:"created_timestamp";s:1:"0";s:9:"copyright";s:0:"";s:12:"focal_length";s:1:"0";s:3:"iso";s:1:"0";s:13:"shutter_speed";s:1:"0";s:5:"title";s:0:"";s:11:"orientation";s:1:"0";s:8:"keywords";a:0:{}s:3:"alt";s:0:"";}}'),
(1360, 280, '_wp_attached_file', '2026/10/bangalore.png'),
(1361, 280, '_wp_attachment_metadata', 'a:6:{s:5:"width";i:495;s:6:"height";i:237;s:4:"file";s:21:"2026/10/bangalore.png";s:8:"filesize";i:253036;s:5:"sizes";a:2:{s:6:"medium";a:5:{s:4:"file";s:21:"bangalore-300x144.png";s:5:"width";i:300;s:6:"height";i:144;s:9:"mime-type";s:9:"image/png";s:8:"filesize";i:94376;}s:9:"thumbnail";a:5:{s:4:"file";s:21:"bangalore-150x150.png";s:5:"width";i:150;s:6:"height";i:150;s:9:"mime-type";s:9:"image/png";s:8:"filesize";i:47159;}}s:10:"image_meta";a:13:{s:8:"aperture";s:1:"0";s:6:"credit";s:0:"";s:6:"camera";s:0:"";s:7:"caption";s:0:"";s:17:"created_timestamp";s:1:"0";s:9:"copyright";s:0:"";s:12:"focal_length";s:1:"0";s:3:"iso";s:1:"0";s:13:"shutter_speed";s:1:"0";s:5:"title";s:0:"";s:11:"orientation";s:1:"0";s:8:"keywords";a:0:{}s:3:"alt";s:0:"";}}'),
(1362, 281, '_wp_attached_file', '2026/10/thiruvallur.png'),
(1363, 281, '_wp_attachment_metadata', 'a:6:{s:5:"width";i:495;s:6:"height";i:237;s:4:"file";s:23:"2026/10/thiruvallur.png";s:8:"filesize";i:259388;s:5:"sizes";a:2:{s:6:"medium";a:5:{s:4:"file";s:23:"thiruvallur-300x144.png";s:5:"width";i:300;s:6:"height";i:144;s:9:"mime-type";s:9:"image/png";s:8:"filesize";i:99194;}s:9:"thumbnail";a:5:{s:4:"file";s:23:"thiruvallur-150x150.png";s:5:"width";i:150;s:6:"height";i:150;s:9:"mime-type";s:9:"image/png";s:8:"filesize";i:54632;}}s:10:"image_meta";a:13:{s:8:"aperture";s:1:"0";s:6:"credit";s:0:"";s:6:"camera";s:0:"";s:7:"caption";s:0:"";s:17:"created_timestamp";s:1:"0";s:9:"copyright";s:0:"";s:12:"focal_length";s:1:"0";s:3:"iso";s:1:"0";s:13:"shutter_speed";s:1:"0";s:5:"title";s:0:"";s:11:"orientation";s:1:"0";s:8:"keywords";a:0:{}s:3:"alt";s:0:"";}}'),
(1364, 282, '_wp_attached_file', '2026/10/Tirunelveli.png'),
(1365, 282, '_wp_attachment_metadata', 'a:6:{s:5:"width";i:495;s:6:"height";i:237;s:4:"file";s:23:"2026/10/Tirunelveli.png";s:8:"filesize";i:264950;s:5:"sizes";a:2:{s:6:"medium";a:5:{s:4:"file";s:23:"Tirunelveli-300x144.png";s:5:"width";i:300;s:6:"height";i:144;s:9:"mime-type";s:9:"image/png";s:8:"filesize";i:98734;}s:9:"thumbnail";a:5:{s:4:"file";s:23:"Tirunelveli-150x150.png";s:5:"width";i:150;s:6:"height";i:150;s:9:"mime-type";s:9:"image/png";s:8:"filesize";i:52520;}}s:10:"image_meta";a:13:{s:8:"aperture";s:1:"0";s:6:"credit";s:0:"";s:6:"camera";s:0:"";s:7:"caption";s:0:"";s:17:"created_timestamp";s:1:"0";s:9:"copyright";s:0:"";s:12:"focal_length";s:1:"0";s:3:"iso";s:1:"0";s:13:"shutter_speed";s:1:"0";s:5:"title";s:0:"";s:11:"orientation";s:1:"0";s:8:"keywords";a:0:{}s:3:"alt";s:0:"";}}'),
(1366, 283, '_wp_attached_file', '2026/10/tanjavur.png'),
(1367, 283, '_wp_attachment_metadata', 'a:6:{s:5:"width";i:495;s:6:"height";i:237;s:4:"file";s:20:"2026/10/tanjavur.png";s:8:"filesize";i:261394;s:5:"sizes";a:2:{s:6:"medium";a:5:{s:4:"file";s:20:"tanjavur-300x144.png";s:5:"width";i:300;s:6:"height";i:144;s:9:"mime-type";s:9:"image/png";s:8:"filesize";i:96909;}s:9:"thumbnail";a:5:{s:4:"file";s:20:"tanjavur-150x150.png";s:5:"width";i:150;s:6:"height";i:150;s:9:"mime-type";s:9:"image/png";s:8:"filesize";i:51420;}}s:10:"image_meta";a:13:{s:8:"aperture";s:1:"0";s:6:"credit";s:0:"";s:6:"camera";s:0:"";s:7:"caption";s:0:"";s:17:"created_timestamp";s:1:"0";s:9:"copyright";s:0:"";s:12:"focal_length";s:1:"0";s:3:"iso";s:1:"0";s:13:"shutter_speed";s:1:"0";s:5:"title";s:0:"";s:11:"orientation";s:1:"0";s:8:"keywords";a:0:{}s:3:"alt";s:0:"";}}'),
(1368, 284, '_wp_attached_file', '2026/10/trichy.png'),
(1369, 284, '_wp_attachment_metadata', 'a:6:{s:5:"width";i:495;s:6:"height";i:237;s:4:"file";s:18:"2026/10/trichy.png";s:8:"filesize";i:179578;s:5:"sizes";a:2:{s:6:"medium";a:5:{s:4:"file";s:18:"trichy-300x144.png";s:5:"width";i:300;s:6:"height";i:144;s:9:"mime-type";s:9:"image/png";s:8:"filesize";i:72972;}s:9:"thumbnail";a:5:{s:4:"file";s:18:"trichy-150x150.png";s:5:"width";i:150;s:6:"height";i:150;s:9:"mime-type";s:9:"image/png";s:8:"filesize";i:37790;}}s:10:"image_meta";a:13:{s:8:"aperture";s:1:"0";s:6:"credit";s:0:"";s:6:"camera";s:0:"";s:7:"caption";s:0:"";s:17:"created_timestamp";s:1:"0";s:9:"copyright";s:0:"";s:12:"focal_length";s:1:"0";s:3:"iso";s:1:"0";s:13:"shutter_speed";s:1:"0";s:5:"title";s:0:"";s:11:"orientation";s:1:"0";s:8:"keywords";a:0:{}s:3:"alt";s:0:"";}}'),
(1370, 285, '_wp_attached_file', '2026/10/tiruppur.png'),
(1371, 285, '_wp_attachment_metadata', 'a:6:{s:5:"width";i:495;s:6:"height";i:237;s:4:"file";s:20:"2026/10/tiruppur.png";s:8:"filesize";i:201020;s:5:"sizes";a:2:{s:6:"medium";a:5:{s:4:"file";s:20:"tiruppur-300x144.png";s:5:"width";i:300;s:6:"height";i:144;s:9:"mime-type";s:9:"image/png";s:8:"filesize";i:87443;}s:9:"thumbnail";a:5:{s:4:"file";s:20:"tiruppur-150x150.png";s:5:"width";i:150;s:6:"height";i:150;s:9:"mime-type";s:9:"image/png";s:8:"filesize";i:46293;}}s:10:"image_meta";a:13:{s:8:"aperture";s:1:"0";s:6:"credit";s:0:"";s:6:"camera";s:0:"";s:7:"caption";s:0:"";s:17:"created_timestamp";s:1:"0";s:9:"copyright";s:0:"";s:12:"focal_length";s:1:"0";s:3:"iso";s:1:"0";s:13:"shutter_speed";s:1:"0";s:5:"title";s:0:"";s:11:"orientation";s:1:"0";s:8:"keywords";a:0:{}s:3:"alt";s:0:"";}}'),
(1372, 174, '_edit_last', '1'),
(1373, 168, '_edit_lock', '1791805532:1'),
(1374, 168, '_edit_last', '1'),
(1375, 175, '_edit_lock', '1791805549:1'),
(1376, 175, '_edit_last', '1'),
(1377, 176, '_edit_last', '1'),
(1378, 177, '_edit_lock', '1791805592:1'),
(1379, 177, '_edit_last', '1'),
(1380, 169, '_edit_lock', '1791805622:1'),
(1381, 169, '_edit_last', '1'),
(1382, 170, '_edit_lock', '1791805662:1'),
(1383, 170, '_edit_last', '1') ;

#
# End of data contents of table `rp_postmeta`
# --------------------------------------------------------



#
# Delete any existing table `rp_posts`
#

DROP TABLE IF EXISTS `rp_posts`;


#
# Table structure of table `rp_posts`
#

CREATE TABLE `rp_posts` (
  `ID` bigint unsigned NOT NULL AUTO_INCREMENT,
  `post_author` bigint unsigned NOT NULL DEFAULT '0',
  `post_date` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `post_date_gmt` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `post_content` longtext COLLATE utf8mb4_unicode_520_ci NOT NULL,
  `post_title` text COLLATE utf8mb4_unicode_520_ci NOT NULL,
  `post_excerpt` text COLLATE utf8mb4_unicode_520_ci NOT NULL,
  `post_status` varchar(20) COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT 'publish',
  `comment_status` varchar(20) COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT 'open',
  `ping_status` varchar(20) COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT 'open',
  `post_password` varchar(255) COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `post_name` varchar(200) COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `to_ping` text COLLATE utf8mb4_unicode_520_ci NOT NULL,
  `pinged` text COLLATE utf8mb4_unicode_520_ci NOT NULL,
  `post_modified` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `post_modified_gmt` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `post_content_filtered` longtext COLLATE utf8mb4_unicode_520_ci NOT NULL,
  `post_parent` bigint unsigned NOT NULL DEFAULT '0',
  `guid` varchar(255) COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `menu_order` int NOT NULL DEFAULT '0',
  `post_type` varchar(20) COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT 'post',
  `post_mime_type` varchar(100) COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `comment_count` bigint NOT NULL DEFAULT '0',
  PRIMARY KEY (`ID`),
  KEY `post_name` (`post_name`(191)),
  KEY `type_status_date` (`post_type`,`post_status`,`post_date`,`ID`),
  KEY `post_parent` (`post_parent`),
  KEY `post_author` (`post_author`),
  KEY `type_status_author` (`post_type`,`post_status`,`post_author`)
) ENGINE=InnoDB AUTO_INCREMENT=286 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;


#
# Data contents of table `rp_posts`
#
INSERT INTO `rp_posts` ( `ID`, `post_author`, `post_date`, `post_date_gmt`, `post_content`, `post_title`, `post_excerpt`, `post_status`, `comment_status`, `ping_status`, `post_password`, `post_name`, `to_ping`, `pinged`, `post_modified`, `post_modified_gmt`, `post_content_filtered`, `post_parent`, `guid`, `menu_order`, `post_type`, `post_mime_type`, `comment_count`) VALUES
(1, 1, '2026-10-10 05:49:38', '2026-10-10 05:49:38', '<!-- wp:paragraph -->\n<p>Welcome to WordPress. This is your first post. Edit or delete it, then start writing!</p>\n<!-- /wp:paragraph -->', 'Hello world!', '', 'publish', 'open', 'open', '', 'hello-world', '', '', '2026-10-10 05:49:38', '2026-10-10 05:49:38', '', 0, 'https://renewgroups.com/renewplus/?p=1', 0, 'post', '', 1),
(2, 1, '2026-10-10 05:49:38', '2026-10-10 05:49:38', '<!-- wp:paragraph -->\n<p>This is an example page. It\'s different from a blog post because it will stay in one place and will show up in your site navigation (in most themes). Most people start with an About page that introduces them to potential site visitors. It might say something like this:</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:quote -->\n<blockquote class="wp-block-quote">\n<!-- wp:paragraph -->\n<p>Hi there! I\'m a bike messenger by day, aspiring actor by night, and this is my website. I live in Los Angeles, have a great dog named Jack, and I like pi&#241;a coladas. (And gettin\' caught in the rain.)</p>\n<!-- /wp:paragraph -->\n</blockquote>\n<!-- /wp:quote -->\n\n<!-- wp:paragraph -->\n<p>...or something like this:</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:quote -->\n<blockquote class="wp-block-quote">\n<!-- wp:paragraph -->\n<p>The XYZ Doohickey Company was founded in 1971, and has been providing quality doohickeys to the public ever since. Located in Gotham City, XYZ employs over 2,000 people and does all kinds of awesome things for the Gotham community.</p>\n<!-- /wp:paragraph -->\n</blockquote>\n<!-- /wp:quote -->\n\n<!-- wp:paragraph -->\n<p>As a new WordPress user, you should go to <a href="https://renewgroups.com/renewplus/wp-admin/">your dashboard</a> to delete this page and create new pages for your content. Have fun!</p>\n<!-- /wp:paragraph -->', 'Sample Page', '', 'publish', 'closed', 'open', '', 'sample-page', '', '', '2026-10-10 05:49:38', '2026-10-10 05:49:38', '', 0, 'https://renewgroups.com/renewplus/?page_id=2', 0, 'page', '', 0),
(3, 1, '2026-10-10 05:49:38', '2026-10-10 05:49:38', '<!-- wp:heading -->\n<h2 class="wp-block-heading">Who we are</h2>\n<!-- /wp:heading -->\n<!-- wp:paragraph -->\n<p><strong class="privacy-policy-tutorial">Suggested text: </strong>Our website address is: https://renewgroups.com/renewplus.</p>\n<!-- /wp:paragraph -->\n<!-- wp:heading -->\n<h2 class="wp-block-heading">Comments</h2>\n<!-- /wp:heading -->\n<!-- wp:paragraph -->\n<p><strong class="privacy-policy-tutorial">Suggested text: </strong>When visitors leave comments on the site we collect the data shown in the comments form, and also the visitor&#8217;s IP address and browser user agent string to help spam detection.</p>\n<!-- /wp:paragraph -->\n<!-- wp:paragraph -->\n<p>An anonymized string created from your email address (also called a hash) may be provided to the Gravatar service to see if you are using it. The Gravatar service privacy policy is available here: https://automattic.com/privacy/. After approval of your comment, your profile picture is visible to the public in the context of your comment.</p>\n<!-- /wp:paragraph -->\n<!-- wp:heading -->\n<h2 class="wp-block-heading">Media</h2>\n<!-- /wp:heading -->\n<!-- wp:paragraph -->\n<p><strong class="privacy-policy-tutorial">Suggested text: </strong>If you upload images to the website, you should avoid uploading images with embedded location data (EXIF GPS) included. Visitors to the website can download and extract any location data from images on the website.</p>\n<!-- /wp:paragraph -->\n<!-- wp:heading -->\n<h2 class="wp-block-heading">Cookies</h2>\n<!-- /wp:heading -->\n<!-- wp:paragraph -->\n<p><strong class="privacy-policy-tutorial">Suggested text: </strong>If you leave a comment on our site you may opt-in to saving your name, email address and website in cookies. These are for your convenience so that you do not have to fill in your details again when you leave another comment. These cookies will last for one year.</p>\n<!-- /wp:paragraph -->\n<!-- wp:paragraph -->\n<p>If you visit our login page, we will set a temporary cookie to determine if your browser accepts cookies. This cookie contains no personal data and is discarded when you close your browser.</p>\n<!-- /wp:paragraph -->\n<!-- wp:paragraph -->\n<p>When you log in, we will also set up several cookies to save your login information and your screen display choices. Login cookies last for two days, and screen options cookies last for a year. If you select &quot;Remember Me&quot;, your login will persist for two weeks. If you log out of your account, the login cookies will be removed.</p>\n<!-- /wp:paragraph -->\n<!-- wp:paragraph -->\n<p>If you edit or publish an article, an additional cookie will be saved in your browser. This cookie includes no personal data and simply indicates the post ID of the article you just edited. It expires after 1 day.</p>\n<!-- /wp:paragraph -->\n<!-- wp:heading -->\n<h2 class="wp-block-heading">Embedded content from other websites</h2>\n<!-- /wp:heading -->\n<!-- wp:paragraph -->\n<p><strong class="privacy-policy-tutorial">Suggested text: </strong>Articles on this site may include embedded content (e.g. videos, images, articles, etc.). Embedded content from other websites behaves in the exact same way as if the visitor has visited the other website.</p>\n<!-- /wp:paragraph -->\n<!-- wp:paragraph -->\n<p>These websites may collect data about you, use cookies, embed additional third-party tracking, and monitor your interaction with that embedded content, including tracking your interaction with the embedded content if you have an account and are logged in to that website.</p>\n<!-- /wp:paragraph -->\n<!-- wp:heading -->\n<h2 class="wp-block-heading">Who we share your data with</h2>\n<!-- /wp:heading -->\n<!-- wp:paragraph -->\n<p><strong class="privacy-policy-tutorial">Suggested text: </strong>If you request a password reset, your IP address will be included in the reset email.</p>\n<!-- /wp:paragraph -->\n<!-- wp:heading -->\n<h2 class="wp-block-heading">How long we retain your data</h2>\n<!-- /wp:heading -->\n<!-- wp:paragraph -->\n<p><strong class="privacy-policy-tutorial">Suggested text: </strong>If you leave a comment, the comment and its metadata are retained indefinitely. This is so we can recognize and approve any follow-up comments automatically instead of holding them in a moderation queue.</p>\n<!-- /wp:paragraph -->\n<!-- wp:paragraph -->\n<p>For users that register on our website (if any), we also store the personal information they provide in their user profile. All users can see, edit, or delete their personal information at any time (except they cannot change their username). Website administrators can also see and edit that information.</p>\n<!-- /wp:paragraph -->\n<!-- wp:heading -->\n<h2 class="wp-block-heading">What rights you have over your data</h2>\n<!-- /wp:heading -->\n<!-- wp:paragraph -->\n<p><strong class="privacy-policy-tutorial">Suggested text: </strong>If you have an account on this site, or have left comments, you can request to receive an exported file of the personal data we hold about you, including any data you have provided to us. You can also request that we erase any personal data we hold about you. This does not include any data we are obliged to keep for administrative, legal, or security purposes.</p>\n<!-- /wp:paragraph -->\n<!-- wp:heading -->\n<h2 class="wp-block-heading">Where your data is sent</h2>\n<!-- /wp:heading -->\n<!-- wp:paragraph -->\n<p><strong class="privacy-policy-tutorial">Suggested text: </strong>Visitor comments may be checked through an automated spam detection service.</p>\n<!-- /wp:paragraph -->\n', 'Privacy Policy', '', 'draft', 'closed', 'open', '', 'privacy-policy', '', '', '2026-10-10 05:49:38', '2026-10-10 05:49:38', '', 0, 'https://renewgroups.com/renewplus/?page_id=3', 0, 'page', '', 0),
(4, 0, '2026-10-10 05:49:41', '2026-10-10 05:49:41', '<!-- wp:page-list /-->', 'Navigation', '', 'publish', 'closed', 'closed', '', 'navigation', '', '', '2026-10-10 05:49:41', '2026-10-10 05:49:41', '', 0, 'https://renewgroups.com/renewplus/2026/10/10/navigation/', 0, 'wp_navigation', '', 0),
(5, 1, '2026-10-10 05:49:56', '0000-00-00 00:00:00', '', 'Auto Draft', '', 'auto-draft', 'open', 'open', '', '', '', '', '2026-10-10 05:49:56', '0000-00-00 00:00:00', '', 0, 'https://renewgroups.com/renewplus/?p=5', 0, 'post', '', 0),
(8, 1, '2026-10-10 05:54:30', '0000-00-00 00:00:00', '', 'Auto Draft', '', 'auto-draft', 'closed', 'closed', '', '', '', '', '2026-10-10 05:54:30', '0000-00-00 00:00:00', '', 0, 'https://renewgroups.com/renewplus/?post_type=renewplus_treatment&p=8', 0, 'renewplus_treatment', '', 0),
(9, 1, '2026-10-10 05:54:30', '2026-10-10 05:54:30', '{"version":3,"isGlobalStylesUserThemeJSON":true}', 'Custom Styles', '', 'publish', 'closed', 'closed', '', 'wp-global-styles-renewplus-theme', '', '', '2026-10-10 05:54:30', '2026-10-10 05:54:30', '', 0, 'https://renewgroups.com/renewplus/2026/10/10/wp-global-styles-renewplus-theme/', 0, 'wp_global_styles', '', 0),
(10, 1, '2026-10-10 05:55:20', '0000-00-00 00:00:00', '', 'Auto Draft', '', 'auto-draft', 'closed', 'closed', '', '', '', '', '2026-10-10 05:55:20', '0000-00-00 00:00:00', '', 0, 'https://renewgroups.com/renewplus/?post_type=renewplus_slide&p=10', 0, 'renewplus_slide', '', 0),
(11, 1, '2026-10-10 05:55:56', '0000-00-00 00:00:00', '', 'Auto Draft', '', 'auto-draft', 'closed', 'closed', '', '', '', '', '2026-10-10 05:55:56', '0000-00-00 00:00:00', '', 0, 'https://renewgroups.com/renewplus/?post_type=renewplus_result&p=11', 0, 'renewplus_result', '', 0),
(12, 1, '2026-10-10 06:00:44', '0000-00-00 00:00:00', '{"renewplus-theme::renewplus_header_phone":{"value":"","type":"theme_mod","user_id":1,"date_modified_gmt":"2026-10-10 06:00:44"},"renewplus-theme::renewplus_header_strip_enabled":{"value":true,"type":"theme_mod","user_id":1,"date_modified_gmt":"2026-10-10 06:00:44"}}', '', '', 'auto-draft', 'closed', 'closed', '', '9890ff03-8095-43f8-9590-aa43067a1ce4', '', '', '2026-10-10 06:00:44', '0000-00-00 00:00:00', '', 0, 'https://renewgroups.com/renewplus/?p=12', 0, 'customize_changeset', '', 0),
(13, 1, '2026-10-10 06:11:38', '2026-10-10 06:11:38', '', 'favicon-512', '', 'inherit', 'open', 'closed', '', 'favicon-512', '', '', '2026-10-10 06:11:38', '2026-10-10 06:11:38', '', 0, 'https://renewgroups.com/renewplus/wp-content/uploads/2026/10/favicon-512.png', 0, 'attachment', 'image/png', 0),
(14, 1, '2026-10-10 06:11:41', '2026-10-10 06:11:41', 'https://renewgroups.com/renewplus/wp-content/uploads/2026/10/cropped-favicon-512.png', 'cropped-favicon-512.png', '', 'inherit', 'open', 'closed', '', 'cropped-favicon-512-png', '', '', '2026-10-10 06:11:41', '2026-10-10 06:11:41', '', 13, 'https://renewgroups.com/renewplus/wp-content/uploads/2026/10/cropped-favicon-512.png', 0, 'attachment', 'image/png', 0),
(15, 1, '2026-10-10 06:11:45', '2026-10-10 06:11:45', '{"site_icon":{"value":14,"type":"option","user_id":1,"date_modified_gmt":"2026-10-10 06:11:45"}}', '', '', 'trash', 'closed', 'closed', '', '4dfdc85f-ccc9-4cd2-a9ad-cad167e17a54', '', '', '2026-10-10 06:11:45', '2026-10-10 06:11:45', '', 0, 'https://renewgroups.com/renewplus/2026/10/10/4dfdc85f-ccc9-4cd2-a9ad-cad167e17a54/', 0, 'customize_changeset', '', 0),
(16, 1, '2026-10-10 06:12:33', '0000-00-00 00:00:00', '', 'Auto Draft', '', 'auto-draft', 'closed', 'closed', '', '', '', '', '2026-10-10 06:12:33', '0000-00-00 00:00:00', '', 0, 'https://renewgroups.com/renewplus/?page_id=16', 0, 'page', '', 0),
(17, 1, '2026-10-10 06:33:51', '0000-00-00 00:00:00', '{"renewplus-theme::rp_show_journey":{"value":true,"type":"theme_mod","user_id":1,"date_modified_gmt":"2026-10-10 06:31:53"},"renewplus-theme::rp_bk_clinics":{"value":"Madurai\\nChennai\\nThiruvallur\\nThanjavur\\nSalem\\nKaraikal\\nCoimbatore\\nTirunelveli\\nBengaluru\\nTrichy\\nTiruppur","type":"theme_mod","user_id":1,"date_modified_gmt":"2026-10-10 06:32:53"},"renewplus-theme::renewplus_primary_color":{"value":"#0a4a88","type":"theme_mod","user_id":1,"date_modified_gmt":"2026-10-10 06:33:51"}}', '', '', 'auto-draft', 'closed', 'closed', '', '854b639b-6e35-46c2-855f-1cbd08029630', '', '', '2026-10-10 06:33:51', '2026-10-10 06:33:51', '', 0, 'https://renewgroups.com/renewplus/?p=17', 0, 'customize_changeset', '', 0),
(18, 1, '2026-10-10 06:35:36', '2026-10-10 06:35:36', '{"renewplus-theme::rp_ft_credit_url":{"value":"https:\\/\\/zelorainfotech.com\\/","type":"theme_mod","user_id":1,"date_modified_gmt":"2026-10-10 06:35:36"}}', '', '', 'trash', 'closed', 'closed', '', '854aba5d-31b2-436b-8598-72e8386ebd73', '', '', '2026-10-10 06:35:36', '2026-10-10 06:35:36', '', 0, 'https://renewgroups.com/renewplus/2026/10/10/854aba5d-31b2-436b-8598-72e8386ebd73/', 0, 'customize_changeset', '', 0),
(19, 1, '2026-10-10 06:42:50', '0000-00-00 00:00:00', '{"renewplus-theme::rp_jf_1":{"value":"concerned","type":"theme_mod","user_id":1,"date_modified_gmt":"2026-10-10 06:42:50"},"renewplus-theme::rp_jf_2":{"value":"neutral","type":"theme_mod","user_id":1,"date_modified_gmt":"2026-10-10 06:42:40"}}', '', '', 'auto-draft', 'closed', 'closed', '', 'ffd8990b-bd5e-4a5d-b83c-cd160a9436f1', '', '', '2026-10-10 06:42:50', '2026-10-10 06:42:50', '', 0, 'https://renewgroups.com/renewplus/?p=19', 0, 'customize_changeset', '', 0),
(20, 1, '2026-10-10 07:34:15', '2026-10-10 07:34:15', '', 'about', '', 'publish', 'closed', 'closed', '', 'about', '', '', '2026-10-10 07:57:50', '2026-10-10 07:57:50', '', 0, 'https://renewgroups.com/renewplus/?page_id=20', 0, 'page', '', 0),
(21, 1, '2026-10-10 07:34:15', '2026-10-10 07:34:15', '', 'about', '', 'inherit', 'closed', 'closed', '', '20-revision-v1', '', '', '2026-10-10 07:34:15', '2026-10-10 07:34:15', '', 20, 'https://renewgroups.com/renewplus/?p=21', 0, 'revision', '', 0),
(22, 1, '2026-10-10 07:52:10', '0000-00-00 00:00:00', '', 'Auto Draft', '', 'auto-draft', 'closed', 'closed', '', '', '', '', '2026-10-10 07:52:10', '0000-00-00 00:00:00', '', 0, 'https://renewgroups.com/renewplus/?post_type=renewplus_slide&p=22', 0, 'renewplus_slide', '', 0),
(23, 0, '2026-10-10 10:08:53', '2026-10-10 10:08:53', '', 'Avatar 3d Arun', '', 'inherit', 'open', 'closed', '', 'avatar-3d-arun', '', '', '2026-10-10 10:08:53', '2026-10-10 10:08:53', '', 0, 'https://renewgroups.com/renewplus/avatar-3d-arun/', 0, 'attachment', 'image/svg+xml', 0),
(24, 0, '2026-10-10 10:08:53', '2026-10-10 10:08:53', '', 'Avatar 3d Divya', '', 'inherit', 'open', 'closed', '', 'avatar-3d-divya', '', '', '2026-10-10 10:08:53', '2026-10-10 10:08:53', '', 0, 'https://renewgroups.com/renewplus/avatar-3d-divya/', 0, 'attachment', 'image/svg+xml', 0),
(25, 0, '2026-10-10 10:08:53', '2026-10-10 10:08:53', '', 'Avatar 3d Karthik', '', 'inherit', 'open', 'closed', '', 'avatar-3d-karthik', '', '', '2026-10-10 10:08:53', '2026-10-10 10:08:53', '', 0, 'https://renewgroups.com/renewplus/avatar-3d-karthik/', 0, 'attachment', 'image/svg+xml', 0),
(26, 0, '2026-10-10 10:08:53', '2026-10-10 10:08:53', '', 'Avatar 3d Meena', '', 'inherit', 'open', 'closed', '', 'avatar-3d-meena', '', '', '2026-10-10 10:08:53', '2026-10-10 10:08:53', '', 0, 'https://renewgroups.com/renewplus/avatar-3d-meena/', 0, 'attachment', 'image/svg+xml', 0),
(27, 0, '2026-10-10 10:08:53', '2026-10-10 10:08:53', '', 'Avatar 3d Priya', '', 'inherit', 'open', 'closed', '', 'avatar-3d-priya', '', '', '2026-10-10 10:08:53', '2026-10-10 10:08:53', '', 0, 'https://renewgroups.com/renewplus/avatar-3d-priya/', 0, 'attachment', 'image/svg+xml', 0),
(28, 0, '2026-10-10 10:08:53', '2026-10-10 10:08:53', '', 'Avatar 3d Ramesh', '', 'inherit', 'open', 'closed', '', 'avatar-3d-ramesh', '', '', '2026-10-10 10:08:53', '2026-10-10 10:08:53', '', 0, 'https://renewgroups.com/renewplus/avatar-3d-ramesh/', 0, 'attachment', 'image/svg+xml', 0),
(29, 0, '2026-10-10 10:08:53', '2026-10-10 10:08:53', '', 'Avatar Arun', '', 'inherit', 'open', 'closed', '', 'avatar-arun', '', '', '2026-10-10 10:08:53', '2026-10-10 10:08:53', '', 0, 'https://renewgroups.com/renewplus/avatar-arun/', 0, 'attachment', 'image/jpeg', 0),
(30, 0, '2026-10-10 10:08:53', '2026-10-10 10:08:53', '', 'Avatar Divya', '', 'inherit', 'open', 'closed', '', 'avatar-divya', '', '', '2026-10-10 10:08:53', '2026-10-10 10:08:53', '', 0, 'https://renewgroups.com/renewplus/avatar-divya/', 0, 'attachment', 'image/jpeg', 0),
(31, 0, '2026-10-10 10:08:53', '2026-10-10 10:08:53', '', 'Avatar Karthik', '', 'inherit', 'open', 'closed', '', 'avatar-karthik', '', '', '2026-10-10 10:08:53', '2026-10-10 10:08:53', '', 0, 'https://renewgroups.com/renewplus/avatar-karthik/', 0, 'attachment', 'image/jpeg', 0),
(32, 0, '2026-10-10 10:08:53', '2026-10-10 10:08:53', '', 'Avatar Meena', '', 'inherit', 'open', 'closed', '', 'avatar-meena', '', '', '2026-10-10 10:08:53', '2026-10-10 10:08:53', '', 0, 'https://renewgroups.com/renewplus/avatar-meena/', 0, 'attachment', 'image/jpeg', 0),
(33, 0, '2026-10-10 10:08:53', '2026-10-10 10:08:53', '', 'Avatar Priya', '', 'inherit', 'open', 'closed', '', 'avatar-priya', '', '', '2026-10-10 10:08:53', '2026-10-10 10:08:53', '', 0, 'https://renewgroups.com/renewplus/avatar-priya/', 0, 'attachment', 'image/jpeg', 0),
(34, 0, '2026-10-10 10:08:53', '2026-10-10 10:08:53', '', 'Avatar Ramesh', '', 'inherit', 'open', 'closed', '', 'avatar-ramesh', '', '', '2026-10-10 10:08:53', '2026-10-10 10:08:53', '', 0, 'https://renewgroups.com/renewplus/avatar-ramesh/', 0, 'attachment', 'image/jpeg', 0),
(35, 0, '2026-10-10 10:08:53', '2026-10-10 10:08:53', '', 'Award 1', '', 'inherit', 'open', 'closed', '', 'award-1', '', '', '2026-10-10 10:08:53', '2026-10-10 10:08:53', '', 0, 'https://renewgroups.com/renewplus/award-1/', 0, 'attachment', 'image/png', 0),
(36, 0, '2026-10-10 10:08:54', '2026-10-10 10:08:54', '', 'Award 2', '', 'inherit', 'open', 'closed', '', 'award-2', '', '', '2026-10-10 10:08:54', '2026-10-10 10:08:54', '', 0, 'https://renewgroups.com/renewplus/award-2/', 0, 'attachment', 'image/png', 0),
(37, 0, '2026-10-10 10:08:54', '2026-10-10 10:08:54', '', 'Award 3', '', 'inherit', 'open', 'closed', '', 'award-3', '', '', '2026-10-10 10:08:54', '2026-10-10 10:08:54', '', 0, 'https://renewgroups.com/renewplus/award-3/', 0, 'attachment', 'image/png', 0),
(38, 0, '2026-10-10 10:08:54', '2026-10-10 10:08:54', '', 'Award 4', '', 'inherit', 'open', 'closed', '', 'award-4', '', '', '2026-10-10 10:08:54', '2026-10-10 10:08:54', '', 0, 'https://renewgroups.com/renewplus/award-4/', 0, 'attachment', 'image/png', 0),
(39, 0, '2026-10-10 10:08:54', '2026-10-10 10:08:54', '', 'Award 5', '', 'inherit', 'open', 'closed', '', 'award-5', '', '', '2026-10-10 10:08:54', '2026-10-10 10:08:54', '', 0, 'https://renewgroups.com/renewplus/award-5/', 0, 'attachment', 'image/png', 0),
(40, 0, '2026-10-10 10:08:54', '2026-10-10 10:08:54', '', 'Award 6', '', 'inherit', 'open', 'closed', '', 'award-6', '', '', '2026-10-10 10:08:54', '2026-10-10 10:08:54', '', 0, 'https://renewgroups.com/renewplus/award-6/', 0, 'attachment', 'image/png', 0),
(41, 0, '2026-10-10 10:08:54', '2026-10-10 10:08:54', '', 'Award 7', '', 'inherit', 'open', 'closed', '', 'award-7', '', '', '2026-10-10 10:08:54', '2026-10-10 10:08:54', '', 0, 'https://renewgroups.com/renewplus/award-7/', 0, 'attachment', 'image/png', 0),
(42, 0, '2026-10-10 10:08:54', '2026-10-10 10:08:54', '', 'Award 8', '', 'inherit', 'open', 'closed', '', 'award-8', '', '', '2026-10-10 10:08:54', '2026-10-10 10:08:54', '', 0, 'https://renewgroups.com/renewplus/award-8/', 0, 'attachment', 'image/png', 0),
(43, 0, '2026-10-10 10:08:54', '2026-10-10 10:08:54', '', 'Award Placeholder', '', 'inherit', 'open', 'closed', '', 'award-placeholder', '', '', '2026-10-10 10:08:54', '2026-10-10 10:08:54', '', 0, 'https://renewgroups.com/renewplus/award-placeholder/', 0, 'attachment', 'image/svg+xml', 0),
(44, 0, '2026-10-10 10:08:54', '2026-10-10 10:08:54', '', 'Banner Bottom', '', 'inherit', 'open', 'closed', '', 'banner-bottom', '', '', '2026-10-10 10:08:54', '2026-10-10 10:08:54', '', 0, 'https://renewgroups.com/renewplus/banner-bottom/', 0, 'attachment', 'image/webp', 0),
(45, 0, '2026-10-10 10:08:54', '2026-10-10 10:08:54', '', 'Banner Main', '', 'inherit', 'open', 'closed', '', 'banner-main', '', '', '2026-10-10 10:08:54', '2026-10-10 10:08:54', '', 0, 'https://renewgroups.com/renewplus/banner-main/', 0, 'attachment', 'image/webp', 0),
(46, 0, '2026-10-10 10:08:54', '2026-10-10 10:08:54', '', 'Cta', '', 'inherit', 'open', 'closed', '', 'cta', '', '', '2026-10-10 10:08:54', '2026-10-10 10:08:54', '', 0, 'https://renewgroups.com/renewplus/cta/', 0, 'attachment', 'image/jpeg', 0),
(47, 0, '2026-10-10 10:08:55', '2026-10-10 10:08:55', '', 'Hero 1', '', 'inherit', 'open', 'closed', '', 'hero-1', '', '', '2026-10-10 10:08:55', '2026-10-10 10:08:55', '', 0, 'https://renewgroups.com/renewplus/hero-1/', 0, 'attachment', 'image/jpeg', 0),
(48, 0, '2026-10-10 10:08:55', '2026-10-10 10:08:55', '', 'Hero Slide 1', '', 'inherit', 'open', 'closed', '', 'hero-slide-1', '', '', '2026-10-10 10:08:55', '2026-10-10 10:08:55', '', 0, 'https://renewgroups.com/renewplus/hero-slide-1/', 0, 'attachment', 'image/jpeg', 0),
(49, 0, '2026-10-10 10:08:55', '2026-10-10 10:08:55', '', 'Hero Slide 2', '', 'inherit', 'open', 'closed', '', 'hero-slide-2', '', '', '2026-10-10 10:08:55', '2026-10-10 10:08:55', '', 0, 'https://renewgroups.com/renewplus/hero-slide-2/', 0, 'attachment', 'image/jpeg', 0),
(50, 0, '2026-10-10 10:08:56', '2026-10-10 10:08:56', '', 'Hero Slide 3', '', 'inherit', 'open', 'closed', '', 'hero-slide-3', '', '', '2026-10-10 10:08:56', '2026-10-10 10:08:56', '', 0, 'https://renewgroups.com/renewplus/hero-slide-3/', 0, 'attachment', 'image/jpeg', 0),
(51, 0, '2026-10-10 10:08:56', '2026-10-10 10:08:56', '', 'Hero', '', 'inherit', 'open', 'closed', '', 'hero', '', '', '2026-10-10 10:08:56', '2026-10-10 10:08:56', '', 0, 'https://renewgroups.com/renewplus/hero/', 0, 'attachment', 'image/jpeg', 0),
(52, 0, '2026-10-10 10:08:57', '2026-10-10 10:08:57', '', 'Logo 3d', '', 'inherit', 'open', 'closed', '', 'logo-3d', '', '', '2026-10-10 10:08:57', '2026-10-10 10:08:57', '', 0, 'https://renewgroups.com/renewplus/logo-3d/', 0, 'attachment', 'image/png', 0),
(53, 0, '2026-10-10 10:08:58', '2026-10-10 10:08:58', '', 'Logo Renew', '', 'inherit', 'open', 'closed', '', 'logo-renew', '', '', '2026-10-10 10:08:58', '2026-10-10 10:08:58', '', 0, 'https://renewgroups.com/renewplus/logo-renew/', 0, 'attachment', 'image/png', 0),
(54, 0, '2026-10-10 10:09:00', '2026-10-10 10:09:00', '', 'Logo Renew V1', '', 'inherit', 'open', 'closed', '', 'logo-renew-v1', '', '', '2026-10-10 10:09:00', '2026-10-10 10:09:00', '', 0, 'https://renewgroups.com/renewplus/logo-renew-v1/', 0, 'attachment', 'image/png', 0),
(55, 0, '2026-10-10 10:09:00', '2026-10-10 10:09:00', '', 'Logo Renew V2', '', 'inherit', 'open', 'closed', '', 'logo-renew-v2', '', '', '2026-10-10 10:09:00', '2026-10-10 10:09:00', '', 0, 'https://renewgroups.com/renewplus/logo-renew-v2/', 0, 'attachment', 'image/png', 0),
(56, 0, '2026-10-10 10:09:07', '2026-10-10 10:09:07', '', 'Logo', '', 'inherit', 'open', 'closed', '', 'logo', '', '', '2026-10-10 10:09:07', '2026-10-10 10:09:07', '', 0, 'https://renewgroups.com/renewplus/logo/', 0, 'attachment', 'image/png', 0),
(57, 0, '2026-10-10 10:09:07', '2026-10-10 10:09:07', '', 'Mood 1', '', 'inherit', 'open', 'closed', '', 'mood-1', '', '', '2026-10-10 10:09:07', '2026-10-10 10:09:07', '', 0, 'https://renewgroups.com/renewplus/mood-1/', 0, 'attachment', 'image/svg+xml', 0),
(58, 0, '2026-10-10 10:09:07', '2026-10-10 10:09:07', '', 'Mood 2', '', 'inherit', 'open', 'closed', '', 'mood-2', '', '', '2026-10-10 10:09:07', '2026-10-10 10:09:07', '', 0, 'https://renewgroups.com/renewplus/mood-2/', 0, 'attachment', 'image/svg+xml', 0),
(59, 0, '2026-10-10 10:09:07', '2026-10-10 10:09:07', '', 'Mood 3', '', 'inherit', 'open', 'closed', '', 'mood-3', '', '', '2026-10-10 10:09:07', '2026-10-10 10:09:07', '', 0, 'https://renewgroups.com/renewplus/mood-3/', 0, 'attachment', 'image/svg+xml', 0),
(60, 0, '2026-10-10 10:09:07', '2026-10-10 10:09:07', '', 'Renew Logo', '', 'inherit', 'open', 'closed', '', 'renew-logo', '', '', '2026-10-10 10:09:07', '2026-10-10 10:09:07', '', 0, 'https://renewgroups.com/renewplus/renew-logo/', 0, 'attachment', 'image/png', 0),
(61, 0, '2026-10-10 10:09:07', '2026-10-10 10:09:07', '', 'Smile', '', 'inherit', 'open', 'closed', '', 'smile', '', '', '2026-10-10 10:09:07', '2026-10-10 10:09:07', '', 0, 'https://renewgroups.com/renewplus/smile/', 0, 'attachment', 'image/svg+xml', 0),
(62, 0, '2026-10-10 10:09:07', '2026-10-10 10:09:07', '', 'Amazed', '', 'inherit', 'open', 'closed', '', 'amazed', '', '', '2026-10-10 10:09:07', '2026-10-10 10:09:07', '', 0, 'https://renewgroups.com/renewplus/amazed/', 0, 'attachment', 'image/svg+xml', 0),
(63, 0, '2026-10-10 10:09:07', '2026-10-10 10:09:07', '', 'Calm', '', 'inherit', 'open', 'closed', '', 'calm', '', '', '2026-10-10 10:09:07', '2026-10-10 10:09:07', '', 0, 'https://renewgroups.com/renewplus/calm/', 0, 'attachment', 'image/svg+xml', 0),
(64, 0, '2026-10-10 10:09:07', '2026-10-10 10:09:07', '', 'Concerned', '', 'inherit', 'open', 'closed', '', 'concerned', '', '', '2026-10-10 10:09:07', '2026-10-10 10:09:07', '', 0, 'https://renewgroups.com/renewplus/concerned/', 0, 'attachment', 'image/svg+xml', 0),
(65, 0, '2026-10-10 10:09:08', '2026-10-10 10:09:08', '', 'Content', '', 'inherit', 'open', 'closed', '', 'content', '', '', '2026-10-10 10:09:08', '2026-10-10 10:09:08', '', 0, 'https://renewgroups.com/renewplus/content/', 0, 'attachment', 'image/svg+xml', 0),
(66, 0, '2026-10-10 10:09:08', '2026-10-10 10:09:08', '', 'Cool', '', 'inherit', 'open', 'closed', '', 'cool', '', '', '2026-10-10 10:09:08', '2026-10-10 10:09:08', '', 0, 'https://renewgroups.com/renewplus/cool/', 0, 'attachment', 'image/svg+xml', 0),
(67, 0, '2026-10-10 10:09:08', '2026-10-10 10:09:08', '', 'Gentle', '', 'inherit', 'open', 'closed', '', 'gentle', '', '', '2026-10-10 10:09:08', '2026-10-10 10:09:08', '', 0, 'https://renewgroups.com/renewplus/gentle/', 0, 'attachment', 'image/svg+xml', 0),
(68, 0, '2026-10-10 10:09:08', '2026-10-10 10:09:08', '', 'Grin', '', 'inherit', 'open', 'closed', '', 'grin', '', '', '2026-10-10 10:09:08', '2026-10-10 10:09:08', '', 0, 'https://renewgroups.com/renewplus/grin/', 0, 'attachment', 'image/svg+xml', 0),
(69, 0, '2026-10-10 10:09:08', '2026-10-10 10:09:08', '', 'Happy', '', 'inherit', 'open', 'closed', '', 'happy', '', '', '2026-10-10 10:09:08', '2026-10-10 10:09:08', '', 0, 'https://renewgroups.com/renewplus/happy/', 0, 'attachment', 'image/svg+xml', 0),
(70, 0, '2026-10-10 10:09:08', '2026-10-10 10:09:08', '', 'Joyful', '', 'inherit', 'open', 'closed', '', 'joyful', '', '', '2026-10-10 10:09:08', '2026-10-10 10:09:08', '', 0, 'https://renewgroups.com/renewplus/joyful/', 0, 'attachment', 'image/svg+xml', 0),
(71, 0, '2026-10-10 10:09:08', '2026-10-10 10:09:08', '', 'Laugh', '', 'inherit', 'open', 'closed', '', 'laugh', '', '', '2026-10-10 10:09:08', '2026-10-10 10:09:08', '', 0, 'https://renewgroups.com/renewplus/laugh/', 0, 'attachment', 'image/svg+xml', 0),
(72, 0, '2026-10-10 10:09:08', '2026-10-10 10:09:08', '', 'Love', '', 'inherit', 'open', 'closed', '', 'love', '', '', '2026-10-10 10:09:08', '2026-10-10 10:09:08', '', 0, 'https://renewgroups.com/renewplus/love/', 0, 'attachment', 'image/svg+xml', 0),
(73, 0, '2026-10-10 10:09:08', '2026-10-10 10:09:08', '', 'Neutral', '', 'inherit', 'open', 'closed', '', 'neutral', '', '', '2026-10-10 10:09:08', '2026-10-10 10:09:08', '', 0, 'https://renewgroups.com/renewplus/neutral/', 0, 'attachment', 'image/svg+xml', 0),
(74, 0, '2026-10-10 10:09:08', '2026-10-10 10:09:08', '', 'Okay', '', 'inherit', 'open', 'closed', '', 'okay', '', '', '2026-10-10 10:09:08', '2026-10-10 10:09:08', '', 0, 'https://renewgroups.com/renewplus/okay/', 0, 'attachment', 'image/svg+xml', 0),
(75, 0, '2026-10-10 10:09:08', '2026-10-10 10:09:08', '', 'Sad', '', 'inherit', 'open', 'closed', '', 'sad', '', '', '2026-10-10 10:09:08', '2026-10-10 10:09:08', '', 0, 'https://renewgroups.com/renewplus/sad/', 0, 'attachment', 'image/svg+xml', 0),
(76, 0, '2026-10-10 10:09:08', '2026-10-10 10:09:08', '', 'Starstruck', '', 'inherit', 'open', 'closed', '', 'starstruck', '', '', '2026-10-10 10:09:08', '2026-10-10 10:09:08', '', 0, 'https://renewgroups.com/renewplus/starstruck/', 0, 'attachment', 'image/svg+xml', 0),
(77, 0, '2026-10-10 10:09:08', '2026-10-10 10:09:08', '', 'Wink', '', 'inherit', 'open', 'closed', '', 'wink', '', '', '2026-10-10 10:09:08', '2026-10-10 10:09:08', '', 0, 'https://renewgroups.com/renewplus/wink/', 0, 'attachment', 'image/svg+xml', 0),
(78, 0, '2026-10-10 10:09:08', '2026-10-10 10:09:08', '', 'Worried', '', 'inherit', 'open', 'closed', '', 'worried', '', '', '2026-10-10 10:09:08', '2026-10-10 10:09:08', '', 0, 'https://renewgroups.com/renewplus/worried/', 0, 'attachment', 'image/svg+xml', 0),
(79, 0, '2026-10-10 10:09:08', '2026-10-10 10:09:08', '', 'Bengaluru', '', 'inherit', 'open', 'closed', '', 'bengaluru', '', '', '2026-10-10 10:09:08', '2026-10-10 10:09:08', '', 0, 'https://renewgroups.com/renewplus/bengaluru/', 0, 'attachment', 'image/png', 0),
(80, 0, '2026-10-10 10:09:08', '2026-10-10 10:09:08', '', 'Chennai', '', 'inherit', 'open', 'closed', '', 'chennai', '', '', '2026-10-10 10:09:08', '2026-10-10 10:09:08', '', 0, 'https://renewgroups.com/renewplus/chennai/', 0, 'attachment', 'image/png', 0),
(81, 0, '2026-10-10 10:09:08', '2026-10-10 10:09:08', '', 'Coimbatore', '', 'inherit', 'open', 'closed', '', 'coimbatore', '', '', '2026-10-10 10:09:08', '2026-10-10 10:09:08', '', 0, 'https://renewgroups.com/renewplus/coimbatore/', 0, 'attachment', 'image/png', 0),
(82, 0, '2026-10-10 10:09:08', '2026-10-10 10:09:08', '', 'Karaikal', '', 'inherit', 'open', 'closed', '', 'karaikal', '', '', '2026-10-10 10:09:08', '2026-10-10 10:09:08', '', 0, 'https://renewgroups.com/renewplus/karaikal/', 0, 'attachment', 'image/png', 0),
(83, 0, '2026-10-10 10:09:08', '2026-10-10 10:09:08', '', 'Madurai', '', 'inherit', 'open', 'closed', '', 'madurai', '', '', '2026-10-10 10:09:08', '2026-10-10 10:09:08', '', 0, 'https://renewgroups.com/renewplus/madurai/', 0, 'attachment', 'image/png', 0),
(84, 0, '2026-10-10 10:09:08', '2026-10-10 10:09:08', '', 'Salem', '', 'inherit', 'open', 'closed', '', 'salem', '', '', '2026-10-10 10:09:08', '2026-10-10 10:09:08', '', 0, 'https://renewgroups.com/renewplus/salem/', 0, 'attachment', 'image/png', 0),
(85, 0, '2026-10-10 10:09:08', '2026-10-10 10:09:08', '', 'Thanjavur', '', 'inherit', 'open', 'closed', '', 'thanjavur', '', '', '2026-10-10 10:09:08', '2026-10-10 10:09:08', '', 0, 'https://renewgroups.com/renewplus/thanjavur/', 0, 'attachment', 'image/png', 0),
(86, 0, '2026-10-10 10:09:08', '2026-10-10 10:09:08', '', 'Thenkasi', '', 'inherit', 'open', 'closed', '', 'thenkasi', '', '', '2026-10-10 10:09:08', '2026-10-10 10:09:08', '', 0, 'https://renewgroups.com/renewplus/thenkasi/', 0, 'attachment', 'image/png', 0),
(87, 0, '2026-10-10 10:09:09', '2026-10-10 10:09:09', '', 'Thiruvallur', '', 'inherit', 'open', 'closed', '', 'thiruvallur', '', '', '2026-10-10 10:09:09', '2026-10-10 10:09:09', '', 0, 'https://renewgroups.com/renewplus/thiruvallur/', 0, 'attachment', 'image/png', 0),
(88, 0, '2026-10-10 10:09:09', '2026-10-10 10:09:09', '', 'Tirunelveli', '', 'inherit', 'open', 'closed', '', 'tirunelveli', '', '', '2026-10-10 10:09:09', '2026-10-10 10:09:09', '', 0, 'https://renewgroups.com/renewplus/tirunelveli/', 0, 'attachment', 'image/png', 0),
(89, 0, '2026-10-10 10:09:09', '2026-10-10 10:09:09', '', 'Tiruppur', '', 'inherit', 'open', 'closed', '', 'tiruppur', '', '', '2026-10-10 10:09:09', '2026-10-10 10:09:09', '', 0, 'https://renewgroups.com/renewplus/tiruppur/', 0, 'attachment', 'image/png', 0),
(90, 0, '2026-10-10 10:09:09', '2026-10-10 10:09:09', '', 'Trichy', '', 'inherit', 'open', 'closed', '', 'trichy', '', '', '2026-10-10 10:09:09', '2026-10-10 10:09:09', '', 0, 'https://renewgroups.com/renewplus/trichy/', 0, 'attachment', 'image/png', 0),
(91, 0, '2026-10-10 10:09:09', '2026-10-10 10:09:09', '', 'Your City', '', 'inherit', 'open', 'closed', '', 'your-city', '', '', '2026-10-10 10:09:09', '2026-10-10 10:09:09', '', 0, 'https://renewgroups.com/renewplus/your-city/', 0, 'attachment', 'image/png', 0),
(92, 0, '2026-10-10 10:09:09', '2026-10-10 10:09:09', '', 'Clinic Bengaluru', '', 'inherit', 'open', 'closed', '', 'clinic-bengaluru', '', '', '2026-10-10 10:09:09', '2026-10-10 10:09:09', '', 0, 'https://renewgroups.com/renewplus/clinic-bengaluru/', 0, 'attachment', 'image/jpeg', 0),
(93, 0, '2026-10-10 10:09:09', '2026-10-10 10:09:09', '', 'Clinic Chennai', '', 'inherit', 'open', 'closed', '', 'clinic-chennai', '', '', '2026-10-10 10:09:09', '2026-10-10 10:09:09', '', 0, 'https://renewgroups.com/renewplus/clinic-chennai/', 0, 'attachment', 'image/jpeg', 0),
(94, 0, '2026-10-10 10:09:09', '2026-10-10 10:09:09', '', 'Clinic Coimbatore', '', 'inherit', 'open', 'closed', '', 'clinic-coimbatore', '', '', '2026-10-10 10:09:09', '2026-10-10 10:09:09', '', 0, 'https://renewgroups.com/renewplus/clinic-coimbatore/', 0, 'attachment', 'image/jpeg', 0),
(95, 0, '2026-10-10 10:09:09', '2026-10-10 10:09:09', '', 'Clinic Madurai', '', 'inherit', 'open', 'closed', '', 'clinic-madurai', '', '', '2026-10-10 10:09:09', '2026-10-10 10:09:09', '', 0, 'https://renewgroups.com/renewplus/clinic-madurai/', 0, 'attachment', 'image/jpeg', 0),
(96, 0, '2026-10-10 10:09:09', '2026-10-10 10:09:09', '', 'Favicon 180', '', 'inherit', 'open', 'closed', '', 'favicon-180', '', '', '2026-10-10 10:09:09', '2026-10-10 10:09:09', '', 0, 'https://renewgroups.com/renewplus/favicon-180/', 0, 'attachment', 'image/png', 0),
(97, 0, '2026-10-10 10:09:09', '2026-10-10 10:09:09', '', 'Favicon 192', '', 'inherit', 'open', 'closed', '', 'favicon-192', '', '', '2026-10-10 10:09:09', '2026-10-10 10:09:09', '', 0, 'https://renewgroups.com/renewplus/favicon-192/', 0, 'attachment', 'image/png', 0),
(98, 0, '2026-10-10 10:09:09', '2026-10-10 10:09:09', '', 'Favicon 32', '', 'inherit', 'open', 'closed', '', 'favicon-32', '', '', '2026-10-10 10:09:09', '2026-10-10 10:09:09', '', 0, 'https://renewgroups.com/renewplus/favicon-32/', 0, 'attachment', 'image/png', 0),
(99, 0, '2026-10-10 10:09:09', '2026-10-10 10:09:09', '', 'Favicon 48', '', 'inherit', 'open', 'closed', '', 'favicon-48', '', '', '2026-10-10 10:09:09', '2026-10-10 10:09:09', '', 0, 'https://renewgroups.com/renewplus/favicon-48/', 0, 'attachment', 'image/png', 0),
(100, 0, '2026-10-10 10:09:09', '2026-10-10 10:09:09', '', 'Favicon 512', '', 'inherit', 'open', 'closed', '', 'favicon-512-2', '', '', '2026-10-10 10:09:09', '2026-10-10 10:09:09', '', 0, 'https://renewgroups.com/renewplus/favicon-512-2/', 0, 'attachment', 'image/png', 0),
(101, 0, '2026-10-10 10:09:09', '2026-10-10 10:09:09', '', 'Cta Leaf L', '', 'inherit', 'open', 'closed', '', 'cta-leaf-l', '', '', '2026-10-10 10:09:09', '2026-10-10 10:09:09', '', 0, 'https://renewgroups.com/renewplus/cta-leaf-l/', 0, 'attachment', 'image/png', 0),
(102, 0, '2026-10-10 10:09:09', '2026-10-10 10:09:09', '', 'Leaf Clinic L', '', 'inherit', 'open', 'closed', '', 'leaf-clinic-l', '', '', '2026-10-10 10:09:09', '2026-10-10 10:09:09', '', 0, 'https://renewgroups.com/renewplus/leaf-clinic-l/', 0, 'attachment', 'image/png', 0) ;
INSERT INTO `rp_posts` ( `ID`, `post_author`, `post_date`, `post_date_gmt`, `post_content`, `post_title`, `post_excerpt`, `post_status`, `comment_status`, `ping_status`, `post_password`, `post_name`, `to_ping`, `pinged`, `post_modified`, `post_modified_gmt`, `post_content_filtered`, `post_parent`, `guid`, `menu_order`, `post_type`, `post_mime_type`, `comment_count`) VALUES
(103, 0, '2026-10-10 10:09:10', '2026-10-10 10:09:10', '', 'Leaf Clinic R', '', 'inherit', 'open', 'closed', '', 'leaf-clinic-r', '', '', '2026-10-10 10:09:10', '2026-10-10 10:09:10', '', 0, 'https://renewgroups.com/renewplus/leaf-clinic-r/', 0, 'attachment', 'image/png', 0),
(104, 0, '2026-10-10 10:09:10', '2026-10-10 10:09:10', '', 'Leaf Journey L', '', 'inherit', 'open', 'closed', '', 'leaf-journey-l', '', '', '2026-10-10 10:09:10', '2026-10-10 10:09:10', '', 0, 'https://renewgroups.com/renewplus/leaf-journey-l/', 0, 'attachment', 'image/png', 0),
(105, 0, '2026-10-10 10:09:10', '2026-10-10 10:09:10', '', 'Leaf Journey R', '', 'inherit', 'open', 'closed', '', 'leaf-journey-r', '', '', '2026-10-10 10:09:10', '2026-10-10 10:09:10', '', 0, 'https://renewgroups.com/renewplus/leaf-journey-r/', 0, 'attachment', 'image/png', 0),
(106, 0, '2026-10-10 10:09:10', '2026-10-10 10:09:10', '', 'Clinics Sheet', '', 'inherit', 'open', 'closed', '', 'clinics-sheet', '', '', '2026-10-10 10:09:10', '2026-10-10 10:09:10', '', 0, 'https://renewgroups.com/renewplus/clinics-sheet/', 0, 'attachment', 'image/jpeg', 0),
(107, 0, '2026-10-10 10:09:10', '2026-10-10 10:09:10', '', 'Cta Sheet', '', 'inherit', 'open', 'closed', '', 'cta-sheet', '', '', '2026-10-10 10:09:10', '2026-10-10 10:09:10', '', 0, 'https://renewgroups.com/renewplus/cta-sheet/', 0, 'attachment', 'image/jpeg', 0),
(108, 0, '2026-10-10 10:09:10', '2026-10-10 10:09:10', '', 'Portraits Clinics Sheet', '', 'inherit', 'open', 'closed', '', 'portraits-clinics-sheet', '', '', '2026-10-10 10:09:10', '2026-10-10 10:09:10', '', 0, 'https://renewgroups.com/renewplus/portraits-clinics-sheet/', 0, 'attachment', 'image/webp', 0),
(109, 0, '2026-10-10 10:09:10', '2026-10-10 10:09:10', '', 'Reference Design', '', 'inherit', 'open', 'closed', '', 'reference-design', '', '', '2026-10-10 10:09:10', '2026-10-10 10:09:10', '', 0, 'https://renewgroups.com/renewplus/reference-design/', 0, 'attachment', 'image/png', 0),
(110, 0, '2026-10-10 10:09:12', '2026-10-10 10:09:12', '', 'Transformations Crop', '', 'inherit', 'open', 'closed', '', 'transformations-crop', '', '', '2026-10-10 10:09:12', '2026-10-10 10:09:12', '', 0, 'https://renewgroups.com/renewplus/transformations-crop/', 0, 'attachment', 'image/jpeg', 0),
(111, 0, '2026-10-10 10:09:12', '2026-10-10 10:09:12', '', 'Treatments Crop', '', 'inherit', 'open', 'closed', '', 'treatments-crop', '', '', '2026-10-10 10:09:12', '2026-10-10 10:09:12', '', 0, 'https://renewgroups.com/renewplus/treatments-crop/', 0, 'attachment', 'image/jpeg', 0),
(112, 0, '2026-10-10 10:09:13', '2026-10-10 10:09:13', '', 'Treatments Sheet', '', 'inherit', 'open', 'closed', '', 'treatments-sheet', '', '', '2026-10-10 10:09:13', '2026-10-10 10:09:13', '', 0, 'https://renewgroups.com/renewplus/treatments-sheet/', 0, 'attachment', 'image/webp', 0),
(113, 0, '2026-10-10 10:09:13', '2026-10-10 10:09:13', '', 'Result Acne', '', 'inherit', 'open', 'closed', '', 'result-acne', '', '', '2026-10-10 10:09:13', '2026-10-10 10:09:13', '', 0, 'https://renewgroups.com/renewplus/result-acne/', 0, 'attachment', 'image/jpeg', 0),
(114, 0, '2026-10-10 10:09:13', '2026-10-10 10:09:13', '', 'Result Hair', '', 'inherit', 'open', 'closed', '', 'result-hair', '', '', '2026-10-10 10:09:13', '2026-10-10 10:09:13', '', 0, 'https://renewgroups.com/renewplus/result-hair/', 0, 'attachment', 'image/jpeg', 0),
(115, 0, '2026-10-10 10:09:13', '2026-10-10 10:09:13', '', 'Result Prp', '', 'inherit', 'open', 'closed', '', 'result-prp', '', '', '2026-10-10 10:09:13', '2026-10-10 10:09:13', '', 0, 'https://renewgroups.com/renewplus/result-prp/', 0, 'attachment', 'image/jpeg', 0),
(116, 0, '2026-10-10 10:09:13', '2026-10-10 10:09:13', '', 'Result Skin', '', 'inherit', 'open', 'closed', '', 'result-skin', '', '', '2026-10-10 10:09:13', '2026-10-10 10:09:13', '', 0, 'https://renewgroups.com/renewplus/result-skin/', 0, 'attachment', 'image/jpeg', 0),
(117, 0, '2026-10-10 10:09:14', '2026-10-10 10:09:14', '', 'Divya Rajendran', '', 'inherit', 'open', 'closed', '', 'divya-rajendran', '', '', '2026-10-10 10:09:14', '2026-10-10 10:09:14', '', 0, 'https://renewgroups.com/renewplus/divya-rajendran/', 0, 'attachment', 'image/jpeg', 0),
(118, 0, '2026-10-10 10:09:14', '2026-10-10 10:09:14', '', 'Lokesh Balakrishnan', '', 'inherit', 'open', 'closed', '', 'lokesh-balakrishnan', '', '', '2026-10-10 10:09:14', '2026-10-10 10:09:14', '', 0, 'https://renewgroups.com/renewplus/lokesh-balakrishnan/', 0, 'attachment', 'image/png', 0),
(119, 0, '2026-10-10 10:09:15', '2026-10-10 10:09:15', '', 'Acne Scar', '', 'inherit', 'open', 'closed', '', 'acne-scar', '', '', '2026-10-10 10:09:15', '2026-10-10 10:09:15', '', 0, 'https://renewgroups.com/renewplus/acne-scar/', 0, 'attachment', 'image/jpeg', 0),
(120, 0, '2026-10-10 10:09:15', '2026-10-10 10:09:15', '', 'Anti Aging', '', 'inherit', 'open', 'closed', '', 'anti-aging', '', '', '2026-10-10 10:09:15', '2026-10-10 10:09:15', '', 0, 'https://renewgroups.com/renewplus/anti-aging/', 0, 'attachment', 'image/jpeg', 0),
(121, 0, '2026-10-10 10:09:16', '2026-10-10 10:09:16', '', 'Beard Transplant', '', 'inherit', 'open', 'closed', '', 'beard-transplant', '', '', '2026-10-10 10:09:16', '2026-10-10 10:09:16', '', 0, 'https://renewgroups.com/renewplus/beard-transplant/', 0, 'attachment', 'image/jpeg', 0),
(122, 0, '2026-10-10 10:09:16', '2026-10-10 10:09:16', '', 'Chemical Peel Treatment', '', 'inherit', 'open', 'closed', '', 'chemical-peel-treatment', '', '', '2026-10-10 10:09:16', '2026-10-10 10:09:16', '', 0, 'https://renewgroups.com/renewplus/chemical-peel-treatment/', 0, 'attachment', 'image/jpeg', 0),
(123, 0, '2026-10-10 10:09:16', '2026-10-10 10:09:16', '', 'Dermaplaning Treatment', '', 'inherit', 'open', 'closed', '', 'dermaplaning-treatment', '', '', '2026-10-10 10:09:16', '2026-10-10 10:09:16', '', 0, 'https://renewgroups.com/renewplus/dermaplaning-treatment/', 0, 'attachment', 'image/jpeg', 0),
(124, 0, '2026-10-10 10:09:16', '2026-10-10 10:09:16', '', 'Female Hair Transplant', '', 'inherit', 'open', 'closed', '', 'female-hair-transplant', '', '', '2026-10-10 10:09:16', '2026-10-10 10:09:16', '', 0, 'https://renewgroups.com/renewplus/female-hair-transplant/', 0, 'attachment', 'image/jpeg', 0),
(125, 0, '2026-10-10 10:09:17', '2026-10-10 10:09:17', '', 'Fue Hair Treatment', '', 'inherit', 'open', 'closed', '', 'fue-hair-treatment', '', '', '2026-10-10 10:09:17', '2026-10-10 10:09:17', '', 0, 'https://renewgroups.com/renewplus/fue-hair-treatment/', 0, 'attachment', 'image/jpeg', 0),
(126, 0, '2026-10-10 10:09:17', '2026-10-10 10:09:17', '', 'Gfc Treatment', '', 'inherit', 'open', 'closed', '', 'gfc-treatment', '', '', '2026-10-10 10:09:17', '2026-10-10 10:09:17', '', 0, 'https://renewgroups.com/renewplus/gfc-treatment/', 0, 'attachment', 'image/jpeg', 0),
(127, 0, '2026-10-10 10:09:17', '2026-10-10 10:09:17', '', 'Gfc', '', 'inherit', 'open', 'closed', '', 'gfc', '', '', '2026-10-10 10:09:17', '2026-10-10 10:09:17', '', 0, 'https://renewgroups.com/renewplus/gfc/', 0, 'attachment', 'image/jpeg', 0),
(128, 0, '2026-10-10 10:09:17', '2026-10-10 10:09:17', '', 'Hair Transplant', '', 'inherit', 'open', 'closed', '', 'hair-transplant', '', '', '2026-10-10 10:09:17', '2026-10-10 10:09:17', '', 0, 'https://renewgroups.com/renewplus/hair-transplant/', 0, 'attachment', 'image/jpeg', 0),
(129, 0, '2026-10-10 10:09:17', '2026-10-10 10:09:17', '', 'Hydrafacial Treatment', '', 'inherit', 'open', 'closed', '', 'hydrafacial-treatment', '', '', '2026-10-10 10:09:17', '2026-10-10 10:09:17', '', 0, 'https://renewgroups.com/renewplus/hydrafacial-treatment/', 0, 'attachment', 'image/jpeg', 0),
(130, 0, '2026-10-10 10:09:17', '2026-10-10 10:09:17', '', 'Iv Glutathione Treatment', '', 'inherit', 'open', 'closed', '', 'iv-glutathione-treatment', '', '', '2026-10-10 10:09:17', '2026-10-10 10:09:17', '', 0, 'https://renewgroups.com/renewplus/iv-glutathione-treatment/', 0, 'attachment', 'image/jpeg', 0),
(131, 0, '2026-10-10 10:09:17', '2026-10-10 10:09:17', '', 'Laser', '', 'inherit', 'open', 'closed', '', 'laser', '', '', '2026-10-10 10:09:17', '2026-10-10 10:09:17', '', 0, 'https://renewgroups.com/renewplus/laser/', 0, 'attachment', 'image/jpeg', 0),
(132, 0, '2026-10-10 10:09:17', '2026-10-10 10:09:17', '', 'Mesotherapy Hair Treatment', '', 'inherit', 'open', 'closed', '', 'mesotherapy-hair-treatment', '', '', '2026-10-10 10:09:17', '2026-10-10 10:09:17', '', 0, 'https://renewgroups.com/renewplus/mesotherapy-hair-treatment/', 0, 'attachment', 'image/jpeg', 0),
(133, 0, '2026-10-10 10:09:17', '2026-10-10 10:09:17', '', 'Prp Treatment', '', 'inherit', 'open', 'closed', '', 'prp-treatment', '', '', '2026-10-10 10:09:17', '2026-10-10 10:09:17', '', 0, 'https://renewgroups.com/renewplus/prp-treatment/', 0, 'attachment', 'image/jpeg', 0),
(134, 0, '2026-10-10 10:09:17', '2026-10-10 10:09:17', '', 'Prp', '', 'inherit', 'open', 'closed', '', 'prp', '', '', '2026-10-10 10:09:17', '2026-10-10 10:09:17', '', 0, 'https://renewgroups.com/renewplus/prp/', 0, 'attachment', 'image/jpeg', 0),
(135, 0, '2026-10-10 10:09:17', '2026-10-10 10:09:17', '', 'Q Switch Laser Treatment', '', 'inherit', 'open', 'closed', '', 'q-switch-laser-treatment', '', '', '2026-10-10 10:09:17', '2026-10-10 10:09:17', '', 0, 'https://renewgroups.com/renewplus/q-switch-laser-treatment/', 0, 'attachment', 'image/jpeg', 0),
(136, 0, '2026-10-10 10:09:17', '2026-10-10 10:09:17', '', 'Scalp', '', 'inherit', 'open', 'closed', '', 'scalp', '', '', '2026-10-10 10:09:17', '2026-10-10 10:09:17', '', 0, 'https://renewgroups.com/renewplus/scalp/', 0, 'attachment', 'image/jpeg', 0),
(137, 0, '2026-10-10 10:09:18', '2026-10-10 10:09:18', '', 'Skin Rejuvenation', '', 'inherit', 'open', 'closed', '', 'skin-rejuvenation', '', '', '2026-10-10 10:09:18', '2026-10-10 10:09:18', '', 0, 'https://renewgroups.com/renewplus/skin-rejuvenation/', 0, 'attachment', 'image/jpeg', 0),
(138, 1, '2026-10-10 10:15:17', '2026-10-10 10:15:17', '', 'prp treatment', '', 'publish', 'closed', 'closed', '', 'prp-treatment-2', '', '', '2026-10-10 10:15:17', '2026-10-10 10:15:17', '', 0, 'https://renewgroups.com/renewplus/?page_id=138', 0, 'page', '', 0),
(139, 1, '2026-10-10 10:15:17', '2026-10-10 10:15:17', '', 'prp treatment', '', 'inherit', 'closed', 'closed', '', '138-revision-v1', '', '', '2026-10-10 10:15:17', '2026-10-10 10:15:17', '', 138, 'https://renewgroups.com/renewplus/?p=139', 0, 'revision', '', 0),
(140, 1, '2026-10-10 10:21:17', '2026-10-10 10:21:17', '', 'GFC Treatment', '', 'publish', 'closed', 'closed', '', 'gfc-treatment-2', '', '', '2026-10-10 12:02:19', '2026-10-10 12:02:19', '', 0, 'https://renewgroups.com/renewplus/gfc-treatment-2/', 0, 'page', '', 0),
(142, 0, '2026-10-10 10:21:17', '2026-10-10 10:21:17', '', 'FUE Hair Treatment', '', 'publish', 'closed', 'closed', '', 'fue-hair-treatment-2', '', '', '2026-10-10 10:21:17', '2026-10-10 10:21:17', '', 0, 'https://renewgroups.com/renewplus/fue-hair-treatment-2/', 0, 'page', '', 0),
(143, 0, '2026-10-10 10:21:17', '2026-10-10 10:21:17', '', 'Beard Transplant', '', 'publish', 'closed', 'closed', '', 'beard-transplant-2', '', '', '2026-10-10 10:21:17', '2026-10-10 10:21:17', '', 0, 'https://renewgroups.com/renewplus/beard-transplant-2/', 0, 'page', '', 0),
(144, 0, '2026-10-10 10:21:17', '2026-10-10 10:21:17', '', 'Mesotherapy Hair Treatment', '', 'publish', 'closed', 'closed', '', 'mesotherapy-hair-treatment-2', '', '', '2026-10-10 10:21:17', '2026-10-10 10:21:17', '', 0, 'https://renewgroups.com/renewplus/mesotherapy-hair-treatment-2/', 0, 'page', '', 0),
(145, 0, '2026-10-10 10:21:17', '2026-10-10 10:21:17', '', 'Female Hair Transplant', '', 'publish', 'closed', 'closed', '', 'female-hair-transplant-2', '', '', '2026-10-10 10:21:17', '2026-10-10 10:21:17', '', 0, 'https://renewgroups.com/renewplus/female-hair-transplant-2/', 0, 'page', '', 0),
(146, 0, '2026-10-10 10:21:17', '2026-10-10 10:21:17', '', 'Hydrafacial Treatment', '', 'publish', 'closed', 'closed', '', 'hydrafacial-treatment-2', '', '', '2026-10-10 10:21:17', '2026-10-10 10:21:17', '', 0, 'https://renewgroups.com/renewplus/hydrafacial-treatment-2/', 0, 'page', '', 0),
(147, 0, '2026-10-10 10:21:17', '2026-10-10 10:21:17', '', 'Derma Planing Treatment', '', 'publish', 'closed', 'closed', '', 'derma-planing-treatment', '', '', '2026-10-10 10:21:17', '2026-10-10 10:21:17', '', 0, 'https://renewgroups.com/renewplus/derma-planing-treatment/', 0, 'page', '', 0),
(148, 0, '2026-10-10 10:21:17', '2026-10-10 10:21:17', '', 'Chemical Peel Treatment', '', 'publish', 'closed', 'closed', '', 'chemical-peel-treatment-2', '', '', '2026-10-10 10:21:17', '2026-10-10 10:21:17', '', 0, 'https://renewgroups.com/renewplus/chemical-peel-treatment-2/', 0, 'page', '', 0),
(149, 0, '2026-10-10 10:21:17', '2026-10-10 10:21:17', '', 'Q Switch Laser Treatment', '', 'publish', 'closed', 'closed', '', 'q-switch-laser-treatment-2', '', '', '2026-10-10 10:21:17', '2026-10-10 10:21:17', '', 0, 'https://renewgroups.com/renewplus/q-switch-laser-treatment-2/', 0, 'page', '', 0),
(150, 0, '2026-10-10 10:21:17', '2026-10-10 10:21:17', '', 'IV Glutathione Treatment', '', 'publish', 'closed', 'closed', '', 'iv-glutathione-treatment-2', '', '', '2026-10-10 10:21:17', '2026-10-10 10:21:17', '', 0, 'https://renewgroups.com/renewplus/iv-glutathione-treatment-2/', 0, 'page', '', 0),
(151, 0, '2026-10-10 10:24:14', '2026-10-10 10:24:14', '[renewplus_treatments category="hair" limit="24"]', 'Hair Care', '', 'publish', 'closed', 'closed', '', 'hair-care', '', '', '2026-10-10 10:56:26', '2026-10-10 10:56:26', '', 0, 'https://renewgroups.com/renewplus/hair-care/', 0, 'page', '', 0),
(152, 0, '2026-10-10 10:24:14', '2026-10-10 10:24:14', '[renewplus_treatments category="skin" limit="24"]', 'Skin Care', '', 'publish', 'closed', 'closed', '', 'skin-care', '', '', '2026-10-10 10:56:26', '2026-10-10 10:56:26', '', 0, 'https://renewgroups.com/renewplus/skin-care/', 0, 'page', '', 0),
(153, 0, '2026-10-10 10:27:40', '2026-10-10 10:27:40', '', 'GFC Treatment', 'A refined, concentrated growth-factor serum that reduces hair fall and builds density.', 'publish', 'closed', 'closed', '', 'gfc-treatment', '', '', '2026-10-10 10:27:40', '2026-10-10 10:27:40', '', 0, 'https://renewgroups.com/renewplus/treatment/gfc-treatment/', 0, 'renewplus_treatment', '', 0),
(154, 0, '2026-10-10 10:27:40', '2026-10-10 10:27:40', '', 'PRP Treatment', 'Platelets from your own blood are injected into the scalp to activate hair follicles.', 'publish', 'closed', 'closed', '', 'prp-treatment', '', '', '2026-10-10 10:27:40', '2026-10-10 10:27:40', '', 0, 'https://renewgroups.com/renewplus/treatment/prp-treatment/', 1, 'renewplus_treatment', '', 0),
(155, 0, '2026-10-10 10:27:40', '2026-10-10 10:27:40', '', 'FUE Hair Treatment', 'Permanent hair restoration that rebuilds a natural-looking hairline, one follicle at a time.', 'publish', 'closed', 'closed', '', 'fue-hair-treatment', '', '', '2026-10-10 10:27:40', '2026-10-10 10:27:40', '', 0, 'https://renewgroups.com/renewplus/treatment/fue-hair-treatment/', 2, 'renewplus_treatment', '', 0),
(156, 0, '2026-10-10 10:27:40', '2026-10-10 10:27:40', '', 'Beard Transplant', 'A fuller beard designed around your facial features and natural growth pattern.', 'publish', 'closed', 'closed', '', 'beard-transplant', '', '', '2026-10-10 10:27:40', '2026-10-10 10:27:40', '', 0, 'https://renewgroups.com/renewplus/treatment/beard-transplant/', 3, 'renewplus_treatment', '', 0),
(157, 0, '2026-10-10 10:27:40', '2026-10-10 10:27:40', '', 'Mesotherapy Hair Treatment', 'Targeted nutrients delivered to support a healthier scalp and stronger hair.', 'publish', 'closed', 'closed', '', 'mesotherapy-hair-treatment', '', '', '2026-10-10 10:27:40', '2026-10-10 10:27:40', '', 0, 'https://renewgroups.com/renewplus/treatment/mesotherapy-hair-treatment/', 4, 'renewplus_treatment', '', 0),
(158, 0, '2026-10-10 10:27:40', '2026-10-10 10:27:40', '', 'Female Hair Transplant', 'A personalised transplant plan for women experiencing thinning or hairline changes.', 'publish', 'closed', 'closed', '', 'female-hair-transplant', '', '', '2026-10-10 10:27:40', '2026-10-10 10:27:40', '', 0, 'https://renewgroups.com/renewplus/treatment/female-hair-transplant/', 5, 'renewplus_treatment', '', 0),
(159, 0, '2026-10-10 10:27:40', '2026-10-10 10:27:40', '', 'Hydrafacial Treatment', 'A multi-step facial that deeply cleanses, exfoliates and hydrates for an instant glow.', 'publish', 'closed', 'closed', '', 'hydrafacial-treatment', '', '', '2026-10-10 10:27:40', '2026-10-10 10:27:40', '', 0, 'https://renewgroups.com/renewplus/treatment/hydrafacial-treatment/', 6, 'renewplus_treatment', '', 0),
(160, 0, '2026-10-10 10:27:40', '2026-10-10 10:27:40', '', 'Derma Planing Treatment', 'A gentle exfoliation treatment that reveals smoother, brighter-looking skin.', 'publish', 'closed', 'closed', '', 'derma-planing-treatment', '', '', '2026-10-10 10:27:40', '2026-10-10 10:27:40', '', 0, 'https://renewgroups.com/renewplus/treatment/derma-planing-treatment/', 7, 'renewplus_treatment', '', 0),
(161, 0, '2026-10-10 10:27:40', '2026-10-10 10:27:40', '', 'Chemical Peel Treatment', 'A controlled peel tailored to concerns such as acne, pigmentation and uneven texture.', 'publish', 'closed', 'closed', '', 'chemical-peel-treatment', '', '', '2026-10-10 10:27:40', '2026-10-10 10:27:40', '', 0, 'https://renewgroups.com/renewplus/treatment/chemical-peel-treatment/', 8, 'renewplus_treatment', '', 0),
(162, 0, '2026-10-10 10:27:41', '2026-10-10 10:27:41', '', 'Q Switch Laser Treatment', 'Precision laser care for pigmentation, tanning, uneven tone and tattoo removal.', 'publish', 'closed', 'closed', '', 'q-switch-laser-treatment', '', '', '2026-10-10 10:27:41', '2026-10-10 10:27:41', '', 0, 'https://renewgroups.com/renewplus/treatment/q-switch-laser-treatment/', 9, 'renewplus_treatment', '', 0),
(163, 0, '2026-10-10 10:27:41', '2026-10-10 10:27:41', '', 'IV Glutathione Treatment', 'Doctor-led antioxidant support for a more even, radiant-looking complexion.', 'publish', 'closed', 'closed', '', 'iv-glutathione-treatment', '', '', '2026-10-10 10:27:41', '2026-10-10 10:27:41', '', 0, 'https://renewgroups.com/renewplus/treatment/iv-glutathione-treatment/', 10, 'renewplus_treatment', '', 0),
(164, 1, '2026-10-10 10:51:04', '0000-00-00 00:00:00', '', 'Auto Draft', '', 'auto-draft', 'closed', 'closed', '', '', '', '', '2026-10-10 10:51:04', '0000-00-00 00:00:00', '', 0, 'https://renewgroups.com/renewplus/?post_type=renewplus_treatment&p=164', 0, 'renewplus_treatment', '', 0),
(165, 0, '2026-10-10 10:56:26', '2026-10-10 10:56:26', '[renewplus_treatments category="hair" limit="24"]', 'Hair Care', '', 'inherit', 'closed', 'closed', '', '151-revision-v1', '', '', '2026-10-10 10:56:26', '2026-10-10 10:56:26', '', 151, 'https://renewgroups.com/renewplus/?p=165', 0, 'revision', '', 0),
(166, 0, '2026-10-10 10:56:26', '2026-10-10 10:56:26', '[renewplus_treatments category="skin" limit="24"]', 'Skin Care', '', 'inherit', 'closed', 'closed', '', '152-revision-v1', '', '', '2026-10-10 10:56:26', '2026-10-10 10:56:26', '', 152, 'https://renewgroups.com/renewplus/?p=166', 0, 'revision', '', 0),
(167, 1, '2026-10-10 11:20:55', '2026-10-10 11:20:55', '', 'Madurai Clinic', 'Renew Plus Hair and Skin Care, Madurai.', 'publish', 'closed', 'closed', '', 'madurai', '', '', '2026-10-10 11:28:37', '2026-10-10 11:28:37', '', 0, 'https://renewgroups.com/renewplus/clinic/madurai/', 1, 'renewplus_clinic', '', 0),
(168, 1, '2026-10-10 11:20:55', '2026-10-10 11:20:55', '', 'Chennai Clinic', 'Renew Plus Hair and Skin Care, Chennai.', 'publish', 'closed', 'closed', '', 'chennai', '', '', '2026-10-12 11:45:30', '2026-10-12 11:45:30', '', 0, 'https://renewgroups.com/renewplus/clinic/chennai/', 0, 'renewplus_clinic', '', 0),
(169, 1, '2026-10-10 11:20:55', '2026-10-10 11:20:55', '', 'Thiruvallur Clinic', 'Renew Plus Hair and Skin Care, Thiruvallur.', 'publish', 'closed', 'closed', '', 'thiruvallur', '', '', '2026-10-12 11:47:01', '2026-10-12 11:47:01', '', 0, 'https://renewgroups.com/renewplus/clinic/thiruvallur/', 5, 'renewplus_clinic', '', 0),
(170, 1, '2026-10-10 11:20:55', '2026-10-10 11:20:55', '', 'Thanjavur Clinic', 'Renew Plus Hair and Skin Care, Thanjavur.', 'publish', 'closed', 'closed', '', 'thanjavur', '', '', '2026-10-12 11:47:41', '2026-10-12 11:47:41', '', 0, 'https://renewgroups.com/renewplus/clinic/thanjavur/', 8, 'renewplus_clinic', '', 0),
(171, 0, '2026-10-10 11:20:55', '2026-10-10 11:20:55', '', 'Salem Clinic', 'Renew Plus Hair and Skin Care, Salem.', 'publish', 'closed', 'closed', '', 'salem', '', '', '2026-10-10 11:25:02', '2026-10-10 11:25:02', '', 0, 'https://renewgroups.com/renewplus/clinic/salem/', 4, 'renewplus_clinic', '', 0),
(172, 0, '2026-10-10 11:20:56', '2026-10-10 11:20:56', '', 'Karaikal Clinic', 'Renew Plus Hair and Skin Care, Karaikal.', 'publish', 'closed', 'closed', '', 'karaikal', '', '', '2026-10-10 11:25:03', '2026-10-10 11:25:03', '', 0, 'https://renewgroups.com/renewplus/clinic/karaikal/', 7, 'renewplus_clinic', '', 0),
(173, 0, '2026-10-10 11:20:56', '2026-10-10 11:20:56', '', 'Coimbatore Clinic', 'Renew Plus Hair and Skin Care, Coimbatore.', 'publish', 'closed', 'closed', '', 'coimbatore', '', '', '2026-10-10 11:25:02', '2026-10-10 11:25:02', '', 0, 'https://renewgroups.com/renewplus/clinic/coimbatore/', 2, 'renewplus_clinic', '', 0),
(174, 1, '2026-10-10 11:20:56', '2026-10-10 11:20:56', '', 'Tirunelveli Clinic', 'Renew Plus Hair and Skin Care, Tirunelveli.', 'publish', 'closed', 'closed', '', 'tirunelveli', '', '', '2026-10-12 11:42:49', '2026-10-12 11:42:49', '', 0, 'https://renewgroups.com/renewplus/clinic/tirunelveli/', 6, 'renewplus_clinic', '', 0),
(175, 1, '2026-10-10 11:20:56', '2026-10-10 11:20:56', '', 'Bengaluru Clinic', 'Renew Plus Hair and Skin Care, Bengaluru.', 'publish', 'closed', 'closed', '', 'bengaluru', '', '', '2026-10-12 11:45:48', '2026-10-12 11:45:48', '', 0, 'https://renewgroups.com/renewplus/clinic/bengaluru/', 3, 'renewplus_clinic', '', 0),
(176, 1, '2026-10-10 11:20:56', '2026-10-10 11:20:56', '', 'Trichy Clinic', 'Renew Plus Hair and Skin Care, Trichy.', 'publish', 'closed', 'closed', '', 'trichy', '', '', '2026-10-12 11:46:08', '2026-10-12 11:46:08', '', 0, 'https://renewgroups.com/renewplus/clinic/trichy/', 9, 'renewplus_clinic', '', 0),
(177, 1, '2026-10-10 11:20:56', '2026-10-10 11:20:56', '', 'Tiruppur Clinic', 'Renew Plus Hair and Skin Care, Tiruppur.', 'publish', 'closed', 'closed', '', 'tiruppur', '', '', '2026-10-12 11:46:30', '2026-10-12 11:46:30', '', 0, 'https://renewgroups.com/renewplus/clinic/tiruppur/', 10, 'renewplus_clinic', '', 0),
(178, 0, '2026-10-10 11:20:56', '2026-10-10 11:20:56', '', 'Thenkasi Clinic', 'Renew Plus Hair and Skin Care, Thenkasi.', 'publish', 'closed', 'closed', '', 'thenkasi', '', '', '2026-10-10 11:25:10', '2026-10-10 11:25:10', '', 0, 'https://renewgroups.com/renewplus/clinic/thenkasi/', 11, 'renewplus_clinic', '', 0),
(179, 0, '2026-10-10 11:20:56', '2026-10-10 11:20:56', '', 'Hair Transplant Results', 'Natural hairline. Natural look.', 'publish', 'closed', 'closed', '', 'hair-transplant-results', '', '', '2026-10-10 11:20:56', '2026-10-10 11:20:56', '', 0, 'https://renewgroups.com/renewplus/result/hair-transplant-results/', 0, 'renewplus_result', '', 0),
(180, 0, '2026-10-10 11:20:56', '2026-10-10 11:20:56', '', 'PRP Therapy Results', 'Thicker, healthier hair.', 'publish', 'closed', 'closed', '', 'prp-therapy-results', '', '', '2026-10-10 11:20:56', '2026-10-10 11:20:56', '', 0, 'https://renewgroups.com/renewplus/result/prp-therapy-results/', 1, 'renewplus_result', '', 0),
(181, 0, '2026-10-10 11:20:56', '2026-10-10 11:20:56', '', 'Acne Scar Treatment', 'Clearer, smoother skin.', 'publish', 'closed', 'closed', '', 'acne-scar-treatment', '', '', '2026-10-10 11:20:56', '2026-10-10 11:20:56', '', 0, 'https://renewgroups.com/renewplus/result/acne-scar-treatment/', 2, 'renewplus_result', '', 0),
(182, 0, '2026-10-10 11:20:56', '2026-10-10 11:20:56', '', 'Skin Rejuvenation', 'Brighter, youthful complexion.', 'publish', 'closed', 'closed', '', 'skin-rejuvenation', '', '', '2026-10-10 11:20:56', '2026-10-10 11:20:56', '', 0, 'https://renewgroups.com/renewplus/result/skin-rejuvenation/', 3, 'renewplus_result', '', 0),
(183, 0, '2026-10-10 11:20:56', '2026-10-10 11:20:56', '[renewplus_clinic_locations]', 'Our Clinics', 'Find a Renew+ clinic near you and experience advanced hair &amp; skin treatments with our expert specialists.', 'publish', 'closed', 'closed', '', 'clinics', '', '', '2026-10-10 11:25:03', '2026-10-10 11:25:03', '', 0, 'https://renewgroups.com/renewplus/clinics/', 0, 'page', '', 0),
(184, 0, '2026-10-10 11:20:56', '2026-10-10 11:20:56', '[renewplus_results limit="24"]', 'Patient Transformations', 'Visible results. Renewed confidence.', 'publish', 'closed', 'closed', '', 'patient-transformations', '', '', '2026-10-10 11:20:56', '2026-10-10 11:20:56', '', 0, 'https://renewgroups.com/renewplus/patient-transformations/', 0, 'page', '', 0),
(185, 0, '2026-10-10 11:25:03', '2026-10-10 11:25:03', '[renewplus_clinic_locations]', 'Our Clinics', 'Find a Renew+ clinic near you and experience advanced hair &amp; skin treatments with our expert specialists.', 'inherit', 'closed', 'closed', '', '183-revision-v1', '', '', '2026-10-10 11:25:03', '2026-10-10 11:25:03', '', 183, 'https://renewgroups.com/renewplus/?p=185', 0, 'revision', '', 0),
(186, 0, '2026-10-10 11:44:05', '2026-10-10 11:44:05', '', 'Best Hair Transplant Clinic', '', 'publish', 'closed', 'closed', '', 'best-hair-transplant-clinic', '', '', '2026-10-10 11:44:05', '2026-10-10 11:44:05', '', 0, 'https://renewgroups.com/renewplus/award/best-hair-transplant-clinic/', 0, 'renewplus_award', '', 0),
(187, 0, '2026-10-10 11:44:05', '2026-10-10 11:44:05', '', 'Excellence in Skin Care', '', 'publish', 'closed', 'closed', '', 'excellence-in-skin-care', '', '', '2026-10-10 11:44:05', '2026-10-10 11:44:05', '', 0, 'https://renewgroups.com/renewplus/award/excellence-in-skin-care/', 1, 'renewplus_award', '', 0),
(188, 0, '2026-10-10 11:44:05', '2026-10-10 11:44:05', '', 'Most Trusted Hair &amp; Skin Brand', '', 'publish', 'closed', 'closed', '', 'most-trusted-hair-skin-brand', '', '', '2026-10-10 11:44:05', '2026-10-10 11:44:05', '', 0, 'https://renewgroups.com/renewplus/award/most-trusted-hair-skin-brand/', 2, 'renewplus_award', '', 0),
(189, 0, '2026-10-10 11:44:05', '2026-10-10 11:44:05', '', 'Patient Choice Award', '', 'publish', 'closed', 'closed', '', 'patient-choice-award', '', '', '2026-10-10 11:44:05', '2026-10-10 11:44:05', '', 0, 'https://renewgroups.com/renewplus/award/patient-choice-award/', 3, 'renewplus_award', '', 0),
(190, 0, '2026-10-10 11:44:05', '2026-10-10 11:44:05', '', 'Best Aesthetic Clinic in South India', '', 'publish', 'closed', 'closed', '', 'best-aesthetic-clinic-in-south-india', '', '', '2026-10-10 11:44:05', '2026-10-10 11:44:05', '', 0, 'https://renewgroups.com/renewplus/award/best-aesthetic-clinic-in-south-india/', 4, 'renewplus_award', '', 0),
(191, 0, '2026-10-10 11:44:05', '2026-10-10 11:44:05', '', 'Innovation in Hair Restoration', '', 'publish', 'closed', 'closed', '', 'innovation-in-hair-restoration', '', '', '2026-10-10 11:44:05', '2026-10-10 11:44:05', '', 0, 'https://renewgroups.com/renewplus/award/innovation-in-hair-restoration/', 5, 'renewplus_award', '', 0),
(192, 0, '2026-10-10 11:44:05', '2026-10-10 11:44:05', '', 'Customer Satisfaction Excellence', '', 'publish', 'closed', 'closed', '', 'customer-satisfaction-excellence', '', '', '2026-10-10 11:44:05', '2026-10-10 11:44:05', '', 0, 'https://renewgroups.com/renewplus/award/customer-satisfaction-excellence/', 6, 'renewplus_award', '', 0),
(193, 0, '2026-10-10 11:44:05', '2026-10-10 11:44:05', '', 'Emerging Healthcare Brand', '', 'publish', 'closed', 'closed', '', 'emerging-healthcare-brand', '', '', '2026-10-10 11:44:05', '2026-10-10 11:44:05', '', 0, 'https://renewgroups.com/renewplus/award/emerging-healthcare-brand/', 7, 'renewplus_award', '', 0),
(194, 1, '2026-10-10 11:44:05', '2026-10-10 11:44:05', '[renewplus_awards limit="24"]', 'Awards', 'Recognition for hair restoration and aesthetic care, built on results patients can see.', 'publish', 'closed', 'closed', '', 'awards', '', '', '2026-10-12 10:30:11', '2026-10-12 10:30:11', '', 0, 'https://renewgroups.com/renewplus/awards/', 0, 'page', '', 0),
(195, 1, '2026-10-10 11:50:48', '2026-10-10 11:50:48', '', 'GFC Treatment', '', 'inherit', 'closed', 'closed', '', '140-revision-v1', '', '', '2026-10-10 11:50:48', '2026-10-10 11:50:48', '', 140, 'https://renewgroups.com/renewplus/?p=195', 0, 'revision', '', 0),
(196, 0, '2026-10-10 11:56:47', '2026-10-10 11:56:47', '', 'Hair transplant – crown density', '', 'publish', 'closed', 'closed', '', 'hair-transplant-crown-density', '', '', '2026-10-10 11:56:47', '2026-10-10 11:56:47', '', 0, 'https://renewgroups.com/renewplus/gallery/hair-transplant-crown-density/', 0, 'renewplus_gallery', '', 0),
(197, 0, '2026-10-10 11:56:47', '2026-10-10 11:56:47', '', 'FUE hair transplant', '', 'publish', 'closed', 'closed', '', 'fue-hair-transplant', '', '', '2026-10-10 11:56:47', '2026-10-10 11:56:47', '', 0, 'https://renewgroups.com/renewplus/gallery/fue-hair-transplant/', 1, 'renewplus_gallery', '', 0),
(198, 0, '2026-10-10 11:56:47', '2026-10-10 11:56:47', '', 'PRP therapy results', '', 'publish', 'closed', 'closed', '', 'prp-therapy-results', '', '', '2026-10-10 11:56:47', '2026-10-10 11:56:47', '', 0, 'https://renewgroups.com/renewplus/gallery/prp-therapy-results/', 2, 'renewplus_gallery', '', 0),
(199, 0, '2026-10-10 11:56:47', '2026-10-10 11:56:47', '', 'PRP treatment', '', 'publish', 'closed', 'closed', '', 'prp-treatment', '', '', '2026-10-10 11:56:47', '2026-10-10 11:56:47', '', 0, 'https://renewgroups.com/renewplus/gallery/prp-treatment/', 3, 'renewplus_gallery', '', 0),
(200, 0, '2026-10-10 11:56:47', '2026-10-10 11:56:47', '', 'GFC treatment', '', 'publish', 'closed', 'closed', '', 'gfc-treatment', '', '', '2026-10-10 11:56:47', '2026-10-10 11:56:47', '', 0, 'https://renewgroups.com/renewplus/gallery/gfc-treatment/', 4, 'renewplus_gallery', '', 0),
(201, 0, '2026-10-10 11:56:47', '2026-10-10 11:56:47', '', 'Scalp analysis &amp; mesotherapy', '', 'publish', 'closed', 'closed', '', 'scalp-analysis-mesotherapy', '', '', '2026-10-10 11:56:47', '2026-10-10 11:56:47', '', 0, 'https://renewgroups.com/renewplus/gallery/scalp-analysis-mesotherapy/', 5, 'renewplus_gallery', '', 0),
(202, 0, '2026-10-10 11:56:47', '2026-10-10 11:56:47', '', 'Acne scar treatment results', '', 'publish', 'closed', 'closed', '', 'acne-scar-treatment-results', '', '', '2026-10-10 11:56:47', '2026-10-10 11:56:47', '', 0, 'https://renewgroups.com/renewplus/gallery/acne-scar-treatment-results/', 6, 'renewplus_gallery', '', 0),
(203, 0, '2026-10-10 11:56:47', '2026-10-10 11:56:47', '', 'Acne &amp; scar care', '', 'publish', 'closed', 'closed', '', 'acne-scar-care', '', '', '2026-10-10 11:56:47', '2026-10-10 11:56:47', '', 0, 'https://renewgroups.com/renewplus/gallery/acne-scar-care/', 7, 'renewplus_gallery', '', 0) ;
INSERT INTO `rp_posts` ( `ID`, `post_author`, `post_date`, `post_date_gmt`, `post_content`, `post_title`, `post_excerpt`, `post_status`, `comment_status`, `ping_status`, `post_password`, `post_name`, `to_ping`, `pinged`, `post_modified`, `post_modified_gmt`, `post_content_filtered`, `post_parent`, `guid`, `menu_order`, `post_type`, `post_mime_type`, `comment_count`) VALUES
(204, 0, '2026-10-10 11:56:47', '2026-10-10 11:56:47', '', 'Skin rejuvenation results', '', 'publish', 'closed', 'closed', '', 'skin-rejuvenation-results', '', '', '2026-10-10 11:56:47', '2026-10-10 11:56:47', '', 0, 'https://renewgroups.com/renewplus/gallery/skin-rejuvenation-results/', 8, 'renewplus_gallery', '', 0),
(205, 0, '2026-10-10 11:56:47', '2026-10-10 11:56:47', '', 'Skin rejuvenation', '', 'publish', 'closed', 'closed', '', 'skin-rejuvenation', '', '', '2026-10-10 11:56:47', '2026-10-10 11:56:47', '', 0, 'https://renewgroups.com/renewplus/gallery/skin-rejuvenation/', 9, 'renewplus_gallery', '', 0),
(206, 0, '2026-10-10 11:56:47', '2026-10-10 11:56:47', '', 'Anti-ageing care', '', 'publish', 'closed', 'closed', '', 'anti-ageing-care', '', '', '2026-10-10 11:56:47', '2026-10-10 11:56:47', '', 0, 'https://renewgroups.com/renewplus/gallery/anti-ageing-care/', 10, 'renewplus_gallery', '', 0),
(207, 0, '2026-10-10 11:56:48', '2026-10-10 11:56:48', '', 'Q Switch laser session', '', 'publish', 'closed', 'closed', '', 'q-switch-laser-session', '', '', '2026-10-10 11:56:48', '2026-10-10 11:56:48', '', 0, 'https://renewgroups.com/renewplus/gallery/q-switch-laser-session/', 11, 'renewplus_gallery', '', 0),
(208, 0, '2026-10-10 11:56:48', '2026-10-10 11:56:48', '[renewplus_gallery]', 'Gallery', 'Real results and the advanced technology behind them. Choose a category to filter.', 'publish', 'closed', 'closed', '', 'gallery', '', '', '2026-10-10 11:56:48', '2026-10-10 11:56:48', '', 0, 'https://renewgroups.com/renewplus/gallery/', 0, 'page', '', 0),
(209, 0, '2026-10-10 12:22:04', '2026-10-10 12:22:04', '', 'Home', '', 'publish', 'closed', 'closed', '', 'home', '', '', '2026-10-10 12:22:04', '2026-10-10 12:22:04', '', 0, 'https://renewgroups.com/renewplus/2026/10/10/home/', 0, 'nav_menu_item', '', 0),
(210, 0, '2026-10-10 12:22:04', '2026-10-10 12:22:04', '', 'About', '', 'publish', 'closed', 'closed', '', 'about', '', '', '2026-10-10 12:22:04', '2026-10-10 12:22:04', '', 0, 'https://renewgroups.com/renewplus/2026/10/10/about/', 2, 'nav_menu_item', '', 0),
(211, 0, '2026-10-10 12:22:04', '2026-10-10 12:22:04', ' ', '', '', 'publish', 'closed', 'closed', '', '211', '', '', '2026-10-10 12:22:04', '2026-10-10 12:22:04', '', 0, 'https://renewgroups.com/renewplus/2026/10/10/211/', 3, 'nav_menu_item', '', 0),
(212, 0, '2026-10-10 12:22:05', '2026-10-10 12:22:05', '', 'All Hair Treatments', '', 'publish', 'closed', 'closed', '', 'all-hair-treatments', '', '', '2026-10-10 12:22:05', '2026-10-10 12:22:05', '', 0, 'https://renewgroups.com/renewplus/2026/10/10/all-hair-treatments/', 4, 'nav_menu_item', '', 0),
(213, 0, '2026-10-10 12:22:05', '2026-10-10 12:22:05', ' ', '', '', 'publish', 'closed', 'closed', '', '213', '', '', '2026-10-10 12:22:05', '2026-10-10 12:22:05', '', 0, 'https://renewgroups.com/renewplus/2026/10/10/213/', 5, 'nav_menu_item', '', 0),
(214, 0, '2026-10-10 12:22:05', '2026-10-10 12:22:05', '', 'PRP Treatment', '', 'publish', 'closed', 'closed', '', 'prp-treatment', '', '', '2026-10-10 12:22:05', '2026-10-10 12:22:05', '', 0, 'https://renewgroups.com/renewplus/2026/10/10/prp-treatment/', 6, 'nav_menu_item', '', 0),
(215, 0, '2026-10-10 12:22:05', '2026-10-10 12:22:05', ' ', '', '', 'publish', 'closed', 'closed', '', '215', '', '', '2026-10-10 12:22:05', '2026-10-10 12:22:05', '', 0, 'https://renewgroups.com/renewplus/2026/10/10/215/', 7, 'nav_menu_item', '', 0),
(216, 0, '2026-10-10 12:22:05', '2026-10-10 12:22:05', ' ', '', '', 'publish', 'closed', 'closed', '', '216', '', '', '2026-10-10 12:22:05', '2026-10-10 12:22:05', '', 0, 'https://renewgroups.com/renewplus/2026/10/10/216/', 8, 'nav_menu_item', '', 0),
(217, 0, '2026-10-10 12:22:05', '2026-10-10 12:22:05', ' ', '', '', 'publish', 'closed', 'closed', '', '217', '', '', '2026-10-10 12:22:05', '2026-10-10 12:22:05', '', 0, 'https://renewgroups.com/renewplus/2026/10/10/217/', 9, 'nav_menu_item', '', 0),
(218, 0, '2026-10-10 12:22:05', '2026-10-10 12:22:05', ' ', '', '', 'publish', 'closed', 'closed', '', '218', '', '', '2026-10-10 12:22:05', '2026-10-10 12:22:05', '', 0, 'https://renewgroups.com/renewplus/2026/10/10/218/', 10, 'nav_menu_item', '', 0),
(219, 0, '2026-10-10 12:22:05', '2026-10-10 12:22:05', ' ', '', '', 'publish', 'closed', 'closed', '', '219', '', '', '2026-10-10 12:22:05', '2026-10-10 12:22:05', '', 0, 'https://renewgroups.com/renewplus/2026/10/10/219/', 11, 'nav_menu_item', '', 0),
(220, 0, '2026-10-10 12:22:05', '2026-10-10 12:22:05', '', 'All Skin Treatments', '', 'publish', 'closed', 'closed', '', 'all-skin-treatments', '', '', '2026-10-10 12:22:05', '2026-10-10 12:22:05', '', 0, 'https://renewgroups.com/renewplus/2026/10/10/all-skin-treatments/', 12, 'nav_menu_item', '', 0),
(221, 0, '2026-10-10 12:22:05', '2026-10-10 12:22:05', ' ', '', '', 'publish', 'closed', 'closed', '', '221', '', '', '2026-10-10 12:22:05', '2026-10-10 12:22:05', '', 0, 'https://renewgroups.com/renewplus/2026/10/10/221/', 13, 'nav_menu_item', '', 0),
(222, 0, '2026-10-10 12:22:05', '2026-10-10 12:22:05', ' ', '', '', 'publish', 'closed', 'closed', '', '222', '', '', '2026-10-10 12:22:05', '2026-10-10 12:22:05', '', 0, 'https://renewgroups.com/renewplus/2026/10/10/222/', 14, 'nav_menu_item', '', 0),
(223, 0, '2026-10-10 12:22:05', '2026-10-10 12:22:05', ' ', '', '', 'publish', 'closed', 'closed', '', '223', '', '', '2026-10-10 12:22:05', '2026-10-10 12:22:05', '', 0, 'https://renewgroups.com/renewplus/2026/10/10/223/', 15, 'nav_menu_item', '', 0),
(224, 0, '2026-10-10 12:22:05', '2026-10-10 12:22:05', ' ', '', '', 'publish', 'closed', 'closed', '', '224', '', '', '2026-10-10 12:22:05', '2026-10-10 12:22:05', '', 0, 'https://renewgroups.com/renewplus/2026/10/10/224/', 16, 'nav_menu_item', '', 0),
(225, 0, '2026-10-10 12:22:05', '2026-10-10 12:22:05', ' ', '', '', 'publish', 'closed', 'closed', '', '225', '', '', '2026-10-10 12:22:05', '2026-10-10 12:22:05', '', 0, 'https://renewgroups.com/renewplus/2026/10/10/225/', 17, 'nav_menu_item', '', 0),
(226, 0, '2026-10-10 12:22:05', '2026-10-10 12:22:05', ' ', '', '', 'publish', 'closed', 'closed', '', '226', '', '', '2026-10-10 12:22:05', '2026-10-10 12:22:05', '', 0, 'https://renewgroups.com/renewplus/2026/10/10/226/', 18, 'nav_menu_item', '', 0),
(227, 0, '2026-10-10 12:22:05', '2026-10-10 12:22:05', '', 'Locations', '', 'publish', 'closed', 'closed', '', 'locations', '', '', '2026-10-12 04:30:57', '2026-10-12 04:30:57', '', 0, 'https://renewgroups.com/renewplus/2026/10/10/locations/', 20, 'nav_menu_item', '', 0),
(228, 0, '2026-10-10 12:22:05', '2026-10-10 12:22:05', ' ', '', '', 'publish', 'closed', 'closed', '', '228', '', '', '2026-10-10 12:22:05', '2026-10-10 12:22:05', '', 0, 'https://renewgroups.com/renewplus/2026/10/10/228/', 0, 'nav_menu_item', '', 0),
(229, 0, '2026-10-10 12:22:05', '2026-10-10 12:22:05', '', 'PRP Treatment', '', 'publish', 'closed', 'closed', '', 'prp-treatment-2', '', '', '2026-10-10 12:22:05', '2026-10-10 12:22:05', '', 0, 'https://renewgroups.com/renewplus/2026/10/10/prp-treatment-2/', 2, 'nav_menu_item', '', 0),
(230, 0, '2026-10-10 12:22:06', '2026-10-10 12:22:06', ' ', '', '', 'publish', 'closed', 'closed', '', '230', '', '', '2026-10-10 12:22:06', '2026-10-10 12:22:06', '', 0, 'https://renewgroups.com/renewplus/2026/10/10/230/', 3, 'nav_menu_item', '', 0),
(231, 0, '2026-10-10 12:22:06', '2026-10-10 12:22:06', ' ', '', '', 'publish', 'closed', 'closed', '', '231', '', '', '2026-10-10 12:22:06', '2026-10-10 12:22:06', '', 0, 'https://renewgroups.com/renewplus/2026/10/10/231/', 4, 'nav_menu_item', '', 0),
(232, 0, '2026-10-10 12:22:06', '2026-10-10 12:22:06', ' ', '', '', 'publish', 'closed', 'closed', '', '232', '', '', '2026-10-10 12:22:06', '2026-10-10 12:22:06', '', 0, 'https://renewgroups.com/renewplus/2026/10/10/232/', 5, 'nav_menu_item', '', 0),
(233, 0, '2026-10-10 12:22:06', '2026-10-10 12:22:06', ' ', '', '', 'publish', 'closed', 'closed', '', '233', '', '', '2026-10-10 12:22:06', '2026-10-10 12:22:06', '', 0, 'https://renewgroups.com/renewplus/2026/10/10/233/', 6, 'nav_menu_item', '', 0),
(234, 0, '2026-10-10 12:22:06', '2026-10-10 12:22:06', ' ', '', '', 'publish', 'closed', 'closed', '', '234', '', '', '2026-10-10 12:22:06', '2026-10-10 12:22:06', '', 0, 'https://renewgroups.com/renewplus/2026/10/10/234/', 0, 'nav_menu_item', '', 0),
(235, 0, '2026-10-10 12:22:06', '2026-10-10 12:22:06', ' ', '', '', 'publish', 'closed', 'closed', '', '235', '', '', '2026-10-10 12:22:06', '2026-10-10 12:22:06', '', 0, 'https://renewgroups.com/renewplus/2026/10/10/235/', 2, 'nav_menu_item', '', 0),
(236, 0, '2026-10-10 12:22:06', '2026-10-10 12:22:06', ' ', '', '', 'publish', 'closed', 'closed', '', '236', '', '', '2026-10-10 12:22:06', '2026-10-10 12:22:06', '', 0, 'https://renewgroups.com/renewplus/2026/10/10/236/', 3, 'nav_menu_item', '', 0),
(237, 0, '2026-10-10 12:22:06', '2026-10-10 12:22:06', ' ', '', '', 'publish', 'closed', 'closed', '', '237', '', '', '2026-10-10 12:22:06', '2026-10-10 12:22:06', '', 0, 'https://renewgroups.com/renewplus/2026/10/10/237/', 4, 'nav_menu_item', '', 0),
(238, 0, '2026-10-10 12:22:06', '2026-10-10 12:22:06', ' ', '', '', 'publish', 'closed', 'closed', '', '238', '', '', '2026-10-10 12:22:06', '2026-10-10 12:22:06', '', 0, 'https://renewgroups.com/renewplus/2026/10/10/238/', 5, 'nav_menu_item', '', 0),
(239, 0, '2026-10-10 12:22:06', '2026-10-10 12:22:06', '', 'About', '', 'publish', 'closed', 'closed', '', 'about-2', '', '', '2026-10-10 12:22:06', '2026-10-10 12:22:06', '', 0, 'https://renewgroups.com/renewplus/2026/10/10/about-2/', 0, 'nav_menu_item', '', 0),
(240, 0, '2026-10-10 12:22:06', '2026-10-10 12:22:06', '', 'Clinics', '', 'publish', 'closed', 'closed', '', 'clinics', '', '', '2026-10-10 12:22:06', '2026-10-10 12:22:06', '', 0, 'https://renewgroups.com/renewplus/2026/10/10/clinics/', 2, 'nav_menu_item', '', 0),
(241, 0, '2026-10-10 12:22:06', '2026-10-10 12:22:06', ' ', '', '', 'publish', 'closed', 'closed', '', '241', '', '', '2026-10-10 12:22:06', '2026-10-10 12:22:06', '', 0, 'https://renewgroups.com/renewplus/2026/10/10/241/', 3, 'nav_menu_item', '', 0),
(242, 0, '2026-10-10 12:22:06', '2026-10-10 12:22:06', ' ', '', '', 'publish', 'closed', 'closed', '', '242', '', '', '2026-10-10 12:22:06', '2026-10-10 12:22:06', '', 0, 'https://renewgroups.com/renewplus/2026/10/10/242/', 4, 'nav_menu_item', '', 0),
(243, 0, '2026-10-10 12:22:06', '2026-10-10 12:22:06', ' ', '', '', 'publish', 'closed', 'closed', '', '243', '', '', '2026-10-10 12:22:06', '2026-10-10 12:22:06', '', 0, 'https://renewgroups.com/renewplus/2026/10/10/243/', 5, 'nav_menu_item', '', 0),
(244, 1, '2026-10-10 12:25:24', '0000-00-00 00:00:00', '', 'Auto Draft', '', 'auto-draft', 'closed', 'closed', '', '', '', '', '2026-10-10 12:25:24', '0000-00-00 00:00:00', '', 0, 'https://renewgroups.com/renewplus/?post_type=renewplus_enquiry&p=244', 0, 'renewplus_enquiry', '', 0),
(245, 0, '2026-10-10 12:28:31', '2026-10-10 12:28:31', '', 'Login', '', 'publish', 'closed', 'closed', '', 'login', '', '', '2026-10-10 12:28:31', '2026-10-10 12:28:31', '', 0, 'https://renewgroups.com/renewplus/login/', 0, 'page', '', 0),
(246, 0, '2026-10-12 04:21:00', '2026-10-12 04:21:00', '<p>Acne doesn’t always end when the breakouts stop. Scars, dark spots and uneven texture can be treated too.</p>', 'Clear Your Skin with Acne and Scar Treatment in Bengaluru', 'Acne doesn’t always end when the breakouts stop. Scars, dark spots and uneven texture can be treated too.', 'publish', 'open', 'open', '', 'acne-and-scar-treatment-in-bengaluru', '', '', '2026-10-12 04:29:00', '2026-10-12 04:29:00', '', 0, 'https://renewgroups.com/renewplus/2026/10/12/acne-and-scar-treatment-in-bengaluru/', 0, 'post', '', 0),
(247, 0, '2026-10-12 04:22:00', '2026-10-12 04:22:00', '<p>What to expect from a safe, professional wart removal procedure and how to care for your skin afterwards.</p>', 'Remove Unwanted Warts with Expert Wart Removal in Bengaluru', 'What to expect from a safe, professional wart removal procedure and how to care for your skin afterwards.', 'publish', 'open', 'open', '', 'wart-removal-in-bengaluru', '', '', '2026-10-12 04:29:00', '2026-10-12 04:29:00', '', 0, 'https://renewgroups.com/renewplus/2026/10/12/wart-removal-in-bengaluru/', 0, 'post', '', 0),
(248, 0, '2026-10-12 04:23:00', '2026-10-12 04:23:00', '<p>Tackle dull skin, acne scars and pigmentation with a professional chemical peel.</p>', 'Reveal Healthier Skin with Chemical Peel Treatment in Bengaluru', 'Tackle dull skin, acne scars and pigmentation with a professional chemical peel.', 'publish', 'open', 'open', '', 'chemical-peel-treatment-in-bengaluru', '', '', '2026-10-12 04:29:00', '2026-10-12 04:29:00', '', 0, 'https://renewgroups.com/renewplus/2026/10/12/chemical-peel-treatment-in-bengaluru/', 0, 'post', '', 0),
(249, 0, '2026-10-12 04:24:00', '2026-10-12 04:24:00', '<p>Acne, pigmentation, acne scars, uneven skin tone and excess oiliness – how an expert skin consultation can help.</p>', 'Skin Doctor in Tiruvallur: Expert Care for Acne, Pigmentation &amp; Skin Concerns', 'Acne, pigmentation, acne scars, uneven skin tone and excess oiliness – how an expert skin consultation can help.', 'publish', 'open', 'open', '', 'skin-doctor-in-tiruvallur', '', '', '2026-10-12 04:29:00', '2026-10-12 04:29:00', '', 0, 'https://renewgroups.com/renewplus/2026/10/12/skin-doctor-in-tiruvallur/', 0, 'post', '', 0),
(250, 0, '2026-10-12 04:25:00', '2026-10-12 04:25:00', '<p>Thinning hair and hairline concerns – an introduction to QR678 treatment and who it is for.</p>', 'Take the First Step Towards Healthier Hair with QR678 Treatment in Bengaluru', 'Thinning hair and hairline concerns – an introduction to QR678 treatment and who it is for.', 'publish', 'open', 'open', '', 'qr-678-treatment-in-bengaluru', '', '', '2026-10-12 04:29:00', '2026-10-12 04:29:00', '', 0, 'https://renewgroups.com/renewplus/2026/10/12/qr-678-treatment-in-bengaluru/', 0, 'post', '', 0),
(251, 0, '2026-10-12 04:26:00', '2026-10-12 04:26:00', '<p>Sudden hair loss and patchy bald spots – understanding alopecia and the treatments that can help.</p>', 'Manage Hair Loss with Alopecia Treatment in Bengaluru', 'Sudden hair loss and patchy bald spots – understanding alopecia and the treatments that can help.', 'publish', 'open', 'open', '', 'alopecia-treatment-in-bengaluru', '', '', '2026-10-12 04:29:00', '2026-10-12 04:29:00', '', 0, 'https://renewgroups.com/renewplus/2026/10/12/alopecia-treatment-in-bengaluru/', 0, 'post', '', 0),
(252, 0, '2026-10-12 04:27:00', '2026-10-12 04:27:00', '<p>Hair loss solutions and non-surgical treatment options to help you restore healthier, fuller hair.</p>', 'Restore Healthier Hair with Exosome Hair Treatment in Bengaluru', 'Hair loss solutions and non-surgical treatment options to help you restore healthier, fuller hair.', 'publish', 'open', 'open', '', 'exosome-hair-treatment-in-bengaluru', '', '', '2026-10-12 04:29:00', '2026-10-12 04:29:00', '', 0, 'https://renewgroups.com/renewplus/2026/10/12/exosome-hair-treatment-in-bengaluru/', 0, 'post', '', 0),
(253, 0, '2026-10-12 04:27:59', '2026-10-12 04:27:59', '<p>PRP and GFC are both non-surgical treatments that support hair growth and reduce hair fall, but they work differently.</p>', 'PRP vs GFC for Hair Fall: Which Is Better? Differences &amp; Benefits', 'PRP and GFC are both non-surgical treatments that support hair growth and reduce hair fall, but they work differently.', 'publish', 'open', 'open', '', 'prp-vs-gfc-for-hair-fall', '', '', '2026-10-12 04:28:59', '2026-10-12 04:28:59', '', 0, 'https://renewgroups.com/renewplus/2026/10/12/prp-vs-gfc-for-hair-fall/', 0, 'post', '', 0),
(254, 0, '2026-10-12 04:28:59', '2026-10-12 04:28:59', '<p>Hair thinning can start gradually – more hair on the pillow, a wider parting or a receding hairline. Here is what to know before GFC treatment.</p>', 'Exosome GFC Hair Regrowth in Madurai: What You Should Know Before Treatment', 'Hair thinning can start gradually – more hair on the pillow, a wider parting or a receding hairline. Here is what to know before GFC treatment.', 'publish', 'open', 'open', '', 'exosome-gfc-hair-regrowth-in-madurai-what-you-should-know-before-treatment', '', '', '2026-10-12 04:28:59', '2026-10-12 04:28:59', '', 0, 'https://renewgroups.com/renewplus/2026/10/12/exosome-gfc-hair-regrowth-in-madurai-what-you-should-know-before-treatment/', 0, 'post', '', 0),
(255, 0, '2026-10-12 04:28:50', '2026-10-12 04:28:50', '', 'Blogs', '', 'publish', 'closed', 'closed', '', 'blogs', '', '', '2026-10-12 04:28:50', '2026-10-12 04:28:50', '', 0, 'https://renewgroups.com/renewplus/blogs/', 0, 'page', '', 0),
(256, 0, '2026-10-12 04:28:59', '2026-10-12 04:28:59', '<p>Hair thinning can start gradually – more hair on the pillow, a wider parting or a receding hairline. Here is what to know before GFC treatment.</p>', 'Exosome GFC Hair Regrowth in Madurai: What You Should Know Before Treatment', 'Hair thinning can start gradually – more hair on the pillow, a wider parting or a receding hairline. Here is what to know before GFC treatment.', 'inherit', 'closed', 'closed', '', '254-revision-v1', '', '', '2026-10-12 04:28:59', '2026-10-12 04:28:59', '', 254, 'https://renewgroups.com/renewplus/?p=256', 0, 'revision', '', 0),
(257, 0, '2026-10-12 04:28:59', '2026-10-12 04:28:59', '<p>PRP and GFC are both non-surgical treatments that support hair growth and reduce hair fall, but they work differently.</p>', 'PRP vs GFC for Hair Fall: Which Is Better? Differences &amp; Benefits', 'PRP and GFC are both non-surgical treatments that support hair growth and reduce hair fall, but they work differently.', 'inherit', 'closed', 'closed', '', '253-revision-v1', '', '', '2026-10-12 04:28:59', '2026-10-12 04:28:59', '', 253, 'https://renewgroups.com/renewplus/?p=257', 0, 'revision', '', 0),
(258, 0, '2026-10-12 04:29:00', '2026-10-12 04:29:00', '<p>Hair loss solutions and non-surgical treatment options to help you restore healthier, fuller hair.</p>', 'Restore Healthier Hair with Exosome Hair Treatment in Bengaluru', 'Hair loss solutions and non-surgical treatment options to help you restore healthier, fuller hair.', 'inherit', 'closed', 'closed', '', '252-revision-v1', '', '', '2026-10-12 04:29:00', '2026-10-12 04:29:00', '', 252, 'https://renewgroups.com/renewplus/?p=258', 0, 'revision', '', 0),
(259, 0, '2026-10-12 04:29:00', '2026-10-12 04:29:00', '<p>Sudden hair loss and patchy bald spots – understanding alopecia and the treatments that can help.</p>', 'Manage Hair Loss with Alopecia Treatment in Bengaluru', 'Sudden hair loss and patchy bald spots – understanding alopecia and the treatments that can help.', 'inherit', 'closed', 'closed', '', '251-revision-v1', '', '', '2026-10-12 04:29:00', '2026-10-12 04:29:00', '', 251, 'https://renewgroups.com/renewplus/?p=259', 0, 'revision', '', 0),
(260, 0, '2026-10-12 04:29:00', '2026-10-12 04:29:00', '<p>Thinning hair and hairline concerns – an introduction to QR678 treatment and who it is for.</p>', 'Take the First Step Towards Healthier Hair with QR678 Treatment in Bengaluru', 'Thinning hair and hairline concerns – an introduction to QR678 treatment and who it is for.', 'inherit', 'closed', 'closed', '', '250-revision-v1', '', '', '2026-10-12 04:29:00', '2026-10-12 04:29:00', '', 250, 'https://renewgroups.com/renewplus/?p=260', 0, 'revision', '', 0),
(261, 0, '2026-10-12 04:29:00', '2026-10-12 04:29:00', '<p>Acne, pigmentation, acne scars, uneven skin tone and excess oiliness – how an expert skin consultation can help.</p>', 'Skin Doctor in Tiruvallur: Expert Care for Acne, Pigmentation &amp; Skin Concerns', 'Acne, pigmentation, acne scars, uneven skin tone and excess oiliness – how an expert skin consultation can help.', 'inherit', 'closed', 'closed', '', '249-revision-v1', '', '', '2026-10-12 04:29:00', '2026-10-12 04:29:00', '', 249, 'https://renewgroups.com/renewplus/?p=261', 0, 'revision', '', 0),
(262, 0, '2026-10-12 04:29:00', '2026-10-12 04:29:00', '<p>Tackle dull skin, acne scars and pigmentation with a professional chemical peel.</p>', 'Reveal Healthier Skin with Chemical Peel Treatment in Bengaluru', 'Tackle dull skin, acne scars and pigmentation with a professional chemical peel.', 'inherit', 'closed', 'closed', '', '248-revision-v1', '', '', '2026-10-12 04:29:00', '2026-10-12 04:29:00', '', 248, 'https://renewgroups.com/renewplus/?p=262', 0, 'revision', '', 0),
(263, 0, '2026-10-12 04:29:00', '2026-10-12 04:29:00', '<p>What to expect from a safe, professional wart removal procedure and how to care for your skin afterwards.</p>', 'Remove Unwanted Warts with Expert Wart Removal in Bengaluru', 'What to expect from a safe, professional wart removal procedure and how to care for your skin afterwards.', 'inherit', 'closed', 'closed', '', '247-revision-v1', '', '', '2026-10-12 04:29:00', '2026-10-12 04:29:00', '', 247, 'https://renewgroups.com/renewplus/?p=263', 0, 'revision', '', 0),
(264, 0, '2026-10-12 04:29:00', '2026-10-12 04:29:00', '<p>Acne doesn’t always end when the breakouts stop. Scars, dark spots and uneven texture can be treated too.</p>', 'Clear Your Skin with Acne and Scar Treatment in Bengaluru', 'Acne doesn’t always end when the breakouts stop. Scars, dark spots and uneven texture can be treated too.', 'inherit', 'closed', 'closed', '', '246-revision-v1', '', '', '2026-10-12 04:29:00', '2026-10-12 04:29:00', '', 246, 'https://renewgroups.com/renewplus/?p=264', 0, 'revision', '', 0),
(265, 0, '2026-10-12 04:30:57', '2026-10-12 04:30:57', ' ', '', '', 'publish', 'closed', 'closed', '', '265', '', '', '2026-10-12 04:30:57', '2026-10-12 04:30:57', '', 0, 'https://renewgroups.com/renewplus/2026/10/12/265/', 19, 'nav_menu_item', '', 0),
(266, 1, '2026-10-12 08:33:19', '2026-10-12 08:33:19', 'tesr', 'Enquiry — saranya — 2026-10-12 08:33', '', 'private', 'closed', 'closed', '', 'enquiry-saranya-2026-10-12-0833', '', '', '2026-10-12 08:33:19', '2026-10-12 08:33:19', '', 0, 'https://renewgroups.com/renewplus/enquiry/enquiry-saranya-2026-10-12-0833/', 0, 'renewplus_enquiry', '', 0),
(267, 1, '2026-10-12 08:35:47', '2026-10-12 08:35:47', 'testst', 'Enquiry — saranya — 2026-10-12 08:35', '', 'private', 'closed', 'closed', '', 'enquiry-saranya-2026-10-12-0835', '', '', '2026-10-12 08:35:47', '2026-10-12 08:35:47', '', 0, 'https://renewgroups.com/renewplus/enquiry/enquiry-saranya-2026-10-12-0835/', 0, 'renewplus_enquiry', '', 0),
(268, 1, '2026-10-12 09:17:51', '2026-10-12 09:17:51', 'tets\n\nProposed city: Athikulam\nInvestment capacity: Below ₹25 lakh\nBackground: Existing clinic / salon owner', 'Enquiry — saranya — 2026-10-12 09:17', '', 'private', 'closed', 'closed', '', 'enquiry-saranya-2026-10-12-0917', '', '', '2026-10-12 09:17:51', '2026-10-12 09:17:51', '', 0, 'https://renewgroups.com/renewplus/enquiry/enquiry-saranya-2026-10-12-0917/', 0, 'renewplus_enquiry', '', 0),
(269, 1, '2026-10-12 09:31:47', '2026-10-12 09:31:47', 'test\n\nProposed city: Athikulam\nInvestment capacity: Below ₹25 lakh\nBackground: Existing clinic / salon owner', 'Enquiry - saranya - 2026-10-12 09:31', '', 'private', 'closed', 'closed', '', 'enquiry-saranya-2026-10-12-0931', '', '', '2026-10-12 09:31:47', '2026-10-12 09:31:47', '', 0, 'https://renewgroups.com/renewplus/enquiry/enquiry-saranya-2026-10-12-0931/', 0, 'renewplus_enquiry', '', 0),
(270, 1, '2026-10-12 09:45:44', '2026-10-12 09:45:44', 'tests\n\nProposed city: Athikulam\nInvestment capacity: Below ₹25 lakh\nBackground: Doctor / medical professional', 'Enquiry - saranya - 2026-10-12 09:45', '', 'private', 'closed', 'closed', '', 'enquiry-saranya-2026-10-12-0945', '', '', '2026-10-12 09:45:44', '2026-10-12 09:45:44', '', 0, 'https://renewgroups.com/renewplus/enquiry/enquiry-saranya-2026-10-12-0945/', 0, 'renewplus_enquiry', '', 0),
(271, 1, '2026-10-12 09:50:42', '2026-10-12 09:50:42', 'tests\n\nProposed city: Athikulam\nInvestment capacity: Below ₹25 lakh\nBackground: Doctor / medical professional', 'Enquiry - saranya - 2026-10-12 09:50', '', 'private', 'closed', 'closed', '', 'enquiry-saranya-2026-10-12-0950', '', '', '2026-10-12 09:50:42', '2026-10-12 09:50:42', '', 0, 'https://renewgroups.com/renewplus/enquiry/enquiry-saranya-2026-10-12-0950/', 0, 'renewplus_enquiry', '', 0),
(272, 1, '2026-10-12 09:52:09', '2026-10-12 09:52:09', 'test\n\nProposed city: Athikulam\nInvestment capacity: Below ₹25 lakh\nBackground: Doctor / medical professional', 'Enquiry - saranya - 2026-10-12 09:52', '', 'private', 'closed', 'closed', '', 'enquiry-saranya-2026-10-12-0952', '', '', '2026-10-12 09:52:09', '2026-10-12 09:52:09', '', 0, 'https://renewgroups.com/renewplus/enquiry/enquiry-saranya-2026-10-12-0952/', 0, 'renewplus_enquiry', '', 0),
(273, 0, '2026-10-12 10:07:06', '2026-10-12 10:07:06', '123213\n\nProposed city: Athikulam\nInvestment capacity: Below ₹25 lakh\nBackground: Doctor / medical professional', 'Enquiry - saranya - 2026-10-12 10:07', '', 'private', 'closed', 'closed', '', 'enquiry-saranya-2026-10-12-1007', '', '', '2026-10-12 10:07:06', '2026-10-12 10:07:06', '', 0, 'https://renewgroups.com/renewplus/?post_type=renewplus_enquiry&p=273', 0, 'renewplus_enquiry', '', 0),
(274, 0, '2026-10-12 10:09:30', '2026-10-12 10:09:30', 'testest\n\nProposed city: Athikulam\nInvestment capacity: Below ₹25 lakh\nBackground: Doctor / medical professional', 'Enquiry - saranya - 2026-10-12 10:09', '', 'private', 'closed', 'closed', '', 'enquiry-saranya-2026-10-12-1009', '', '', '2026-10-12 10:09:30', '2026-10-12 10:09:30', '', 0, 'https://renewgroups.com/renewplus/?post_type=renewplus_enquiry&p=274', 0, 'renewplus_enquiry', '', 0),
(275, 0, '2026-10-12 10:10:24', '2026-10-12 10:10:24', 'teteststststs\n\nProposed city: Athikulam\nInvestment capacity: Below ₹25 lakh\nBackground: Doctor / medical professional', 'Enquiry - saranya - 2026-10-12 10:10', '', 'private', 'closed', 'closed', '', 'enquiry-saranya-2026-10-12-1010', '', '', '2026-10-12 10:10:24', '2026-10-12 10:10:24', '', 0, 'https://renewgroups.com/renewplus/?post_type=renewplus_enquiry&p=275', 0, 'renewplus_enquiry', '', 0),
(277, 1, '2026-10-12 10:30:10', '2026-10-12 10:30:10', '[renewplus_awards limit="24"]', 'Awards', 'Recognition for hair restoration and aesthetic care, built on results patients can see.', 'inherit', 'closed', 'closed', '', '194-revision-v1', '', '', '2026-10-12 10:30:10', '2026-10-12 10:30:10', '', 194, 'https://renewgroups.com/renewplus/?p=277', 0, 'revision', '', 0),
(278, 1, '2026-10-12 10:31:46', '2026-10-12 10:31:46', 'tettss', 'Enquiry - saranya - 2026-10-12 10:31', '', 'private', 'closed', 'closed', '', 'enquiry-saranya-2026-10-12-1031', '', '', '2026-10-12 10:31:46', '2026-10-12 10:31:46', '', 0, 'https://renewgroups.com/renewplus/enquiry/enquiry-saranya-2026-10-12-1031/', 0, 'renewplus_enquiry', '', 0),
(279, 1, '2026-10-12 11:42:23', '2026-10-12 11:42:23', '', 'chennai', '', 'inherit', 'open', 'closed', '', 'chennai-2', '', '', '2026-10-12 11:42:23', '2026-10-12 11:42:23', '', 174, 'https://renewgroups.com/renewplus/wp-content/uploads/2026/10/chennai.png', 0, 'attachment', 'image/png', 0),
(280, 1, '2026-10-12 11:42:24', '2026-10-12 11:42:24', '', 'bangalore', '', 'inherit', 'open', 'closed', '', 'bangalore', '', '', '2026-10-12 11:42:24', '2026-10-12 11:42:24', '', 174, 'https://renewgroups.com/renewplus/wp-content/uploads/2026/10/bangalore.png', 0, 'attachment', 'image/png', 0),
(281, 1, '2026-10-12 11:42:25', '2026-10-12 11:42:25', '', 'thiruvallur', '', 'inherit', 'open', 'closed', '', 'thiruvallur-2', '', '', '2026-10-12 11:42:25', '2026-10-12 11:42:25', '', 174, 'https://renewgroups.com/renewplus/wp-content/uploads/2026/10/thiruvallur.png', 0, 'attachment', 'image/png', 0),
(282, 1, '2026-10-12 11:42:26', '2026-10-12 11:42:26', '', 'Tirunelveli', '', 'inherit', 'open', 'closed', '', 'tirunelveli-2', '', '', '2026-10-12 11:42:26', '2026-10-12 11:42:26', '', 174, 'https://renewgroups.com/renewplus/wp-content/uploads/2026/10/Tirunelveli.png', 0, 'attachment', 'image/png', 0),
(283, 1, '2026-10-12 11:42:27', '2026-10-12 11:42:27', '', 'tanjavur', '', 'inherit', 'open', 'closed', '', 'tanjavur', '', '', '2026-10-12 11:42:27', '2026-10-12 11:42:27', '', 174, 'https://renewgroups.com/renewplus/wp-content/uploads/2026/10/tanjavur.png', 0, 'attachment', 'image/png', 0),
(284, 1, '2026-10-12 11:42:28', '2026-10-12 11:42:28', '', 'trichy', '', 'inherit', 'open', 'closed', '', 'trichy-2', '', '', '2026-10-12 11:42:28', '2026-10-12 11:42:28', '', 174, 'https://renewgroups.com/renewplus/wp-content/uploads/2026/10/trichy.png', 0, 'attachment', 'image/png', 0),
(285, 1, '2026-10-12 11:42:29', '2026-10-12 11:42:29', '', 'tiruppur', '', 'inherit', 'open', 'closed', '', 'tiruppur-2', '', '', '2026-10-12 11:42:29', '2026-10-12 11:42:29', '', 174, 'https://renewgroups.com/renewplus/wp-content/uploads/2026/10/tiruppur.png', 0, 'attachment', 'image/png', 0) ;

#
# End of data contents of table `rp_posts`
# --------------------------------------------------------



#
# Delete any existing table `rp_term_relationships`
#

DROP TABLE IF EXISTS `rp_term_relationships`;


#
# Table structure of table `rp_term_relationships`
#

CREATE TABLE `rp_term_relationships` (
  `object_id` bigint unsigned NOT NULL DEFAULT '0',
  `term_taxonomy_id` bigint unsigned NOT NULL DEFAULT '0',
  `term_order` int NOT NULL DEFAULT '0',
  PRIMARY KEY (`object_id`,`term_taxonomy_id`),
  KEY `term_taxonomy_id` (`term_taxonomy_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;


#
# Data contents of table `rp_term_relationships`
#
INSERT INTO `rp_term_relationships` ( `object_id`, `term_taxonomy_id`, `term_order`) VALUES
(1, 1, 0),
(9, 2, 0),
(153, 3, 0),
(154, 3, 0),
(155, 3, 0),
(156, 3, 0),
(157, 3, 0),
(158, 3, 0),
(159, 4, 0),
(160, 4, 0),
(161, 4, 0),
(162, 4, 0),
(163, 4, 0),
(179, 5, 0),
(180, 5, 0),
(181, 6, 0),
(182, 6, 0),
(196, 7, 0),
(197, 7, 0),
(198, 8, 0),
(199, 8, 0),
(200, 8, 0),
(201, 8, 0),
(202, 9, 0),
(203, 9, 0),
(204, 10, 0),
(205, 10, 0),
(206, 10, 0),
(207, 11, 0),
(209, 12, 0),
(210, 12, 0),
(211, 12, 0),
(212, 12, 0),
(213, 12, 0),
(214, 12, 0),
(215, 12, 0),
(216, 12, 0),
(217, 12, 0),
(218, 12, 0),
(219, 12, 0),
(220, 12, 0),
(221, 12, 0),
(222, 12, 0),
(223, 12, 0),
(224, 12, 0),
(225, 12, 0),
(226, 12, 0),
(227, 12, 0),
(228, 13, 0),
(229, 13, 0),
(230, 13, 0),
(231, 13, 0),
(232, 13, 0),
(233, 13, 0),
(234, 14, 0),
(235, 14, 0),
(236, 14, 0),
(237, 14, 0),
(238, 14, 0),
(239, 15, 0),
(240, 15, 0),
(241, 15, 0),
(242, 15, 0),
(243, 15, 0),
(246, 17, 0),
(247, 17, 0),
(248, 17, 0),
(249, 17, 0),
(250, 16, 0),
(251, 16, 0),
(252, 16, 0),
(253, 16, 0),
(254, 16, 0),
(265, 12, 0) ;

#
# End of data contents of table `rp_term_relationships`
# --------------------------------------------------------



#
# Delete any existing table `rp_term_taxonomy`
#

DROP TABLE IF EXISTS `rp_term_taxonomy`;


#
# Table structure of table `rp_term_taxonomy`
#

CREATE TABLE `rp_term_taxonomy` (
  `term_taxonomy_id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `term_id` bigint unsigned NOT NULL DEFAULT '0',
  `taxonomy` varchar(32) COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `description` longtext COLLATE utf8mb4_unicode_520_ci NOT NULL,
  `parent` bigint unsigned NOT NULL DEFAULT '0',
  `count` bigint NOT NULL DEFAULT '0',
  PRIMARY KEY (`term_taxonomy_id`),
  UNIQUE KEY `term_id_taxonomy` (`term_id`,`taxonomy`),
  KEY `taxonomy` (`taxonomy`)
) ENGINE=InnoDB AUTO_INCREMENT=18 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;


#
# Data contents of table `rp_term_taxonomy`
#
INSERT INTO `rp_term_taxonomy` ( `term_taxonomy_id`, `term_id`, `taxonomy`, `description`, `parent`, `count`) VALUES
(1, 1, 'category', '', 0, 1),
(2, 2, 'wp_theme', '', 0, 1),
(3, 3, 'renewplus_treatment_category', '', 0, 6),
(4, 4, 'renewplus_treatment_category', '', 0, 5),
(5, 5, 'renewplus_result_category', '', 0, 2),
(6, 6, 'renewplus_result_category', '', 0, 2),
(7, 7, 'renewplus_gallery_category', '', 0, 2),
(8, 8, 'renewplus_gallery_category', '', 0, 4),
(9, 9, 'renewplus_gallery_category', '', 0, 2),
(10, 10, 'renewplus_gallery_category', '', 0, 3),
(11, 11, 'renewplus_gallery_category', '', 0, 1),
(12, 12, 'nav_menu', '', 0, 20),
(13, 13, 'nav_menu', '', 0, 6),
(14, 14, 'nav_menu', '', 0, 5),
(15, 15, 'nav_menu', '', 0, 5),
(16, 16, 'category', 'Hair loss, regrowth and restoration: expert answers before you start treatment.', 0, 5),
(17, 17, 'category', 'Acne, pigmentation and skin rejuvenation: what works and what to expect.', 0, 4) ;

#
# End of data contents of table `rp_term_taxonomy`
# --------------------------------------------------------



#
# Delete any existing table `rp_termmeta`
#

DROP TABLE IF EXISTS `rp_termmeta`;


#
# Table structure of table `rp_termmeta`
#

CREATE TABLE `rp_termmeta` (
  `meta_id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `term_id` bigint unsigned NOT NULL DEFAULT '0',
  `meta_key` varchar(255) COLLATE utf8mb4_unicode_520_ci DEFAULT NULL,
  `meta_value` longtext COLLATE utf8mb4_unicode_520_ci,
  PRIMARY KEY (`meta_id`),
  KEY `term_id` (`term_id`),
  KEY `meta_key` (`meta_key`(191))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;


#
# Data contents of table `rp_termmeta`
#

#
# End of data contents of table `rp_termmeta`
# --------------------------------------------------------



#
# Delete any existing table `rp_terms`
#

DROP TABLE IF EXISTS `rp_terms`;


#
# Table structure of table `rp_terms`
#

CREATE TABLE `rp_terms` (
  `term_id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(200) COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `slug` varchar(200) COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `term_group` bigint NOT NULL DEFAULT '0',
  PRIMARY KEY (`term_id`),
  KEY `slug` (`slug`(191)),
  KEY `name` (`name`(191))
) ENGINE=InnoDB AUTO_INCREMENT=18 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;


#
# Data contents of table `rp_terms`
#
INSERT INTO `rp_terms` ( `term_id`, `name`, `slug`, `term_group`) VALUES
(1, 'Uncategorized', 'uncategorized', 0),
(2, 'renewplus-theme', 'renewplus-theme', 0),
(3, 'Hair', 'hair', 0),
(4, 'Skin', 'skin', 0),
(5, 'Hair', 'hair', 0),
(6, 'Skin', 'skin', 0),
(7, 'Hair Transplant', 'hair-transplant', 0),
(8, 'Hair Therapies', 'hair-therapies', 0),
(9, 'Acne &amp; Scars', 'acne-scars', 0),
(10, 'Skin Rejuvenation', 'skin-rejuvenation', 0),
(11, 'Laser &amp; Peels', 'laser-peels', 0),
(12, 'Header Menu', 'header-menu', 0),
(13, 'Footer Hair Treatments', 'footer-hair-treatments', 0),
(14, 'Footer Skin Treatments', 'footer-skin-treatments', 0),
(15, 'Footer Quick Links', 'footer-quick-links', 0),
(16, 'Hair Care', 'hair-care', 0),
(17, 'Skin Care', 'skin-care', 0) ;

#
# End of data contents of table `rp_terms`
# --------------------------------------------------------



#
# Delete any existing table `rp_usermeta`
#

DROP TABLE IF EXISTS `rp_usermeta`;


#
# Table structure of table `rp_usermeta`
#

CREATE TABLE `rp_usermeta` (
  `umeta_id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint unsigned NOT NULL DEFAULT '0',
  `meta_key` varchar(255) COLLATE utf8mb4_unicode_520_ci DEFAULT NULL,
  `meta_value` longtext COLLATE utf8mb4_unicode_520_ci,
  PRIMARY KEY (`umeta_id`),
  KEY `user_id` (`user_id`),
  KEY `meta_key` (`meta_key`(191))
) ENGINE=InnoDB AUTO_INCREMENT=29 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;


#
# Data contents of table `rp_usermeta`
#
INSERT INTO `rp_usermeta` ( `umeta_id`, `user_id`, `meta_key`, `meta_value`) VALUES
(1, 1, 'nickname', 'admin'),
(2, 1, 'first_name', ''),
(3, 1, 'last_name', ''),
(4, 1, 'description', ''),
(5, 1, 'rich_editing', 'true'),
(6, 1, 'syntax_highlighting', 'true'),
(7, 1, 'infinite_scrolling', 'true'),
(8, 1, 'comment_shortcuts', 'false'),
(9, 1, 'admin_color', 'modern'),
(10, 1, 'use_ssl', '0'),
(11, 1, 'show_admin_bar_front', 'true'),
(12, 1, 'locale', ''),
(13, 1, 'rp_capabilities', 'a:1:{s:13:"administrator";b:1;}'),
(14, 1, 'rp_user_level', '10'),
(15, 1, 'dismissed_wp_pointers', ''),
(16, 1, 'show_welcome_panel', '1'),
(17, 1, 'session_tokens', 'a:2:{s:64:"d3b37115722dcd8b8b5dbe9650551c7c49399be91f360fe106244c165465c2e0";a:4:{s:10:"expiration";i:1791784188;s:2:"ip";s:3:"::1";s:2:"ua";s:111:"Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/154.0.0.0 Safari/537.36";s:5:"login";i:1791611388;}s:64:"2bedf2a315b6e58fc9f9d0d8957f63db1c3faaa5cff3a186de0db0a0ee1abb66";a:4:{s:10:"expiration";i:1791951555;s:2:"ip";s:13:"192.168.0.150";s:2:"ua";s:111:"Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/154.0.0.0 Safari/537.36";s:5:"login";i:1791778755;}}'),
(18, 1, 'rp_dashboard_quick_press_last_post_id', '5'),
(19, 1, 'rp_persisted_preferences', 'a:3:{s:4:"core";a:2:{s:26:"isComplementaryAreaVisible";b:1;s:10:"openPanels";a:3:{i:0;s:11:"post-status";i:1;s:43:"taxonomy-panel-renewplus_treatment_category";i:2;s:41:"taxonomy-panel-renewplus_gallery_category";}}s:14:"core/edit-post";a:2:{s:12:"welcomeGuide";b:0;s:19:"metaBoxesMainIsOpen";b:1;}s:9:"_modified";s:24:"2026-10-12T10:24:25.872Z";}'),
(20, 1, 'rp_user-settings', 'libraryContent=browse&editor=tinymce'),
(21, 1, 'rp_user-settings-time', '1791794795'),
(22, 1, 'closedpostboxes_page', 'a:0:{}'),
(23, 1, 'metaboxhidden_page', 'a:0:{}'),
(24, 1, 'meta-box-order_page', 'a:3:{s:6:"normal";s:0:"";s:8:"advanced";s:30:"renewplus_service_page_content";s:4:"side";s:0:"";}'),
(25, 1, 'nav_menu_recently_edited', '12'),
(26, 1, 'managenav-menuscolumnshidden', 'a:5:{i:0;s:11:"link-target";i:1;s:11:"css-classes";i:2;s:3:"xfn";i:3;s:11:"description";i:4;s:15:"title-attribute";}'),
(27, 1, 'metaboxhidden_nav-menus', 'a:10:{i:0;s:33:"add-post-type-renewplus_treatment";i:1;s:30:"add-post-type-renewplus_clinic";i:2;s:30:"add-post-type-renewplus_result";i:3;s:29:"add-post-type-renewplus_slide";i:4;s:29:"add-post-type-renewplus_award";i:5;s:31:"add-post-type-renewplus_gallery";i:6;s:12:"add-post_tag";i:7;s:32:"add-renewplus_treatment_category";i:8;s:30:"add-renewplus_gallery_category";i:9;s:29:"add-renewplus_result_category";}'),
(28, 1, 'wp_mail_smtp_edu_notice_bar_dismissed', '1791789274') ;

#
# End of data contents of table `rp_usermeta`
# --------------------------------------------------------



#
# Delete any existing table `rp_users`
#

DROP TABLE IF EXISTS `rp_users`;


#
# Table structure of table `rp_users`
#

CREATE TABLE `rp_users` (
  `ID` bigint unsigned NOT NULL AUTO_INCREMENT,
  `user_login` varchar(60) COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `user_pass` varchar(255) COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `user_nicename` varchar(50) COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `user_email` varchar(100) COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `user_url` varchar(100) COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `user_registered` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `user_activation_key` varchar(255) COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `user_status` int NOT NULL DEFAULT '0',
  `display_name` varchar(250) COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  PRIMARY KEY (`ID`),
  KEY `user_login_key` (`user_login`),
  KEY `user_nicename` (`user_nicename`),
  KEY `user_email` (`user_email`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;


#
# Data contents of table `rp_users`
#
INSERT INTO `rp_users` ( `ID`, `user_login`, `user_pass`, `user_nicename`, `user_email`, `user_url`, `user_registered`, `user_activation_key`, `user_status`, `display_name`) VALUES
(1, 'admin', '$wp$2y$10$PjBGrj1jyLpOu5h3zYnpLuLylnQWLz3JnTaVMumR8r3lHvYvwYlIu', 'admin', 'dev@renewgroups.com', 'https://renewgroups.com/renewplus', '2026-10-10 05:49:38', '', 0, 'admin') ;

#
# End of data contents of table `rp_users`
# --------------------------------------------------------



#
# Delete any existing table `rp_wpforms_analytics_forms`
#

DROP TABLE IF EXISTS `rp_wpforms_analytics_forms`;


#
# Table structure of table `rp_wpforms_analytics_forms`
#

CREATE TABLE `rp_wpforms_analytics_forms` (
  `form_id` bigint unsigned NOT NULL,
  `period_date` date NOT NULL,
  `views` int unsigned NOT NULL DEFAULT '0',
  `unique_sessions` int unsigned NOT NULL DEFAULT '0',
  `submissions` int unsigned NOT NULL DEFAULT '0',
  PRIMARY KEY (`form_id`,`period_date`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;


#
# Data contents of table `rp_wpforms_analytics_forms`
#

#
# End of data contents of table `rp_wpforms_analytics_forms`
# --------------------------------------------------------



#
# Delete any existing table `rp_wpforms_analytics_snapshots`
#

DROP TABLE IF EXISTS `rp_wpforms_analytics_snapshots`;


#
# Table structure of table `rp_wpforms_analytics_snapshots`
#

CREATE TABLE `rp_wpforms_analytics_snapshots` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `form_id` bigint unsigned NOT NULL,
  `session_id` varchar(64) COLLATE utf8mb4_unicode_520_ci NOT NULL,
  `trigger_type` tinyint unsigned NOT NULL,
  `page_number` tinyint unsigned DEFAULT NULL,
  `form_visible` tinyint unsigned NOT NULL DEFAULT '0',
  `payload` longtext COLLATE utf8mb4_unicode_520_ci NOT NULL,
  `occurred_at` datetime NOT NULL,
  `processed` tinyint unsigned NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  KEY `idx_unprocessed` (`processed`,`occurred_at`),
  KEY `idx_session` (`session_id`,`form_id`,`trigger_type`),
  KEY `idx_form_date` (`form_id`,`processed`,`form_visible`,`occurred_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;


#
# Data contents of table `rp_wpforms_analytics_snapshots`
#

#
# End of data contents of table `rp_wpforms_analytics_snapshots`
# --------------------------------------------------------



#
# Delete any existing table `rp_wpforms_logs`
#

DROP TABLE IF EXISTS `rp_wpforms_logs`;


#
# Table structure of table `rp_wpforms_logs`
#

CREATE TABLE `rp_wpforms_logs` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `title` varchar(255) COLLATE utf8mb4_unicode_520_ci NOT NULL,
  `message` longtext COLLATE utf8mb4_unicode_520_ci NOT NULL,
  `types` varchar(255) COLLATE utf8mb4_unicode_520_ci NOT NULL,
  `create_at` datetime NOT NULL,
  `form_id` bigint DEFAULT NULL,
  `entry_id` bigint DEFAULT NULL,
  `user_id` bigint DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;


#
# Data contents of table `rp_wpforms_logs`
#

#
# End of data contents of table `rp_wpforms_logs`
# --------------------------------------------------------



#
# Delete any existing table `rp_wpforms_payment_meta`
#

DROP TABLE IF EXISTS `rp_wpforms_payment_meta`;


#
# Table structure of table `rp_wpforms_payment_meta`
#

CREATE TABLE `rp_wpforms_payment_meta` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `payment_id` bigint NOT NULL,
  `meta_key` varchar(255) COLLATE utf8mb4_unicode_520_ci DEFAULT NULL,
  `meta_value` longtext COLLATE utf8mb4_unicode_520_ci,
  PRIMARY KEY (`id`),
  KEY `payment_id` (`payment_id`),
  KEY `meta_key` (`meta_key`(191)),
  KEY `meta_value` (`meta_value`(191))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;


#
# Data contents of table `rp_wpforms_payment_meta`
#

#
# End of data contents of table `rp_wpforms_payment_meta`
# --------------------------------------------------------



#
# Delete any existing table `rp_wpforms_payments`
#

DROP TABLE IF EXISTS `rp_wpforms_payments`;


#
# Table structure of table `rp_wpforms_payments`
#

CREATE TABLE `rp_wpforms_payments` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `form_id` bigint NOT NULL,
  `status` varchar(10) COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `subtotal_amount` decimal(26,8) NOT NULL DEFAULT '0.00000000',
  `discount_amount` decimal(26,8) NOT NULL DEFAULT '0.00000000',
  `total_amount` decimal(26,8) NOT NULL DEFAULT '0.00000000',
  `currency` varchar(3) COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `entry_id` bigint NOT NULL DEFAULT '0',
  `gateway` varchar(20) COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `type` varchar(12) COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `mode` varchar(4) COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `transaction_id` varchar(40) COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `customer_id` varchar(40) COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `subscription_id` varchar(40) COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `subscription_status` varchar(10) COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `title` varchar(255) COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `date_created_gmt` datetime NOT NULL,
  `date_updated_gmt` datetime NOT NULL,
  `is_published` tinyint(1) NOT NULL DEFAULT '1',
  PRIMARY KEY (`id`),
  KEY `form_id` (`form_id`),
  KEY `status` (`status`(8)),
  KEY `total_amount` (`total_amount`),
  KEY `type` (`type`(8)),
  KEY `transaction_id` (`transaction_id`(32)),
  KEY `customer_id` (`customer_id`(32)),
  KEY `subscription_id` (`subscription_id`(32)),
  KEY `subscription_status` (`subscription_status`(8)),
  KEY `title` (`title`(64)),
  KEY `created_form` (`date_created_gmt`,`form_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;


#
# Data contents of table `rp_wpforms_payments`
#

#
# End of data contents of table `rp_wpforms_payments`
# --------------------------------------------------------



#
# Delete any existing table `rp_wpforms_product_events_queue`
#

DROP TABLE IF EXISTS `rp_wpforms_product_events_queue`;


#
# Table structure of table `rp_wpforms_product_events_queue`
#

CREATE TABLE `rp_wpforms_product_events_queue` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `event_name` varchar(64) COLLATE utf8mb4_unicode_520_ci NOT NULL,
  `event_context` varchar(20) COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT 'user',
  `properties` longtext COLLATE utf8mb4_unicode_520_ci,
  `occurred_at` datetime NOT NULL,
  PRIMARY KEY (`id`),
  KEY `occurred_at` (`occurred_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;


#
# Data contents of table `rp_wpforms_product_events_queue`
#

#
# End of data contents of table `rp_wpforms_product_events_queue`
# --------------------------------------------------------



#
# Delete any existing table `rp_wpforms_tasks_meta`
#

DROP TABLE IF EXISTS `rp_wpforms_tasks_meta`;


#
# Table structure of table `rp_wpforms_tasks_meta`
#

CREATE TABLE `rp_wpforms_tasks_meta` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `action` varchar(255) COLLATE utf8mb4_unicode_520_ci NOT NULL,
  `data` longtext COLLATE utf8mb4_unicode_520_ci NOT NULL,
  `date` datetime NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;


#
# Data contents of table `rp_wpforms_tasks_meta`
#
INSERT INTO `rp_wpforms_tasks_meta` ( `id`, `action`, `data`, `date`) VALUES
(1, 'wpforms_process_forms_locator_scan', 'W10=', '2026-10-12 07:12:02'),
(2, 'wpforms_process_purge_spam', 'W10=', '2026-10-12 07:12:02'),
(3, 'wpforms_dashboard_refresh_cache', 'W10=', '2026-10-12 07:12:02'),
(4, 'wpforms_analytics_aggregate', 'W10=', '2026-10-12 07:12:02'),
(5, 'wpforms_admin_addons_cache_update', 'W10=', '2026-10-12 07:13:13') ;

#
# End of data contents of table `rp_wpforms_tasks_meta`
# --------------------------------------------------------



#
# Delete any existing table `rp_wpmailsmtp_debug_events`
#

DROP TABLE IF EXISTS `rp_wpmailsmtp_debug_events`;


#
# Table structure of table `rp_wpmailsmtp_debug_events`
#

CREATE TABLE `rp_wpmailsmtp_debug_events` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `content` text COLLATE utf8mb4_unicode_520_ci,
  `initiator` text COLLATE utf8mb4_unicode_520_ci,
  `event_type` tinyint unsigned NOT NULL DEFAULT '0',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;


#
# Data contents of table `rp_wpmailsmtp_debug_events`
#

#
# End of data contents of table `rp_wpmailsmtp_debug_events`
# --------------------------------------------------------



#
# Delete any existing table `rp_wpmailsmtp_tasks_meta`
#

DROP TABLE IF EXISTS `rp_wpmailsmtp_tasks_meta`;


#
# Table structure of table `rp_wpmailsmtp_tasks_meta`
#

CREATE TABLE `rp_wpmailsmtp_tasks_meta` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `action` varchar(255) COLLATE utf8mb4_unicode_520_ci NOT NULL,
  `data` longtext COLLATE utf8mb4_unicode_520_ci NOT NULL,
  `date` datetime NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;


#
# Data contents of table `rp_wpmailsmtp_tasks_meta`
#

#
# End of data contents of table `rp_wpmailsmtp_tasks_meta`
# --------------------------------------------------------

#
# Add constraints back in and apply any alter data queries.
#

