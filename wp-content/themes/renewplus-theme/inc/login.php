<?php

/**
 * Branded wp-login.php and front-end login failure redirect.
 */
if (!defined('ABSPATH')) {
    exit;
}

/* Login: branded wp-login.php, and failed front-end logins return to the /login/ page. */
function renewplus_login_styles()
{
    $logo = renewplus_asset_url('brand/logo-renew.png');
    echo '<style>body.login{background:#f3faff}.login h1 a{background:url(' . esc_url($logo) . ') center/contain no-repeat;width:240px;height:70px}.login form{border:0;border-radius:18px;box-shadow:0 18px 50px rgba(10,60,110,.14)}.login .button-primary{background:#2ba660;border-color:#2ba660;border-radius:999px;padding:2px 18px}.login .button-primary:hover{background:#1f8a4e;border-color:#1f8a4e}.login #nav a,.login #backtoblog a{color:#0a4a88}</style>';
}
add_action('login_enqueue_scripts', 'renewplus_login_styles');
add_filter('login_headerurl', function () {
    return home_url('/');
});
add_filter('login_headertext', function () {
    return get_bloginfo('name');
});
function renewplus_login_failed($username)
{
    $ref = wp_get_referer();
    if ($ref && !strstr($ref, 'wp-login') && !strstr($ref, 'wp-admin') && strpos($ref, home_url('/login')) === 0) {
        wp_safe_redirect(add_query_arg('login', 'failed', home_url('/login/')));
        exit;
    }
}
add_action('wp_login_failed', 'renewplus_login_failed');
