<?php

/**
 * Admin bar Clear Cache button.
 */
if (!defined('ABSPATH')) {
    exit;
}

/* Admin bar "Clear Cache": deletes the wp-content/cache folder (live server cache plugins recreate it). */
function renewplus_clear_cache_folder()
{
    $dir = wp_normalize_path(WP_CONTENT_DIR . '/cache');
    if (!is_dir($dir) || is_link($dir) || basename($dir) !== 'cache' || strpos($dir, wp_normalize_path(WP_CONTENT_DIR) . '/') !== 0)
        return false;
    $it = new RecursiveIteratorIterator(new RecursiveDirectoryIterator($dir, FilesystemIterator::SKIP_DOTS), RecursiveIteratorIterator::CHILD_FIRST);
    foreach ($it as $f)
        $f->isDir() && !$f->isLink() ? @rmdir($f->getPathname()) : @unlink($f->getPathname());
    return @rmdir($dir);
}
add_action('admin_bar_menu', function ($bar) {
    if (!current_user_can('manage_options'))
        return;
    $bar->add_node(array('id' => 'renewplus-clear-cache', 'title' => 'Clear Cache', 'href' => wp_nonce_url(admin_url('admin-post.php?action=renewplus_clear_cache'), 'renewplus_clear_cache')));
}, 100);
add_action('admin_post_renewplus_clear_cache', function () {
    if (!current_user_can('manage_options') || !check_admin_referer('renewplus_clear_cache'))
        wp_die('Not allowed.', 403);
    $had = is_dir(WP_CONTENT_DIR . '/cache');
    $ok = renewplus_clear_cache_folder();
    wp_safe_redirect(add_query_arg('rp_cache', !$had ? 'none' : ($ok ? 'cleared' : 'failed'), wp_get_referer() ?: admin_url()));
    exit;
});
add_action('admin_notices', function () {
    $m = array('cleared' => array('success', 'Cache folder removed.'), 'none' => array('info', 'No cache folder found.'), 'failed' => array('error', 'Could not fully remove the cache folder. Check file permissions.'));
    $k = isset($_GET['rp_cache']) ? sanitize_key($_GET['rp_cache']) : '';
    if (isset($m[$k]) && current_user_can('manage_options'))
        echo '<div class="notice notice-' . esc_attr($m[$k][0]) . ' is-dismissible"><p>' . esc_html($m[$k][1]) . '</p></div>';
});
