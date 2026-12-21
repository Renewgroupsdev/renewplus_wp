<?php

/**
 * Customizer colours/width, body class, fallback menu and roadmap path helper.
 */
if (!defined('ABSPATH')) {
    exit;
}

function renewplus_customizer($wp_customize)
{
    $wp_customize->add_panel('renewplus_homepage', array('title' => 'Renew Plus Homepage', 'description' => 'Add a link inside any text: [anchor text](/page-url/) for an internal link, [anchor text](https://example.com) for an outbound link (new tab). Add |nofollow after the URL for nofollow. Do not use links inside button text.', 'priority' => 30));
    renewplus_register_home_controls($wp_customize);
    $wp_customize->add_section('renewplus_design', array('title' => 'Global Design Settings', 'panel' => 'renewplus_homepage', 'priority' => 200));
    $wp_customize->add_setting('renewplus_primary_color', array('default' => '#0a4a88', 'sanitize_callback' => 'sanitize_hex_color'));
    $wp_customize->add_control(new WP_Customize_Color_Control($wp_customize, 'renewplus_primary_color', array('label' => 'Primary brand color', 'section' => 'renewplus_design')));
    $wp_customize->add_setting('renewplus_secondary_color', array('default' => '#b8d8f0', 'sanitize_callback' => 'sanitize_hex_color'));
    $wp_customize->add_control(new WP_Customize_Color_Control($wp_customize, 'renewplus_secondary_color', array('label' => 'Secondary brand color', 'section' => 'renewplus_design')));
    $wp_customize->add_setting('renewplus_content_width', array('default' => 1200, 'sanitize_callback' => function ($v) {
        return max(800, min(1600, absint($v)));
    }));
    $wp_customize->add_control('renewplus_content_width', array('label' => 'Content width (px)', 'section' => 'renewplus_design', 'type' => 'number', 'input_attrs' => array('min' => 800, 'max' => 1600, 'step' => 20)));
}
add_action('customize_register', 'renewplus_customizer');

function renewplus_theme_mod_value($key)
{
    return get_theme_mod($key, renewplus_get_default($key));
}

function renewplus_page_body_class($classes)
{
    $classes[] = 'renewplus-site';
    return $classes;
}
add_filter('body_class', 'renewplus_page_body_class');

function renewplus_fallback_menu()
{
    echo '<ul class="menu"><li><a href="' . esc_url(home_url('/')) . '">Home</a></li>';
    foreach (array('About' => 'about', 'Hair Treatments' => 'hair-care', 'Skin Treatments' => 'skin-care', 'Clinics' => 'clinics', 'Contact' => 'contact') as $label => $slug)
        echo '<li><a href="' . esc_url(home_url('/' . $slug . '/')) . '">' . esc_html($label) . '</a></li>';
    echo '</ul>';
}

function renewplus_roadmap_path($n)
{
    $d = 'M0 285 C50 285 50 225 100 225';
    $y = 225;
    $x = 100;
    for ($j = 1; $j < $n; $j++) {
        $ny = $j % 2 ? 285 : 225;
        $nx = 100 + 200 * $j;
        $d .= ' C' . ($x + 100) . ' ' . $y . ' ' . ($nx - 100) . ' ' . $ny . ' ' . $nx . ' ' . $ny;
        $x = $nx;
        $y = $ny;
    }
    return $d . ' C' . ($x + 50) . ' ' . $y . ' ' . ($x + 50) . ' 285 ' . ($x + 100) . ' 285';
}

/* Drop WordPress's emoji script and styles (about 23 KB on every page); modern browsers draw emoji natively. */
remove_action('wp_head', 'print_emoji_detection_script', 7);
remove_action('admin_print_scripts', 'print_emoji_detection_script');
remove_action('wp_print_styles', 'print_emoji_styles');
remove_action('admin_print_styles', 'print_emoji_styles');
add_filter('emoji_svg_url', '__return_false');
