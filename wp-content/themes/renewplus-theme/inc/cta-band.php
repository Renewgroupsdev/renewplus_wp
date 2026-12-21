<?php

/**
 * Editable call-to-action band: defaults, renderer, meta box and save handler.
 */
if (!defined('ABSPATH')) {
    exit;
}

/* Editable call-to-action band (treatment list pages). Buttons use data-book to open the enquiry popup. */
function renewplus_cta_defaults()
{
    return array('heading' => 'Ready to start your renewal?', 'text' => 'Book a consultation and our specialists will build a plan around your hair, your skin and your goals.', 'primary' => 'Book Consultation', 'secondary' => '');
}
function renewplus_cta_value($page_id, $key)
{
    $v = get_post_meta($page_id, '_renewplus_cta_' . $key, true);
    $d = renewplus_cta_defaults();
    return $v === '' ? $d[$key] : $v;
}
function renewplus_cta_band($page_id, $links = array())
{
    if (get_post_meta($page_id, '_renewplus_cta_show', true) === '0')
        return;
    $phone = !empty($links['phone']) ? $links['phone'] : (class_exists('RenewPlus_Core') ? RenewPlus_Core::contact_phone() : '+91 90800 86365');
    $book = !empty($links['book']) ? $links['book'] : '';
    $second = renewplus_cta_value($page_id, 'secondary') ?: 'Call ' . $phone;
    echo '<section class="pg-cta" id="consultation"><div class="inner pg-cta-inner reveal"><div><h2>' . renewplus_rich(renewplus_cta_value($page_id, 'heading')) . '</h2><p>' . renewplus_rich(renewplus_cta_value($page_id, 'text')) . '</p></div><div class="pg-cta-actions"><a class="btn btn-primary" href="' . esc_url($book ?: home_url('/#contact')) . '"' . ($book ? '' : ' data-book') . '>' . esc_html(renewplus_cta_value($page_id, 'primary')) . ' <span>&rarr;</span></a><a class="btn btn-light" href="tel:' . esc_attr(preg_replace('/[^\d+]/', '', $phone)) . '">' . esc_html($second) . '</a></div></div></section>';
}
function renewplus_cta_meta_box($post_type, $post)
{
    if ($post_type === 'renewplus_clinic')
        add_meta_box('renewplus_cta_band', 'Call-to-action Band', 'renewplus_render_cta_meta_box', 'renewplus_clinic', 'normal', 'default');
    if ($post_type === 'page' && in_array(get_post_meta($post->ID, '_wp_page_template', true), array('page-treatment-list.php', 'page-treatment-details.php'), true))
        add_meta_box('renewplus_cta_band', 'Call-to-action Band', 'renewplus_render_cta_meta_box', 'page', 'normal', 'default');
}
add_action('add_meta_boxes', 'renewplus_cta_meta_box', 10, 2);
function renewplus_render_cta_meta_box($post)
{
    wp_nonce_field('renewplus_save_cta', 'renewplus_cta_nonce');
    $show = get_post_meta($post->ID, '_renewplus_cta_show', true) !== '0';
    echo '<p><label><input type="checkbox" name="_renewplus_cta_show" value="1" ' . checked($show, true, false) . '> Show this band</label></p>';
    $rows = array('heading' => array('Heading', false), 'text' => array('Text', true), 'primary' => array('Primary button text (opens the enquiry popup)', false), 'secondary' => array('Second button text (empty = "Call" + phone from Contact Details)', false));
    foreach ($rows as $k => $r) {
        $n = '_renewplus_cta_' . $k;
        $v = renewplus_cta_value($post->ID, $k);
        if ($k === 'secondary' && $v === '')
            $v = '';
        echo '<p><label for="' . esc_attr($n) . '"><strong>' . esc_html($r[0]) . '</strong></label>' . ($r[1] ? '<textarea class="large-text" rows="3" id="' . esc_attr($n) . '" name="' . esc_attr($n) . '">' . esc_textarea($v) . '</textarea>' : '<input class="large-text" type="text" id="' . esc_attr($n) . '" name="' . esc_attr($n) . '" value="' . esc_attr($v) . '">') . '</p>';
    }
}
function renewplus_save_cta_meta($post_id, $post)
{
    if (!in_array($post->post_type, array('page', 'renewplus_clinic'), true) || !isset($_POST['renewplus_cta_nonce']) || !wp_verify_nonce(sanitize_text_field(wp_unslash($_POST['renewplus_cta_nonce'])), 'renewplus_save_cta') || (defined('DOING_AUTOSAVE') && DOING_AUTOSAVE) || wp_is_post_revision($post_id) || !current_user_can('edit_post', $post_id))
        return;
    foreach (array('heading' => 'text', 'text' => 'area', 'primary' => 'text', 'secondary' => 'text') as $k => $t)
        if (isset($_POST['_renewplus_cta_' . $k])) {
            $raw = wp_unslash($_POST['_renewplus_cta_' . $k]);
            update_post_meta($post_id, '_renewplus_cta_' . $k, $t === 'area' ? sanitize_textarea_field($raw) : sanitize_text_field($raw));
        }
    update_post_meta($post_id, '_renewplus_cta_show', isset($_POST['_renewplus_cta_show']) ? '1' : '0');
}
add_action('save_post_page', 'renewplus_save_cta_meta', 10, 2);
add_action('save_post_renewplus_clinic', 'renewplus_save_cta_meta', 10, 2);
