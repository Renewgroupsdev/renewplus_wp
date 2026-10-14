<?php
/**
 * The base configuration for WordPress
 *
 * The wp-config.php creation script uses this file during the installation.
 * You don't have to use the website, you can copy this file to "wp-config.php"
 * and fill in the values.
 *
 * This file contains the following configurations:
 *
 * * Database settings
 * * Secret keys
 * * Database table prefix
 * * ABSPATH
 *
 * @link https://developer.wordpress.org/advanced-administration/wordpress/wp-config/
 *
 * @package WordPress
 */

// ** Database settings - You can get this info from your web host ** //
/** The name of the database for WordPress */
define( 'DB_NAME', 'renewplus_wp' );

/** Database username */
define( 'DB_USER', 'root' );

/** Database password */
define( 'DB_PASSWORD', '' );

/** Database hostname */
define( 'DB_HOST', 'localhost' );

/** Database charset to use in creating database tables. */
define( 'DB_CHARSET', 'utf8mb4' );

/** The database collate type. Don't change this if in doubt. */
define( 'DB_COLLATE', '' );

/**#@+
 * Authentication unique keys and salts.
 *
 * Change these to different unique phrases! You can generate these using
 * the {@link https://api.wordpress.org/secret-key/1.1/salt/ WordPress.org secret-key service}.
 *
 * You can change these at any point in time to invalidate all existing cookies.
 * This will force all users to have to log in again.
 *
 * @since 2.6.0
 */
define( 'AUTH_KEY',         'kv!>lJGTnnz[dAQ0N|{~S#U_5Yi#/<iA@E6ke&NoR|DRFBZgD/:Ed_o/}T.1)cD1' );
define( 'SECURE_AUTH_KEY',  '`JXGXK&teVY^sPOS&JDzoa_s<clwnvmEx8Cs:68$6|l3jaWX@=7skj2x-7<}Pb7]' );
define( 'LOGGED_IN_KEY',    'LXhCaS&}Ed;9W64TA7}gjNQO8s#p;+|T|2-[ISIobPiMmjP3O{U!KEUBGchMxa|5' );
define( 'NONCE_KEY',        'p[GD2jB#pJVPg7aq#A_k$^Oa)&7bm(VuIn5L<;lsP5*lusF2p#bFG]:ZA]A1)dmH' );
define( 'AUTH_SALT',        '/ILO~9cq!uB@$*5IdmMcGrc0Y|;e1P(^R9_$v~J>;8bhK|:K1DR16;mt5-4-R2/r' );
define( 'SECURE_AUTH_SALT', 'Uz]0-;cp6FwXT+fiY)Vn7BIwQ?LeBgTmj?SNf}lA]DT6GHF`NWO#tlAa;Q!6Uo;Y' );
define( 'LOGGED_IN_SALT',   't1a-.5Hs0Z=ad-yuHGYj79$f,2s/t=2nb|*5yieFbBy(4>GxB){3AKS8QGARB{N9' );
define( 'NONCE_SALT',       '@2q7U<ao[1@--u!560$U`7WtjnrqGDa6zj<!]DiMgsR0Og<EkT3)INJSYTy,#Tz{' );

/**#@-*/

/**
 * WordPress database table prefix.
 *
 * You can have multiple installations in one database if you give each
 * a unique prefix. Only numbers, letters, and underscores please!
 *
 * At the installation time, database tables are created with the specified prefix.
 * Changing this value after WordPress is installed will make your site think
 * it has not been installed.
 *
 * @link https://developer.wordpress.org/advanced-administration/wordpress/wp-config/#table-prefix
 */
$table_prefix = 'rp_';

/**
 * For developers: WordPress debugging mode.
 *
 * Change this to true to enable the display of notices during development.
 * It is strongly recommended that plugin and theme developers use WP_DEBUG
 * in their development environments.
 *
 * For information on other constants that can be used for debugging,
 * visit the documentation.
 *
 * @link https://developer.wordpress.org/advanced-administration/debug/debug-wordpress/
 */
define( 'WP_DEBUG', false );

/* Add any custom values between this line and the "stop editing" line. */



/* That's all, stop editing! Happy publishing. */

/** Absolute path to the WordPress directory. */
if ( ! defined( 'ABSPATH' ) ) {
	define( 'ABSPATH', __DIR__ . '/' );
}

/** Sets up WordPress vars and included files. */
require_once ABSPATH . 'wp-settings.php';
