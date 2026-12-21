<?php

/**
 * Link guide box and add-link popup for editor screens and the Customizer.
 */
if (!defined('ABSPATH')) {
    exit;
}

/* Link guide box on every editor screen */
function renewplus_link_guide_where($post)
{
    $slug = $post->post_name;
    $tpl = get_page_template_slug($post);
    if ($post->post_type === 'post') {
        return array('Blog post', 'Write links in the main editor with the link button (or Ctrl+K). In the FAQ box below the editor, type [text](url) inside an answer.', '[our hair treatments](/hair-care/)');
    }
    if ($post->post_type === 'renewplus_clinic') {
        return array('Clinic page', 'Use [text](url) in: Intro text, Hero text, Highlight points, Good to know. In the main editor use the link button.', '[hair transplant](/hair-care/hair-transplant/)');
    }
    if ($slug === 'about' || strpos($tpl, 'about') !== false) {
        return array('About page', 'Use [text](url) in: Hero description, Story text, Quote, Mission / Vision / Values, Roadmap text, Team member bios, Partner text.', '[our clinics](/clinics/)');
    }
    if (strpos($tpl, 'treatment-details') !== false) {
        return array('Treatment details page', 'Use [text](url) in: Hero description, Overview, Procedure steps, Who is it for, Benefits, Compare text, FAQ answers.', '[skin rejuvenation](/skin-care/skin-rejuvenation/)');
    }
    if (strpos($tpl, 'treatment-list') !== false) {
        return array('Treatment list page', 'Use [text](url) in the Consultation banner text. Treatment cards link to their own pages automatically.', '[book a consultation](/#contact)');
    }
    if (strpos($tpl, 'clinics') !== false) {
        return array('Clinics page', 'Use [text](url) in the Page excerpt (intro text) and the Consultation banner text. In the main editor use the link button.', '[contact us](/#contact)');
    }
    return array('Page', 'Use [text](url) in any text field of this page. In the main editor use the link button (or Ctrl+K).', '[our clinics](/clinics/)');
}
function renewplus_link_guide_box($post_type, $post)
{
    if (!in_array($post_type, array('page', 'post', 'renewplus_clinic'), true)) {
        return;
    }
    add_meta_box('renewplus_link_guide', 'How to add links (anchor text)', 'renewplus_render_link_guide', $post_type, 'side', 'default');
}
add_action('add_meta_boxes', 'renewplus_link_guide_box', 5, 2);
function renewplus_render_link_guide($post)
{
    list($name, $where, $example) = renewplus_link_guide_where($post);
    echo '<p><strong>' . esc_html($name) . '</strong></p><p style="background:#eaf5fb;padding:8px;border-radius:4px"><strong>Easy way:</strong> select a word in any text box, click <b>Add link</b>, paste the URL (or pick a page), then Apply. Inbound and outbound are detected automatically.</p><p>' . esc_html($where) . '</p>';
    echo '<p><strong>Internal link</strong> (same site, same tab)<br><code>' . esc_html($example) . '</code></p>';
    echo '<p><strong>Outbound link</strong> (other site, opens new tab)<br><code>[ISHRS](https://ishrs.org)</code></p>';
    echo '<p><strong>Outbound + nofollow</strong><br><code>[ISHRS](https://ishrs.org|nofollow)</code></p>';
    echo '<p class="description">Put it inside a sentence: <em>Learn about our ' . esc_html($example) . ' today.</em> Do not use links inside button text or card titles. Other HTML is not allowed.</p>';
}

/* Add-link popup for text fields in the admin and Customizer */
function renewplus_link_popup_assets()
{
    $pages = array();
    foreach (get_posts(array('post_type' => array('page', 'post', 'renewplus_clinic'), 'post_status' => 'publish', 'numberposts' => 300, 'orderby' => 'title', 'order' => 'ASC')) as $p) {
        $pages[] = array($p->post_title, wp_make_link_relative(get_permalink($p)));
    }
    wp_enqueue_script('renewplus-admin-link', get_template_directory_uri() . '/js/admin-link.js', array(), filemtime(get_template_directory() . '/js/admin-link.js'), true);
    wp_localize_script('renewplus-admin-link', 'rpLinkCfg', array('pages' => $pages, 'home' => untrailingslashit(home_url())));
}
add_action('admin_enqueue_scripts', function ($hook) {
    if ($hook === 'post.php' || $hook === 'post-new.php') {
        renewplus_link_popup_assets();
    }
});
add_action('customize_controls_enqueue_scripts', 'renewplus_link_popup_assets');
