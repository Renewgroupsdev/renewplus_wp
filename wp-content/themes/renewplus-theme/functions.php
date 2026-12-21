<?php
if (!defined('ABSPATH')) {
    exit;
}

require_once get_template_directory() . '/inc/media-assets.php';
require_once get_template_directory() . '/inc/home-options.php';
require_once get_template_directory() . '/inc/treatment-samples.php';
require_once get_template_directory() . '/inc/clinic-page.php';
require_once get_template_directory() . '/inc/seo.php';
require_once get_template_directory() . '/inc/schema.php';

/**
 * Escape text and turn [anchor text](url) into links.
 * Internal URLs (/path/ or this site) open in the same tab.
 * Outbound URLs open in a new tab with rel="noopener noreferrer".
 * Add nofollow to an outbound link with [text](url|nofollow).
 */
function renewplus_rich($text, $nl2br = false)
{
    $out = esc_html((string) $text);
    $out = preg_replace_callback('/\[([^\]\[]+)\]\(\s*([^)\s|]+)(?:\|([a-z ,]+))?\s*\)/i', function ($m) {
        $url = html_entity_decode($m[2], ENT_QUOTES);
        $host = wp_parse_url($url, PHP_URL_HOST);
        $site = (string) wp_parse_url(home_url(), PHP_URL_HOST);
        $external = $host && strcasecmp(preg_replace('/^www\./i', '', $host), preg_replace('/^www\./i', '', $site)) !== 0;
        if (strpos($url, '/') === 0 && strpos($url, '//') !== 0) {
            $url = home_url($url);
        }
        $attr = '';
        if ($external) {
            $rel = 'noopener noreferrer' . (!empty($m[3]) && stripos($m[3], 'nofollow') !== false ? ' nofollow' : '');
            $attr = ' target="_blank" rel="' . esc_attr($rel) . '"';
        }
        return '<a href="' . esc_url($url) . '"' . $attr . '>' . $m[1] . '</a>';
    }, $out);
    return $nl2br ? nl2br($out) : $out;
}

function renewplus_defaults()
{
    return array_merge(array(
        'renewplus_primary_color' => '#0a4a88',
        'renewplus_secondary_color' => '#b8d8f0',
        'renewplus_content_width' => 1200,
    ), renewplus_home_defaults());
}
function renewplus_get_default($key)
{
    $defaults = renewplus_defaults();
    return isset($defaults[$key]) ? $defaults[$key] : '';
}
function renewplus_setup()
{
    load_theme_textdomain('renewplus', get_template_directory() . '/languages');
    add_theme_support('title-tag');
    add_theme_support('post-thumbnails');
    add_post_type_support('page', 'excerpt');
    add_theme_support('custom-logo', array('height' => 100, 'width' => 300, 'flex-height' => true, 'flex-width' => true));
    add_theme_support('customize-selective-refresh-widgets');
    add_theme_support('html5', array('search-form', 'comment-form', 'comment-list', 'gallery', 'caption', 'style', 'script'));
    register_nav_menus(array('primary' => 'Header Navigation', 'footer' => 'Footer Navigation', 'footer_hair' => 'Footer Hair Treatments', 'footer_skin' => 'Footer Skin Treatments', 'footer_quick' => 'Footer Quick Links'));
}
add_action('after_setup_theme', 'renewplus_setup');

foreach (array('enqueue', 'admin-post-meta', 'admin-service-page', 'about-awards', 'cta-band', 'login', 'theme-misc', 'admin-cache', 'tracking', 'admin-link-guide', 'llms', 'clinic-sitemap') as $renewplus_inc) {
    require_once get_template_directory() . '/inc/' . $renewplus_inc . '.php';
}
unset($renewplus_inc);
