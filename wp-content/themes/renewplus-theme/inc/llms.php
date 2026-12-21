<?php

/**
 * /llms.txt: a short Markdown guide to the site for AI assistants (title, summary, and links to the main pages,
 * clinics, treatments and articles). Built from the live content, so it never goes out of date.
 */
if (!defined('ABSPATH')) {
    exit;
}

function renewplus_llms_text()
{
    $name = get_bloginfo('name');
    $desc = trim(wp_strip_all_tags(get_bloginfo('description')));
    $phone = function_exists('rp_val') ? (string) rp_val('rp_ft_phone') : '';
    $email = function_exists('rp_val') ? (string) rp_val('rp_ft_email') : '';

    $out = '# ' . $name . "\n\n";
    $out .= '> ' . ($desc !== '' ? $desc . ' ' : '') . 'Doctor-led hair transplant, PRP, GFC and advanced skin care clinics across Tamil Nadu, Puducherry and Bengaluru.' . "\n\n";
    if ($phone !== '' || $email !== '') {
        $out .= 'Contact: ' . trim($phone . ($phone !== '' && $email !== '' ? ' | ' : '') . $email) . "\n\n";
    }

    $links = function ($heading, $posts) {
        if (!$posts) return '';
        $s = '## ' . $heading . "\n\n";
        foreach ($posts as $p) {
            $s .= '- [' . wp_strip_all_tags(html_entity_decode(get_the_title($p), ENT_QUOTES, 'UTF-8')) . '](' . get_permalink($p) . ")\n";
        }
        return $s . "\n";
    };

    $pages = array();
    foreach (array('about', 'clinics', 'gallery', 'awards', 'blogs', 'hair-care', 'skin-care', 'patient-transformations') as $slug) {
        if ($p = get_page_by_path($slug)) $pages[] = $p;
    }
    $out .= '## Main pages' . "\n\n- [Home](" . home_url('/') . ")\n";
    foreach ($pages as $p) $out .= '- [' . ucfirst(get_the_title($p)) . '](' . get_permalink($p) . ")\n";
    $out .= "\n";

    $treatments = get_posts(array('post_type' => 'page', 'post_status' => 'publish', 'numberposts' => -1, 'orderby' => 'title', 'order' => 'ASC',
        'meta_key' => '_wp_page_template', 'meta_value' => 'page-treatment-details.php'));
    $out .= $links('Treatments', $treatments);

    $clinics = get_posts(array('post_type' => 'renewplus_clinic', 'post_status' => 'publish', 'numberposts' => -1, 'orderby' => 'title', 'order' => 'ASC'));
    $out .= $links('Clinics', $clinics);

    $posts = get_posts(array('post_type' => 'post', 'post_status' => 'publish', 'numberposts' => 20));
    $out .= $links('Articles', $posts);

    return $out;
}

/* Answer /llms.txt directly (WordPress would otherwise load the full theme just to show a 404). */
add_action('init', function () {
    $path = isset($_SERVER['REQUEST_URI']) ? wp_parse_url(wp_unslash($_SERVER['REQUEST_URI']), PHP_URL_PATH) : '';
    $home = trailingslashit((string) wp_parse_url(home_url('/'), PHP_URL_PATH));
    if ($path !== $home . 'llms.txt') return;
    $body = get_transient('renewplus_llms');
    if ($body === false) {
        $body = renewplus_llms_text();
        set_transient('renewplus_llms', $body, HOUR_IN_SECONDS);
    }
    status_header(200);
    header('Content-Type: text/markdown; charset=utf-8');
    header('X-Robots-Tag: noindex');
    header('Cache-Control: public, max-age=3600');
    echo $body;
    exit;
}, 99);

add_action('save_post', function () { delete_transient('renewplus_llms'); });
