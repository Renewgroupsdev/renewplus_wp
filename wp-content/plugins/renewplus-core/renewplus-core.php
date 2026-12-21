<?php
/**
 * Plugin Name: Renew Plus Core
 * Description: Business content types, shortcodes and secure enquiry handling for the Renew Plus website.
 * Version: 1.1.0
 * Requires at least: 6.0
 * Requires PHP: 7.4
 * Text Domain: renewplus-core
 */
if (!defined('ABSPATH'))
    exit;

final class RenewPlus_Core
{
    const VERSION = '1.1.0';
    public static function init()
    {
        add_action('init', array(__CLASS__, 'register_content'));
        add_action('wp_enqueue_scripts', array(__CLASS__, 'enqueue_assets'));
        add_action('admin_menu', array(__CLASS__, 'admin_menu'));
        add_action('admin_menu', array(__CLASS__, 'category_menu'), 20);
        add_action('admin_menu', array(__CLASS__, 'contact_menu'), 21);
        add_action('admin_init', array(__CLASS__, 'contact_settings'));
        add_action('admin_menu', array(__CLASS__, 'enquiry_email_menu'), 22);
        add_action('admin_init', array(__CLASS__, 'enquiry_email_settings'));
        add_filter('parent_file', array(__CLASS__, 'category_parent_file'));
        add_filter('manage_edit-renewplus_treatment_category_columns', array(__CLASS__, 'category_columns'));
        add_filter('manage_renewplus_treatment_category_custom_column', array(__CLASS__, 'category_column'), 10, 3);
        add_filter('manage_edit-renewplus_result_category_columns', array(__CLASS__, 'category_columns'));
        add_filter('manage_renewplus_result_category_custom_column', array(__CLASS__, 'category_column'), 10, 3);
        add_action('admin_notices', array(__CLASS__, 'treatment_shortcode_notice'));
        add_action('add_meta_boxes', array(__CLASS__, 'meta_boxes'));
        add_action('save_post', array(__CLASS__, 'save_meta'), 10, 2);
        add_action('save_post_page', array(__CLASS__, 'sync_treatment_from_page'), 30, 2);
        add_action('wp_trash_post', array(__CLASS__, 'trash_treatment_for_page'));
        add_shortcode('renewplus_clinics', array(__CLASS__, 'clinics_shortcode'));
        add_shortcode('renewplus_clinic_list', array(__CLASS__, 'clinic_list_shortcode'));
        add_shortcode('renewplus_treatment_list', array(__CLASS__, 'treatment_list_shortcode'));
        add_shortcode('renewplus_awards', array(__CLASS__, 'awards_shortcode'));
        add_shortcode('renewplus_gallery', array(__CLASS__, 'gallery_shortcode'));
        add_filter('manage_edit-renewplus_gallery_category_columns', array(__CLASS__, 'category_columns'));
        add_filter('manage_renewplus_gallery_category_custom_column', array(__CLASS__, 'category_column'), 10, 3);
        add_shortcode('renewplus_clinic_locations', array(__CLASS__, 'clinic_locations_shortcode'));
        add_shortcode('renewplus_treatments', array(__CLASS__, 'treatments_shortcode'));
        add_shortcode('renewplus_results', array(__CLASS__, 'results_shortcode'));
        add_shortcode('renewplus_testimonials', array(__CLASS__, 'testimonials_shortcode'));
        add_shortcode('renewplus_slider', array(__CLASS__, 'slider_shortcode'));
        add_shortcode('renewplus_contact_form', array(__CLASS__, 'contact_shortcode'));
        add_action('admin_post_nopriv_renewplus_submit_enquiry', array(__CLASS__, 'submit_enquiry'));
        add_action('admin_post_renewplus_submit_enquiry', array(__CLASS__, 'submit_enquiry'));
        add_action('wp_ajax_nopriv_renewplus_submit_enquiry_ajax', array(__CLASS__, 'submit_enquiry_ajax'));
        add_action('wp_ajax_renewplus_submit_enquiry_ajax', array(__CLASS__, 'submit_enquiry_ajax'));
        add_action('admin_notices', array(__CLASS__, 'admin_notice'));
        add_action('admin_enqueue_scripts', array(__CLASS__, 'enquiry_admin_assets'));
        add_action('wp_ajax_renewplus_preview_enquiry_email', array(__CLASS__, 'preview_enquiry_email'));
        add_filter('manage_edit-renewplus_enquiry_columns', array(__CLASS__, 'enquiry_columns'));
        add_action('manage_renewplus_enquiry_posts_custom_column', array(__CLASS__, 'enquiry_column'), 10, 2);
    }
    public static function enqueue_assets()
    {
        wp_enqueue_style('renewplus-core', plugin_dir_url(__FILE__) . 'assets/css/renewplus-core.css', array(), self::VERSION);
    }
    public static function register_content()
    {
        $types = array(
            'renewplus_treatment' => array('Treatment', 'Treatments', 'dashicons-heart', true),
            'renewplus_clinic' => array('Clinic', 'Clinics', 'dashicons-location-alt', true),
            'renewplus_result' => array('Patient Transformation', 'Patient Transformations', 'dashicons-images-alt2', true),
            'renewplus_testimonial' => array('Patient Testimonial', 'Patient Testimonials', 'dashicons-format-quote', true),
            'renewplus_slide' => array('Homepage Slide', 'Homepage Sliders', 'dashicons-slides', true),
            'renewplus_award' => array('Award', 'Awards', 'dashicons-awards', true),
            'renewplus_gallery' => array('Gallery Item', 'Gallery', 'dashicons-format-gallery', true),
            'renewplus_enquiry' => array('Enquiry', 'Enquiries', 'dashicons-email-alt', false),
        );
        foreach ($types as $type => $v) {
            register_post_type($type, array(
                'labels' => array('name' => $v[1], 'singular_name' => $v[0], 'add_new_item' => 'Add ' . $v[0], 'edit_item' => 'Edit ' . $v[0]),
                'public' => $v[3],
                'show_ui' => true,
                'show_in_menu' => 'renewplus-core',
                'menu_icon' => $v[2],
                'supports' => array('title', 'editor', 'thumbnail', 'excerpt', 'page-attributes'),
                'has_archive' => $v[3] && $type !== 'renewplus_gallery',
                'rewrite' => array('slug' => $type === 'renewplus_gallery' ? 'gallery-item' : str_replace('renewplus_', '', $type), 'with_front' => $type !== 'renewplus_clinic'),
                'show_in_rest' => $v[3],
                'publicly_queryable' => $v[3],
                'exclude_from_search' => !$v[3],
                'capability_type' => 'post',
                'map_meta_cap' => true
            ));
        }
        register_taxonomy('renewplus_treatment_category', 'renewplus_treatment', array(
            'labels' => array('name' => 'Treatment Categories', 'singular_name' => 'Treatment Category'),
            'public' => true,
            'hierarchical' => true,
            'show_in_rest' => true,
            'rewrite' => array('slug' => 'treatment-category')
        ));
        register_taxonomy('renewplus_gallery_category', 'renewplus_gallery', array(
            'labels' => array('name' => 'Gallery Categories', 'singular_name' => 'Gallery Category'),
            'public' => true,
            'hierarchical' => true,
            'show_in_rest' => true,
            'rewrite' => array('slug' => 'gallery-category')
        ));
        register_taxonomy('renewplus_result_category', 'renewplus_result', array(
            'labels' => array('name' => 'Result Categories', 'singular_name' => 'Result Category'),
            'public' => true,
            'hierarchical' => true,
            'show_in_rest' => true,
            'rewrite' => array('slug' => 'result-category')
        ));
    }
    public static function admin_menu()
    {
        add_menu_page('Renew Plus Core', 'Renew Plus Core', 'edit_posts', 'renewplus-core', array(__CLASS__, 'dashboard'), 'dashicons-heart', 25);
        add_submenu_page('renewplus-core', 'Overview', 'Overview', 'edit_posts', 'renewplus-core', array(__CLASS__, 'dashboard'));
    }
    private static function category_taxes()
    {
        return array('renewplus_treatment_category' => array('renewplus_treatment', 'renewplus_treatments'), 'renewplus_result_category' => array('renewplus_result', 'renewplus_results'), 'renewplus_gallery_category' => array('renewplus_gallery', 'renewplus_gallery'));
    }
    public static function contact_phone()
    {
        return get_option('renewplus_contact_phone', '+91 90800 86365') ?: '+91 90800 86365';
    }
    public static function contact_email()
    {
        return get_option('renewplus_contact_email', 'support@renewhairandskincare.com') ?: 'support@renewhairandskincare.com';
    }
    public static function contact_menu()
    {
        add_submenu_page('renewplus-core', 'Contact Details', 'Contact Details', 'manage_options', 'renewplus-contact', array(__CLASS__, 'contact_page'));
    }
    public static function contact_settings()
    {
        register_setting('renewplus_contact', 'renewplus_contact_phone', array('type' => 'string', 'sanitize_callback' => 'sanitize_text_field', 'default' => '+91 90800 86365'));
        register_setting('renewplus_contact', 'renewplus_contact_email', array('type' => 'string', 'sanitize_callback' => 'sanitize_email', 'default' => 'support@renewhairandskincare.com'));
    }
    public static function contact_page()
    {
        if (!current_user_can('manage_options'))
            return;
        echo '<div class="wrap"><h1>Contact Details</h1><p>Shown on the Clinics page (&ldquo;Call &hellip; or write to &hellip;&rdquo;), the help box and clinics without their own phone number.</p><form method="post" action="options.php">';
        settings_fields('renewplus_contact');
        echo '<table class="form-table"><tbody><tr><th><label for="renewplus_contact_phone">Phone number</label></th><td><input class="regular-text" type="text" id="renewplus_contact_phone" name="renewplus_contact_phone" value="' . esc_attr(self::contact_phone()) . '"></td></tr>';
        echo '<tr><th><label for="renewplus_contact_email">Email address</label></th><td><input class="regular-text" type="email" id="renewplus_contact_email" name="renewplus_contact_email" value="' . esc_attr(self::contact_email()) . '"></td></tr></tbody></table>';
        submit_button();
        echo '</form></div>';
    }
    public static function enquiry_email_menu()
    {
        add_submenu_page('renewplus-core', 'Enquiry Email Template', 'Enquiry Email Template', 'manage_options', 'renewplus-enquiry-email', array(__CLASS__, 'enquiry_email_page'));
    }
    public static function enquiry_email_settings()
    {
        register_setting('renewplus_enquiry_email', 'renewplus_enquiry_recipient', array('type' => 'string', 'sanitize_callback' => 'sanitize_email', 'default' => get_option('admin_email')));
        register_setting('renewplus_enquiry_email', 'renewplus_treatment_email_subject', array('type' => 'string', 'sanitize_callback' => 'sanitize_text_field', 'default' => 'New {enquiry_for} enquiry from {name}'));
        register_setting('renewplus_enquiry_email', 'renewplus_treatment_email_template', array('type' => 'string', 'sanitize_callback' => array(__CLASS__, 'sanitize_email_template'), 'default' => self::default_email_template()));
        register_setting('renewplus_enquiry_email', 'renewplus_partner_email_subject', array('type' => 'string', 'sanitize_callback' => 'sanitize_text_field', 'default' => 'New Partner enquiry from {name}'));
        register_setting('renewplus_enquiry_email', 'renewplus_partner_email_template', array('type' => 'string', 'sanitize_callback' => array(__CLASS__, 'sanitize_email_template'), 'default' => self::default_email_template()));
    }
    public static function sanitize_email_template($value)
    {
        return wp_kses_post(wp_unslash($value));
    }
    public static function email_logo_url()
    {
        $logo = get_theme_mod('rp_logo', '');
        return $logo ? esc_url_raw($logo) : get_template_directory_uri() . '/assets/brand/logo-renew.png';
    }
    public static function default_email_template()
    {
        return '<!doctype html><html><body style="margin:0;background:#f3faff;font-family:Arial,sans-serif;color:#17324d"><table role="presentation" width="100%" cellspacing="0" cellpadding="0" style="padding:28px 12px"><tr><td align="center"><table role="presentation" width="640" cellspacing="0" cellpadding="0" style="max-width:640px;background:#ffffff;border-radius:14px;overflow:hidden"><tr><td style="background:#0a4a88;padding:24px 32px;color:#ffffff"><img src="{logo_url}" alt="Renew Plus" width="155" style="display:block;max-width:155px;height:auto;margin:0 0 14px"><div style="margin-top:5px;color:#b8d8f0">New enquiry received</div></td></tr><tr><td style="padding:30px 32px"><h1 style="margin:0 0 18px;color:#0a4a88;font-size:22px">{enquiry_for}</h1><table role="presentation" width="100%" cellspacing="0" cellpadding="7" style="border-collapse:collapse"><tr><td style="font-weight:bold;width:38%">Name</td><td>{name}</td></tr><tr><td style="font-weight:bold">Email</td><td><a href="mailto:{email}" style="color:#0a4a88">{email}</a></td></tr><tr><td style="font-weight:bold">Phone</td><td>{phone}</td></tr><tr><td style="font-weight:bold">Clinic</td><td>{clinic}</td></tr><tr><td style="font-weight:bold">Treatment</td><td>{treatment}</td></tr><tr><td style="font-weight:bold">Preferred date</td><td>{date}</td></tr><tr><td style="font-weight:bold;vertical-align:top">Message</td><td>{message}</td></tr></table></td></tr><tr><td style="padding:18px 32px;background:#e8f5ee;color:#24543a;font-size:13px">This notification was sent from the Renew Plus website.</td></tr></table></td></tr></table></body></html>';
    }
    private static function email_template_for($enquiry_for)
    {
        $key = $enquiry_for === 'Partner' ? 'renewplus_partner_email_template' : 'renewplus_treatment_email_template';
        return get_option($key, get_option('renewplus_enquiry_template', self::default_email_template()));
    }
    private static function email_subject_for($enquiry_for)
    {
        $key = $enquiry_for === 'Partner' ? 'renewplus_partner_email_subject' : 'renewplus_treatment_email_subject';
        return get_option($key, get_option('renewplus_enquiry_subject', 'New {enquiry_for} enquiry from {name}'));
    }
    public static function enquiry_email_page()
    {
        if (!current_user_can('manage_options'))
            return;
        $treatment_template = self::email_template_for('Treatment Enquiry');
        $partner_template = self::email_template_for('Partner');
        echo '<div class="wrap"><h1>Enquiry Email Template</h1><p>Notification emails use the Renew Plus blue and green theme by default. You can edit the HTML below and use the placeholders listed beneath it.</p><form method="post" action="options.php">';
        settings_fields('renewplus_enquiry_email');
        echo '<table class="form-table"><tbody><tr><th><label for="renewplus_enquiry_recipient">Recipient inbox</label></th><td><input class="regular-text" type="email" id="renewplus_enquiry_recipient" name="renewplus_enquiry_recipient" value="' . esc_attr(get_option('renewplus_enquiry_recipient', get_option('admin_email'))) . '"><p class="description">Where new enquiry notifications are sent.</p></td></tr>';
        echo '<tr><th colspan="2"><h2>Treatment Enquiries</h2></th></tr><tr><th><label for="renewplus_treatment_email_subject">Email subject</label></th><td><input class="large-text" type="text" id="renewplus_treatment_email_subject" name="renewplus_treatment_email_subject" value="' . esc_attr(self::email_subject_for('Treatment Enquiry')) . '"></td></tr><tr><th>Email content</th><td>';
        wp_editor($treatment_template, 'renewplus_treatment_email_template', array('textarea_name' => 'renewplus_treatment_email_template', 'textarea_rows' => 18, 'media_buttons' => false, 'tinymce' => true, 'quicktags' => true));
        echo '</td></tr><tr><th colspan="2"><h2>Partner Enquiries</h2></th></tr><tr><th><label for="renewplus_partner_email_subject">Email subject</label></th><td><input class="large-text" type="text" id="renewplus_partner_email_subject" name="renewplus_partner_email_subject" value="' . esc_attr(self::email_subject_for('Partner')) . '"></td></tr><tr><th>Email content</th><td>';
        wp_editor($partner_template, 'renewplus_partner_email_template', array('textarea_name' => 'renewplus_partner_email_template', 'textarea_rows' => 18, 'media_buttons' => false, 'tinymce' => true, 'quicktags' => true));
        echo '<p class="description">The template automatically uses the site logo. Placeholders: {logo_url}, {name}, {email}, {phone}, {enquiry_for}, {clinic}, {treatment}, {date}, {city}, {investment}, {background}, {message}.</p></td></tr></tbody></table>';
        submit_button('Save Email Templates');
        echo '</form></div>';
    }
    public static function enquiry_admin_assets($hook)
    {
        $screen = function_exists('get_current_screen') ? get_current_screen() : null;
        if ($screen && $screen->post_type === 'renewplus_enquiry' && $screen->base === 'edit')
            add_thickbox();
    }
    private static function email_body_for_enquiry($post_id)
    {
        $stored = get_post_meta($post_id, '_renewplus_email_body', true);
        if ($stored)
            return $stored;
        $value = function ($key) use ($post_id) {
            return (string) get_post_meta($post_id, '_renewplus_' . $key, true);
        };
        $replacements = array('{logo_url}' => esc_url(self::email_logo_url()), '{name}' => esc_html($value('name')), '{email}' => esc_html($value('email')), '{phone}' => esc_html($value('phone')), '{enquiry_for}' => esc_html($value('enquiry_for') ?: $value('enquiry-type')), '{clinic}' => esc_html($value('clinic') ?: '—'), '{treatment}' => esc_html($value('treatment') ?: '—'), '{date}' => esc_html($value('date') ?: '—'), '{city}' => esc_html($value('proposed_city') ?: '—'), '{investment}' => esc_html($value('investment_capacity') ?: '—'), '{background}' => esc_html($value('background') ?: '—'), '{message}' => nl2br(esc_html(get_post_field('post_content', $post_id) ?: '—')));
        return strtr(self::email_template_for($value('enquiry_for') ?: $value('enquiry-type')), $replacements);
    }
    public static function preview_enquiry_email()
    {
        $post_id = isset($_GET['enquiry_id']) ? absint($_GET['enquiry_id']) : 0;
        if (!$post_id || !current_user_can('edit_post', $post_id) || !isset($_GET['_wpnonce']) || !wp_verify_nonce(sanitize_text_field(wp_unslash($_GET['_wpnonce'])), 'renewplus_preview_email_' . $post_id))
            wp_die('You are not allowed to preview this email.', 'Access denied', array('response' => 403));
        echo '<!doctype html><html><head><meta charset="utf-8"><style>body{margin:0;background:#eef3f7} .notice{padding:12px 16px;background:#fff8e5;color:#5d4600;font:13px Arial,sans-serif;text-align:center} iframe{display:block;width:100%;height:calc(100vh - 43px);border:0;background:#fff}</style></head><body><div class="notice">Email content saved for this enquiry.</div><iframe title="Email preview" sandbox="allow-popups" srcdoc="' . esc_attr(self::email_body_for_enquiry($post_id)) . '"></iframe></body></html>';
        exit;
    }
    public static function enquiry_columns($columns)
    {
        return array('cb' => $columns['cb'], 'rp_sno' => 'S.No.', 'rp_name' => 'Name', 'rp_email' => 'Email', 'rp_phone' => 'Phone Number', 'rp_enquiry_for' => 'Enquire For', 'rp_inbox' => 'Email shown in inbox', 'rp_delivery' => 'Delivery Status', 'date' => 'Date');
    }
    public static function enquiry_column($column, $post_id)
    {
        static $row = 0;
        $row++;
        $meta = function ($key) use ($post_id) {
            return get_post_meta($post_id, '_renewplus_' . $key, true);
        };
        if ($column === 'rp_sno')
            echo esc_html($row);
        elseif ($column === 'rp_name')
            echo esc_html($meta('name') ?: preg_replace('/^Enquiry.*?—\s*/u', '', get_the_title($post_id)));
        elseif ($column === 'rp_email') {
            $email = $meta('email');
            echo $email ? '<a href="mailto:' . esc_attr($email) . '">' . esc_html($email) . '</a>' : '—';
        } elseif ($column === 'rp_phone')
            echo esc_html($meta('phone') ?: '—');
        elseif ($column === 'rp_enquiry_for')
            echo esc_html($meta('enquiry_for') ?: $meta('enquiry-type') ?: '—');
        elseif ($column === 'rp_inbox')
            echo esc_html($meta('recipient') ?: '—');
        elseif ($column === 'rp_delivery') {
            $status = $meta('email_status');
            $preview = add_query_arg(array('action' => 'renewplus_preview_enquiry_email', 'enquiry_id' => $post_id, '_wpnonce' => wp_create_nonce('renewplus_preview_email_' . $post_id), 'TB_iframe' => 'true', 'width' => 800, 'height' => 650), admin_url('admin-ajax.php'));
            echo ($status === 'sent' ? '<span style="color:#16803c;font-weight:600">Sent</span>' : '<span style="color:#b32d2e;font-weight:600">Failed</span>') . '<br><a class="thickbox" href="' . esc_url($preview) . '">Preview email</a>';
        }
    }
    public static function category_menu()
    {
        add_submenu_page('renewplus-core', 'Treatment Categories', 'Treatment Categories', 'manage_categories', 'edit-tags.php?taxonomy=renewplus_treatment_category&post_type=renewplus_treatment');
        add_submenu_page('renewplus-core', 'Gallery Categories', 'Gallery Categories', 'manage_categories', 'edit-tags.php?taxonomy=renewplus_gallery_category&post_type=renewplus_gallery');
        add_submenu_page('renewplus-core', 'Transformation Categories', 'Transformation Categories', 'manage_categories', 'edit-tags.php?taxonomy=renewplus_result_category&post_type=renewplus_result');
    }
    public static function category_parent_file($parent)
    {
        $screen = function_exists('get_current_screen') ? get_current_screen() : null;
        return ($screen && isset(self::category_taxes()[$screen->taxonomy])) ? 'renewplus-core' : $parent;
    }
    public static function category_columns($cols)
    {
        $cols['rp_shortcode'] = 'Shortcode';
        return $cols;
    }
    public static function category_column($out, $column, $term_id)
    {
        if ($column !== 'rp_shortcode')
            return $out;
        $screen = function_exists('get_current_screen') ? get_current_screen() : null;
        $tax = $screen ? $screen->taxonomy : '';
        $term = isset(self::category_taxes()[$tax]) ? get_term($term_id, $tax) : null;
        return $term && !is_wp_error($term) ? '<code>[' . esc_html(self::category_taxes()[$tax][1]) . ' category="' . esc_html($term->slug) . '"]</code>' : '';
    }
    public static function treatment_shortcode_notice()
    {
        $screen = function_exists('get_current_screen') ? get_current_screen() : null;
        if (!$screen)
            return;
        $map = array('edit-renewplus_treatment' => 'renewplus_treatment_category', 'edit-renewplus_treatment_category' => 'renewplus_treatment_category', 'edit-renewplus_result' => 'renewplus_result_category', 'edit-renewplus_result_category' => 'renewplus_result_category', 'edit-renewplus_clinic' => '', 'edit-renewplus_award' => '', 'edit-renewplus_gallery' => 'renewplus_gallery_category', 'edit-renewplus_gallery_category' => 'renewplus_gallery_category');
        if (!array_key_exists($screen->id, $map))
            return;
        $tax = $map[$screen->id];
        $code = $tax ? self::category_taxes()[$tax][1] : ($screen->id === 'edit-renewplus_award' ? 'renewplus_awards' : 'renewplus_clinic_locations');
        echo '<div class="notice notice-info"><p><strong>Shortcodes:</strong> <code>[' . esc_html($code) . ']</code> shows all';
        if ($tax) {
            echo '. Filter by category:';
            foreach (get_terms(array('taxonomy' => $tax, 'hide_empty' => false)) as $t)
                if (!is_wp_error($t))
                    echo ' <code>[' . esc_html($code) . ' category="' . esc_html($t->slug) . '"]</code>';
        }
        echo ' Use <code>limit="24"</code> to change how many are shown.</p></div>';
    }
    public static function dashboard()
    {
        if (!current_user_can('edit_posts'))
            return;
        echo '<div class="wrap"><h1>Renew Plus Core</h1><p>Manage the website’s business content from the modules below.</p><div class="notice notice-info inline"><p><strong>Quick start:</strong> add treatments, clinics, transformations, testimonials and homepage slides, then insert the shortcodes listed in the documentation.</p></div><ul>';
        $links = array('renewplus_treatment' => 'Treatments', 'renewplus_clinic' => 'Clinics', 'renewplus_result' => 'Patient Transformations', 'renewplus_testimonial' => 'Patient Testimonials', 'renewplus_slide' => 'Homepage Sliders', 'renewplus_award' => 'Awards', 'renewplus_gallery' => 'Gallery', 'renewplus_enquiry' => 'Enquiries');
        foreach ($links as $slug => $label)
            echo '<li><a href="' . esc_url(admin_url('edit.php?post_type=' . $slug)) . '">' . esc_html($label) . '</a></li>';
        echo '</ul><h2>Contact form shortcode</h2><code>[renewplus_contact_form id="patient-enquiry"]</code><p>Submitted enquiries are stored privately and an email notification is attempted using WordPress mail.</p></div>';
    }
    public static function meta_boxes()
    {
        $fields = array(
            'renewplus_treatment' => array('Category label' => 'text', 'Subtitle' => 'text', 'Detail page URL' => 'url', 'Icon class' => 'text'),
            'renewplus_clinic' => array('City' => 'text', 'Area' => 'text', 'State' => 'text', 'Full address' => 'textarea', 'Phone number' => 'text', 'Opening hours' => 'text', 'Latitude' => 'text', 'Longitude' => 'text', 'Google Maps URL' => 'url', 'Popular tag (yes or empty)' => 'text', 'Coming soon (yes or empty)' => 'text', 'Map label on left (yes or empty)' => 'text'),
            'renewplus_result' => array('Treatment name' => 'text', 'Before image URL' => 'url', 'After image URL' => 'url', 'Category (hair/skin)' => 'text', 'Detail URL' => 'url'),
            'renewplus_testimonial' => array('Patient location' => 'text', 'Star rating (1-5)' => 'number', 'Review source' => 'text'),
            'renewplus_slide' => array('Eyebrow' => 'text', 'Button text' => 'text', 'Button URL' => 'url', 'Mobile image URL' => 'url'),
            'renewplus_award' => array('Year' => 'text'),
            'renewplus_gallery' => array('Caption detail' => 'text'),
            'renewplus_enquiry' => array('Enquiry type' => 'text', 'Email' => 'email', 'Phone' => 'text', 'Proposed city' => 'text', 'Investment capacity' => 'text', 'Background' => 'text', 'Status' => 'text'),
        );
        foreach ($fields as $type => $f)
            add_meta_box('renewplus_fields', 'Renew Plus Details', function ($post) use ($f) {
                wp_nonce_field('renewplus_meta_save', 'renewplus_meta_nonce');
                echo '<table class="form-table"><tbody>';
                foreach ($f as $label => $kind) {
                    $key = self::meta_key($label);
                    $value = get_post_meta($post->ID, $key, true);
                    echo '<tr><th><label for="' . esc_attr($key) . '">' . esc_html($label) . '</label></th><td>';
                    if ($kind === 'textarea')
                        echo '<textarea class="large-text" rows="3" id="' . esc_attr($key) . '" name="' . esc_attr($key) . '">' . esc_textarea($value) . '</textarea>';
                    else
                        echo '<input class="regular-text" type="' . esc_attr($kind) . '" id="' . esc_attr($key) . '" name="' . esc_attr($key) . '" value="' . esc_attr($value) . '">';
                    echo '</td></tr>';
                }
                echo '</tbody></table>';
            }, $type, 'normal', 'default');
    }
    /* Treatment Details pages: keep one Treatment entry per page, with its Detail page URL pointing at the page. */
    private static function treatment_for_page($page_id)
    {
        $found = get_posts(array('post_type' => 'renewplus_treatment', 'post_status' => 'any', 'numberposts' => 1, 'fields' => 'ids', 'meta_key' => '_renewplus_source_page_id', 'meta_value' => $page_id));
        return $found ? (int) $found[0] : 0;
    }
    /* Live detail-page URL for a treatment: follows the page's current slug, so list links never go stale. */
    public static function treatment_detail_url($treatment_id)
    {
        $page_id = absint(get_post_meta($treatment_id, '_renewplus_source_page_id', true));
        if (!$page_id)
            $page_id = absint(get_post_meta($treatment_id, '_renewplus_linked_page_id', true));
        $stored = (string) get_post_meta($treatment_id, '_renewplus_detail_page_url', true);
        if (!$page_id && $stored) {
            $page_id = absint(url_to_postid($stored));
            if ($page_id)
                update_post_meta($treatment_id, '_renewplus_linked_page_id', $page_id);
        }
        if (!$page_id && $stored) {
            /* stored URL points at an old slug: WordPress keeps previous slugs in _wp_old_slug */
            $path = trim((string) wp_parse_url($stored, PHP_URL_PATH), '/');
            $last = $path === '' ? '' : basename($path);
            if ($last) {
                $old = get_posts(array('post_type' => 'page', 'post_status' => 'publish', 'numberposts' => 1, 'fields' => 'ids', 'meta_key' => '_wp_old_slug', 'meta_value' => $last));
                if ($old)
                    $page_id = (int) $old[0];
            }
        }
        if (!$page_id) {
            /* last resort: details page created from the sample slug that matches this treatment's slug */
            $by_sample = get_posts(array('post_type' => 'page', 'post_status' => 'publish', 'numberposts' => 1, 'fields' => 'ids', 'meta_key' => '_renewplus_service_sample_slug', 'meta_value' => get_post_field('post_name', $treatment_id)));
            if ($by_sample)
                $page_id = (int) $by_sample[0];
        }
        if ($page_id && !get_post_meta($treatment_id, '_renewplus_source_page_id', true))
            update_post_meta($treatment_id, '_renewplus_linked_page_id', $page_id);
        if ($page_id && get_post_status($page_id) === 'publish') {
            $url = get_permalink($page_id);
            if ($url) {
                if ($stored !== $url)
                    update_post_meta($treatment_id, '_renewplus_detail_page_url', esc_url_raw($url));
                return $url;
            }
        }
        return $stored ?: get_permalink($treatment_id);
    }
    public static function sync_treatment_from_page($page_id, $page)
    {
        if (wp_is_post_revision($page_id) || (defined('DOING_AUTOSAVE') && DOING_AUTOSAVE) || $page->post_status !== 'publish')
            return;
        if (get_post_meta($page_id, '_wp_page_template', true) !== 'page-treatment-details.php')
            return;
        $url = get_permalink($page_id);
        $id = self::treatment_for_page($page_id);
        if (!$id) {
            $id = wp_insert_post(array('post_type' => 'renewplus_treatment', 'post_status' => 'publish', 'post_title' => $page->post_title, 'post_excerpt' => '', 'menu_order' => 99), true);
            if (is_wp_error($id))
                return;
            update_post_meta($id, '_renewplus_source_page_id', $page_id);
            $sample = array();
            if (function_exists('renewplus_treatment_samples')) {
                $slug = get_post_meta($page_id, '_renewplus_service_sample_slug', true);
                foreach (renewplus_treatment_samples() as $s)
                    if ($s['slug'] === $slug)
                        $sample = $s;
            }
            if ($sample) {
                update_post_meta($id, '_renewplus_category_label', $sample['kind']);
                update_post_meta($id, '_renewplus_subtitle', $sample['short']);
                $term = $sample['category'];
                if (!term_exists($term, 'renewplus_treatment_category'))
                    wp_insert_term(ucfirst($term), 'renewplus_treatment_category', array('slug' => $term));
                wp_set_object_terms($id, $term, 'renewplus_treatment_category');
            }
        }
        update_post_meta($id, '_renewplus_detail_page_url', esc_url_raw($url));
    }
    public static function trash_treatment_for_page($post_id)
    {
        if (get_post_type($post_id) !== 'page')
            return;
        $id = self::treatment_for_page($post_id);
        if ($id)
            wp_trash_post($id);
    }
    private static function meta_key($label)
    {
        return '_renewplus_' . trim(preg_replace('/[^a-z0-9]+/', '_', strtolower($label)), '_');
    }
    public static function save_meta($post_id, $post)
    {
        if (!isset($_POST['renewplus_meta_nonce']) || !wp_verify_nonce(sanitize_text_field(wp_unslash($_POST['renewplus_meta_nonce'])), 'renewplus_meta_save'))
            return;
        if (defined('DOING_AUTOSAVE') && DOING_AUTOSAVE)
            return;
        if (wp_is_post_revision($post_id) || !current_user_can('edit_post', $post_id))
            return;
        $fields = array('Caption detail' => 'text', 'Year' => 'text', 'Category label' => 'text', 'Subtitle' => 'text', 'Detail page URL' => 'url', 'Icon class' => 'text', 'City' => 'text', 'Area' => 'text', 'State' => 'text', 'Full address' => 'textarea', 'Phone number' => 'text', 'Opening hours' => 'text', 'Latitude' => 'text', 'Longitude' => 'text', 'Google Maps URL' => 'url', 'Popular tag (yes or empty)' => 'text', 'Coming soon (yes or empty)' => 'text', 'Map label on left (yes or empty)' => 'text', 'Treatment name' => 'text', 'Before image URL' => 'url', 'After image URL' => 'url', 'Category (hair/skin)' => 'text', 'Detail URL' => 'url', 'Patient location' => 'text', 'Star rating (1-5)' => 'number', 'Review source' => 'text', 'Eyebrow' => 'text', 'Button text' => 'text', 'Button URL' => 'url', 'Mobile image URL' => 'url', 'Enquiry type' => 'text', 'Email' => 'email', 'Phone' => 'text', 'Proposed city' => 'text', 'Investment capacity' => 'text', 'Background' => 'text', 'Status' => 'text');
        foreach ($fields as $label => $kind) {
            $key = self::meta_key($label);
            if (!isset($_POST[$key]))
                continue;
            $raw = wp_unslash($_POST[$key]);
            if ($kind === 'url')
                $value = esc_url_raw($raw);
            elseif ($kind === 'textarea')
                $value = sanitize_textarea_field($raw);
            elseif ($kind === 'email')
                $value = sanitize_email($raw);
            elseif ($kind === 'number')
                $value = max(1, min(5, absint($raw)));
            else
                $value = sanitize_text_field($raw);
            update_post_meta($post_id, $key, $value);
        }
    }
    private static function query_cards($type, $limit = 4, $taxonomy = '', $term = '')
    {
        $args = array('post_type' => $type, 'post_status' => 'publish', 'posts_per_page' => max(1, min(24, absint($limit))), 'orderby' => array('menu_order' => 'ASC', 'date' => 'DESC'));
        if ($taxonomy && $term)
            $args['tax_query'] = array(array('taxonomy' => $taxonomy, 'field' => 'slug', 'terms' => sanitize_title($term)));
        $q = new WP_Query($args);
        if (!$q->have_posts())
            return '<p class="renewplus-empty">Content will appear here once published in Renew Plus Core.</p>';
        $out = '<div class="renewplus-card-grid">';
        while ($q->have_posts()) {
            $q->the_post();
            $out .= '<article class="renewplus-card">';
            if (has_post_thumbnail())
                $out .= '<a href="' . esc_url(get_permalink()) . '">' . get_the_post_thumbnail(get_the_ID(), 'medium', array('loading' => 'lazy')) . '</a>';
            $out .= '<h3><a href="' . esc_url(get_permalink()) . '">' . esc_html(get_the_title()) . '</a></h3>';
            $out .= '<div>' . wp_kses_post(get_the_excerpt() ?: wp_trim_words(get_the_content(), 24)) . '</div></article>';
        }
        wp_reset_postdata();
        return $out . '</div>';
    }
    public static function clinic_data($id)
    {
        $m = function ($k) use ($id) {
            return (string) get_post_meta($id, '_renewplus_' . $k, true);
        };
        $city = $m('city') ?: get_the_title($id);
        $state = $m('state');
        $area = $m('area');
        $addr = $m('full_address');
        $thumb_id = get_post_thumbnail_id($id);
        $asset = $thumb_id ? (string) get_post_meta($thumb_id, '_renewplus_asset', true) : '';
        return array(
            'id' => (int) $id,
            'url' => get_permalink($id),
            'slug' => get_post_field('post_name', $id),
            'city' => $city,
            'state' => $state,
            'area' => $area,
            'addr' => $addr,
            'phone' => $m('phone_number') ?: self::contact_phone(),
            'hours' => $m('opening_hours') ?: '9:00 AM – 8:00 PM',
            'lat' => (float) $m('latitude'),
            'lng' => (float) $m('longitude'),
            'soon' => $m('coming_soon_yes_or_empty') !== '',
            'popular' => $m('popular_tag_yes_or_empty') !== '',
            'left' => $m('map_label_on_left_yes_or_empty') !== '',
            'img' => $thumb_id ? wp_get_attachment_image_url($thumb_id, 'large') : '',
            'icon' => strpos($asset, 'cities/') === 0,
            'map' => $m('google_maps_url') ?: 'https://www.google.com/maps/search/?api=1&query=' . rawurlencode('Renew Plus Hair and Skin Care, ' . ($addr ?: $city))
        );
    }
    public static function clinic_locations_shortcode($a)
    {
        $q = new WP_Query(array('post_type' => 'renewplus_clinic', 'post_status' => 'publish', 'posts_per_page' => 60, 'orderby' => array('menu_order' => 'ASC', 'date' => 'ASC')));
        $live = array();
        $places = array();
        while ($q->have_posts()) {
            $q->the_post();
            $d = self::clinic_data(get_the_ID());
            if ($d['lat'] || $d['lng'])
                $places[] = array('slug' => $d['slug'], 'name' => $d['city'], 'lat' => $d['lat'], 'lng' => $d['lng'], 'soon' => $d['soon'], 'left' => $d['left'], 'state' => $d['state']);
            if (!$d['soon'])
                $live[] = $d;
        }
        wp_reset_postdata();
        if (!$live)
            return '<p class="renewplus-empty">Clinics will appear here once published in Renew Plus Core.</p>';
        $states = array();
        foreach ($live as $d)
            $states[$d['state']] = ($states[$d['state']] ?? 0) + 1;
        $svg = function ($n) {
            return '<svg class="ico"><use href="#i-' . $n . '" /></svg>';
        };
        $o = '<div class="lc-wrap" style="padding:0"><div class="lc-bar"><label class="lc-search">' . $svg('pin') . '<input type="search" id="lcSearch" placeholder="Search by city, area or PIN code" aria-label="Search locations" autocomplete="off"></label><button type="button" class="lc-reset" id="lcReset" aria-label="Reset filters" title="Reset filters">&#8635;</button><div class="lc-pills" role="tablist" aria-label="Filter by state"><button type="button" role="tab" class="lc-pill is-active" data-filter="All" aria-selected="true">All (' . count($live) . ')</button>';
        foreach ($states as $st => $n)
            $o .= '<button type="button" role="tab" class="lc-pill" data-filter="' . esc_attr($st) . '" aria-selected="false">' . esc_html($st) . ' (' . $n . ')</button>';
        $o .= '</div><div class="lc-view" role="group" aria-label="View"><button type="button" class="is-active" data-view="list">List View</button><button type="button" data-view="map">Map View</button></div></div>';
        $o .= '<div class="lc-main" id="lcMain"><div class="lc-list"><p class="lc-count" id="lcCount" aria-live="polite"></p><div class="lc-cards" id="lcCards">';
        foreach ($live as $d) {
            $text = strtolower($d['city'] . ' ' . $d['area'] . ' ' . $d['state'] . ' ' . $d['addr']);
            $o .= '<article class="lc-card" id="' . esc_attr($d['slug']) . '" data-slug="' . esc_attr($d['slug']) . '" data-state="' . esc_attr($d['state']) . '" data-text="' . esc_attr($text) . '"><div class="lc-photo' . (($d['img'] && !$d['icon']) ? '' : ' lc-photo--none') . '"><a href="' . esc_url($d['url']) . '">' . (($d['img'] && !$d['icon']) ? '<img src="' . esc_url($d['img']) . '" alt="Renew Plus clinic in ' . esc_attr($d['city']) . '" loading="lazy">' : $svg('pin')) . ($d['popular'] ? '<span class="lc-tag">' . $svg('pin') . 'Popular</span>' : '') . '</a></div>';
            $o .= '<div class="lc-body"><h3><button type="button" class="lc-focus" data-focus="' . esc_attr($d['slug']) . '">' . esc_html($d['city']) . '</button></h3><p class="lc-area">' . $svg('pin') . esc_html($d['area'] ? $d['area'] . ', ' . $d['city'] : $d['city']) . '</p>' . ($d['addr'] ? '<p class="lc-addr">' . esc_html($d['addr']) . '</p>' : '') . '<p class="lc-open"><b>Open Today</b><span>' . esc_html($d['hours']) . '</span></p></div>';
            $o .= '<div class="lc-actions"><a class="lc-ic lc-ic--dir" href="' . esc_url($d['map']) . '" target="_blank" rel="noopener" aria-label="Get directions to ' . esc_attr($d['city']) . '" title="Get directions"><svg viewBox="0 0 24 24"><path d="m3 11 18-8-8 18-2-8Z" /></svg></a><a class="lc-ic lc-ic--call" href="tel:' . esc_attr(preg_replace('/[^\d+]/', '', $d['phone'])) . '" aria-label="Call Renew Plus ' . esc_attr($d['city']) . '" title="Call"><svg viewBox="0 0 24 24"><path d="M5 4h4l2 5-2.5 1.5a11 11 0 0 0 5 5L15 13l5 2v4a2 2 0 0 1-2 2A16 16 0 0 1 3 6a2 2 0 0 1 2-2Z" /></svg></a><a class="lc-view-link" href="' . esc_url($d['url']) . '" aria-label="View ' . esc_attr($d['city']) . ' clinic page">View Clinic <span>&rarr;</span></a></div></article>';
        }
        $o .= '</div><p class="lc-empty" id="lcEmpty" hidden>No locations match your search. Try another city, area or PIN code.</p><div class="lc-more"><button type="button" class="btn btn-light" id="lcMore">View All Locations <span>&rarr;</span></button></div></div>';
        $o .= '<div class="lc-side"><div class="lc-map-card"><div class="lc-map-title"><h2>Our Locations</h2><p>' . count($live) . ' clinics across ' . esc_html(implode(', ', array_keys($states))) . '.</p></div><div id="lcMap" class="lc-map" role="region" aria-label="Map of Renew Plus clinics"></div><div class="lc-soon">' . $svg('sparkle') . '<div><b>Expanding for You</b><span>More locations coming soon!</span></div></div></div>';
        $o .= '<div class="lc-help"><div class="lc-help-text"><p class="eyebrow">NEED HELP CHOOSING?</p><h3>Talk to our team</h3><p>We&rsquo;ll help you find the nearest clinic and choose the right location for you.</p></div><a class="btn btn-primary" href="tel:' . esc_attr(preg_replace('/[^\d+]/', '', self::contact_phone())) . '">Call Us <span>&rarr;</span></a></div></div></div>';
        $o .= '<p class="cl-contact">Call <a href="tel:' . esc_attr(preg_replace('/[^\d+]/', '', self::contact_phone())) . '">' . esc_html(self::contact_phone()) . '</a> or write to <a href="mailto:' . esc_attr(self::contact_email()) . '">' . esc_html(self::contact_email()) . '</a>.</p></div>';
        return '<script>window.RENEW_LOCATIONS = ' . wp_json_encode($places, JSON_HEX_TAG | JSON_HEX_AMP) . ';</script>' . $o;
    }
    public static function awards_shortcode($a)
    {
        $a = shortcode_atts(array('limit' => 24), $a, 'renewplus_awards');
        $q = new WP_Query(array('post_type' => 'renewplus_award', 'post_status' => 'publish', 'posts_per_page' => max(1, min(48, absint($a['limit']))), 'orderby' => array('menu_order' => 'ASC', 'date' => 'DESC')));
        if (!$q->have_posts())
            return '<section class="renewplus-shortcode renewplus-awards"><p class="renewplus-empty">Awards will appear here once published in Renew Plus Core.</p></section>';
        $out = '<section class="renewplus-shortcode renewplus-awards"><div class="aw-grid aw-grid--4">';
        while ($q->have_posts()) {
            $q->the_post();
            $id = get_the_ID();
            $year = get_post_meta($id, '_renewplus_year', true);
            $out .= '<article class="aw-item reveal"><figure>' . (has_post_thumbnail() ? get_the_post_thumbnail($id, 'medium', array('loading' => 'lazy', 'alt' => get_the_title())) : '') . '</figure><div><h3>' . esc_html(get_the_title()) . '</h3>' . ($year ? '<span>' . esc_html($year) . '</span>' : '') . '</div></article>';
        }
        wp_reset_postdata();
        return $out . '</div></section>';
    }
    public static function gallery_shortcode($a)
    {
        $a = shortcode_atts(array('category' => '', 'limit' => 60), $a, 'renewplus_gallery');
        $args = array('post_type' => 'renewplus_gallery', 'post_status' => 'publish', 'posts_per_page' => max(1, min(120, absint($a['limit']))), 'orderby' => array('menu_order' => 'ASC', 'date' => 'ASC'));
        if ($a['category'])
            $args['tax_query'] = array(array('taxonomy' => 'renewplus_gallery_category', 'field' => 'slug', 'terms' => sanitize_title($a['category'])));
        $q = new WP_Query($args);
        if (!$q->have_posts())
            return '<section class="renewplus-shortcode renewplus-gallery"><p class="renewplus-empty">Gallery images will appear here once published in Renew Plus Core.</p></section>';
        $items = '';
        $used = array();
        while ($q->have_posts()) {
            $q->the_post();
            $id = get_the_ID();
            $terms = get_the_terms($id, 'renewplus_gallery_category');
            $term = $terms && !is_wp_error($terms) ? $terms[0] : null;
            if ($term)
                $used[$term->term_id] = $term;
            $title = get_the_title();
            $detail = get_post_meta($id, '_renewplus_caption_detail', true);
            $cat = $term ? $term->name : '';
            $img = get_the_post_thumbnail($id, 'large', array('loading' => 'lazy', 'alt' => $title));
            $items .= '<figure class="gl-item" data-cat="' . esc_attr($cat) . '"><button type="button" class="gl-open" aria-label="View ' . esc_attr($title) . '">' . $img . '</button><figcaption><strong>' . esc_html($title) . '</strong><span>' . esc_html(trim($cat . ($cat && $detail ? ' · ' : '') . $detail)) . '</span></figcaption></figure>';
        }
        wp_reset_postdata();
        $btns = '<button type="button" role="tab" class="gl-btn is-active" data-filter="All" aria-selected="true">All</button>';
        if (!$a['category'])
            foreach (get_terms(array('taxonomy' => 'renewplus_gallery_category', 'hide_empty' => true, 'orderby' => 'term_id')) as $t)
                if (!is_wp_error($t))
                    $btns .= '<button type="button" role="tab" class="gl-btn" data-filter="' . esc_attr($t->name) . '" aria-selected="false">' . esc_html($t->name) . '</button>';
        return '<section class="renewplus-shortcode renewplus-gallery"><div class="gl-filters" role="tablist" aria-label="Filter gallery by treatment">' . $btns . '</div><p class="gl-count" id="glCount" aria-live="polite"></p><div class="gl-grid" id="glGrid">' . $items . '</div><dialog class="lightbox" id="lightbox" aria-label="Image viewer"><button type="button" class="lb-close" aria-label="Close">&times;</button><button type="button" class="lb-nav lb-prev" aria-label="Previous">&lsaquo;</button><figure><img id="lbImg" alt=""><figcaption id="lbCap"></figcaption></figure><button type="button" class="lb-nav lb-next" aria-label="Next">&rsaquo;</button></dialog></section>';
    }
    /* Plain-text lists (one name per line) for form option fields, e.g. the Customizer booking popup. */
    private static function name_list($type, $skip_soon, $category = '')
    {
        $out = array();
        $args = array('post_type' => $type, 'post_status' => 'publish', 'numberposts' => -1, 'orderby' => array('menu_order' => 'ASC', 'date' => 'ASC'));
        if ($type === 'renewplus_treatment' && $category)
            $args['tax_query'] = array(array('taxonomy' => 'renewplus_treatment_category', 'field' => 'slug', 'terms' => $category));
        foreach (get_posts($args) as $p) {
            if ($skip_soon && get_post_meta($p->ID, '_renewplus_coming_soon_yes_or_empty', true) !== '')
                continue;
            $out[] = $type === 'renewplus_clinic' ? (get_post_meta($p->ID, '_renewplus_city', true) ?: $p->post_title) : $p->post_title;
        }
        if (!$out && $type === 'renewplus_treatment' && $category && function_exists('renewplus_treatment_list'))
            foreach (renewplus_treatment_list($category) as $treatment)
                $out[] = $treatment['title'];
        return implode("\n", $out);
    }
    public static function clinic_list_shortcode()
    {
        return self::name_list('renewplus_clinic', true);
    }
    public static function treatment_list_shortcode($atts)
    {
        $atts = shortcode_atts(array('category' => ''), $atts, 'renewplus_treatment_list');
        $category = sanitize_title($atts['category']);
        return self::name_list('renewplus_treatment', false, $category);
    }
    public static function clinics_shortcode($a)
    {
        $a = shortcode_atts(array('limit' => 24), $a, 'renewplus_clinics');
        $q = new WP_Query(array('post_type' => 'renewplus_clinic', 'post_status' => 'publish', 'posts_per_page' => max(1, min(48, absint($a['limit']))), 'orderby' => array('menu_order' => 'ASC', 'date' => 'ASC')));
        if (!$q->have_posts())
            return '<section class="renewplus-shortcode renewplus-clinics"><p class="renewplus-empty">Clinics will appear here once published in Renew Plus Core.</p></section>';
        $out = '<section class="renewplus-shortcode renewplus-clinics"><div class="clinic-grid">';
        while ($q->have_posts()) {
            $q->the_post();
            $id = get_the_ID();
            $city = get_post_meta($id, '_renewplus_city', true) ?: get_the_title();
            $state = get_post_meta($id, '_renewplus_state', true);
            $addr = get_post_meta($id, '_renewplus_full_address', true);
            $phone = get_post_meta($id, '_renewplus_phone_number', true);
            $map = get_post_meta($id, '_renewplus_google_maps_url', true);
            $img = get_the_post_thumbnail_url($id, 'large');
            $out .= '<article class="clinic-card reveal" id="' . esc_attr(get_post_field('post_name', $id)) . '"><div class="clinic-photo" role="img" aria-label="Renew Plus clinic in ' . esc_attr($city) . '"' . ($img ? ' style="background-image:url(\'' . esc_url($img) . '\')"' : '') . '></div><div class="cc-body"><div><h3>' . esc_html($city) . '</h3><p>' . esc_html($state) . '</p>' . ($addr ? '<p>' . nl2br(esc_html($addr)) . '</p>' : '') . ($phone ? '<p><a href="tel:' . esc_attr(preg_replace('/[^\d+]/', '', $phone)) . '">' . esc_html($phone) . '</a></p>' : '') . '</div>' . ($map ? '<a href="' . esc_url($map) . '" target="_blank" rel="noopener" aria-label="View ' . esc_attr($city) . ' on the map">&rarr;</a>' : '') . '</div></article>';
        }
        wp_reset_postdata();
        return $out . '</div></section>';
    }
    public static function treatments_shortcode($a)
    {
        $a = shortcode_atts(array('category' => '', 'columns' => 4, 'limit' => 24), $a, 'renewplus_treatments');
        $args = array('post_type' => 'renewplus_treatment', 'post_status' => 'publish', 'posts_per_page' => max(1, min(48, absint($a['limit']))), 'orderby' => array('menu_order' => 'ASC', 'date' => 'ASC'));
        if ($a['category'])
            $args['tax_query'] = array(array('taxonomy' => 'renewplus_treatment_category', 'field' => 'slug', 'terms' => sanitize_title($a['category'])));
        $q = new WP_Query($args);
        if (!$q->have_posts())
            return '<section class="renewplus-shortcode renewplus-treatments"><p class="renewplus-empty">Treatments will appear here once published in Renew Plus Core.</p></section>';
        $out = '<section class="renewplus-shortcode renewplus-treatments"><div class="tr-grid">';
        while ($q->have_posts()) {
            $q->the_post();
            $id = get_the_ID();
            $url = self::treatment_detail_url($id);
            $tag = get_post_meta($id, '_renewplus_category_label', true);
            $sub = get_post_meta($id, '_renewplus_subtitle', true);
            $out .= '<article class="tr-card reveal"><a class="tr-photo" href="' . esc_url($url) . '">' . (has_post_thumbnail() ? get_the_post_thumbnail($id, 'large', array('loading' => 'lazy')) : '') . ($tag ? '<span class="tr-tag">' . esc_html($tag) . '</span>' : '') . '</a>';
            $out .= '<div class="tr-body"><h3><a href="' . esc_url($url) . '">' . esc_html(get_the_title()) . '</a></h3>' . ($sub ? '<small>' . esc_html($sub) . '</small>' : '') . '<p>' . esc_html(get_the_excerpt() ?: wp_trim_words(get_the_content(), 24)) . '</p><a class="text-link" href="' . esc_url($url) . '">Learn more <span>&rarr;</span></a></div></article>';
        }
        wp_reset_postdata();
        return $out . '</div></section>';
    }
    public static function results_shortcode($a)
    {
        $a = shortcode_atts(array('category' => '', 'limit' => 24), $a, 'renewplus_results');
        $args = array('post_type' => 'renewplus_result', 'post_status' => 'publish', 'posts_per_page' => max(1, min(48, absint($a['limit']))), 'orderby' => array('menu_order' => 'ASC', 'date' => 'ASC'));
        if ($a['category'])
            $args['tax_query'] = array(array('taxonomy' => 'renewplus_result_category', 'field' => 'slug', 'terms' => sanitize_title($a['category'])));
        $q = new WP_Query($args);
        if (!$q->have_posts())
            return '<section class="renewplus-shortcode renewplus-results"><p class="renewplus-empty">Patient transformations will appear here once published in Renew Plus Core.</p></section>';
        $out = '<section class="renewplus-shortcode renewplus-results"><div class="result-grid">';
        while ($q->have_posts()) {
            $q->the_post();
            $id = get_the_ID();
            $name = get_post_meta($id, '_renewplus_treatment_name', true) ?: get_the_title();
            $img = get_the_post_thumbnail_url($id, 'large') ?: get_post_meta($id, '_renewplus_after_image_url', true);
            $out .= '<article class="result-card reveal"><div class="before-after" role="img" aria-label="' . esc_attr($name) . ' before and after"' . ($img ? ' style="background-image:url(\'' . esc_url($img) . '\')"' : '') . '></div><h3>' . esc_html($name) . '</h3><p>' . esc_html(get_the_excerpt() ?: wp_trim_words(get_the_content(), 24)) . '</p></article>';
        }
        wp_reset_postdata();
        return $out . '</div></section>';
    }
    public static function testimonials_shortcode($a)
    {
        $a = shortcode_atts(array('limit' => 3), $a, 'renewplus_testimonials');
        return '<section class="renewplus-shortcode renewplus-testimonials">' . self::query_cards('renewplus_testimonial', absint($a['limit'])) . '</section>';
    }
    public static function slider_shortcode($a)
    {
        $a = shortcode_atts(array('id' => 0), $a, 'renewplus_slider');
        $id = absint($a['id']);
        if ($id) {
            $p = get_post($id);
            if ($p && $p->post_type === 'renewplus_slide' && $p->post_status === 'publish')
                return '<section class="renewplus-slider"><h2>' . esc_html($p->post_title) . '</h2>' . wp_kses_post(apply_filters('the_content', $p->post_content)) . '</section>';
            return '';
        }
        return self::query_cards('renewplus_slide', 5);
    }
    public static function contact_shortcode($a)
    {
        $a = shortcode_atts(array('id' => 'patient-enquiry'), $a, 'renewplus_contact_form');
        $id = sanitize_key($a['id']);
        $action = esc_url(admin_url('admin-post.php'));
        $out = '<form class="renewplus-contact-form" method="post" action="' . $action . '"><input type="hidden" name="action" value="renewplus_submit_enquiry"><input type="hidden" name="form_id" value="' . esc_attr($id) . '">';
        $out .= wp_nonce_field('renewplus_submit_enquiry', 'renewplus_form_nonce', true, false);
        $out .= '<p><label>Name <span aria-hidden="true">*</span><input required name="customer_name" autocomplete="name" maxlength="120"></label></p>';
        $out .= '<p><label>Email <span aria-hidden="true">*</span><input required type="email" name="customer_email" autocomplete="email" maxlength="190"></label></p>';
        $out .= '<p><label>Phone<input name="customer_phone" type="tel" autocomplete="tel" maxlength="40"></label></p>';
        $out .= '<p><label>Enquire for <select name="enquiry_for"><option value="Hair Treatment">Hair Treatment</option><option value="Skin Treatment">Skin Treatment</option><option value="Partner">Partner</option></select></label></p>';
        $out .= '<p><label>How can we help?<textarea name="message" rows="4" maxlength="4000"></textarea></label></p>';
        $out .= '<p class="renewplus-honeypot" aria-hidden="true"><label>Leave this field empty<input tabindex="-1" autocomplete="off" name="website"></label></p>';
        $out .= '<p><label><input required type="checkbox" name="consent" value="1"> I agree to be contacted about this enquiry.</label></p>';
        $out .= '<button type="submit">Submit Enquiry</button></form>';
        return $out;
    }

    /**
     * Send enquiry to Laravel Website Enquiry API
     */
    private static function send_enquiry_to_laravel($data)
    {
        $api_url = 'https://crm.renewhairandskincare.com/api/public/enquiries/website';

        // Prepare message in the required format
        $api_message = 'enquire message: ' . trim($data['message'] ?? '');

        if (!empty($data['clinic'])) {
            $api_message .= "\n**Clinic**: " . $data['clinic'];
        }

        if (!empty($data['treatment'])) {
            $api_message .= "\n**Treatment**: " . $data['treatment'];
        }

        if (!empty($data['date'])) {
            $api_message .= "\n**Preferred date**: " . $data['date'];
        }

        // Exact API payload
        $payload = [
            'name' => $data['name'],
            'mobile_number' => preg_replace(
                '/\D+/',
                '',
                $data['phone'] ?? ''
            ),
            'email' => $data['email'],
            'message' => $api_message,
        ];

        $response = wp_remote_post($api_url, [
            'timeout' => 20,
            'redirection' => 0,
            'headers' => [
                'Content-Type' => 'application/json',
                'Accept' => 'application/json',
                'Origin' => untrailingslashit(home_url()),
            ],
            'body' => wp_json_encode($payload),
        ]);

        if (is_wp_error($response)) {
            error_log(
                'RenewPlus Laravel API Error: ' .
                $response->get_error_message()
            );

            return [
                'status' => 'failed',
                'reference' => null,
            ];
        }

        $http_code = wp_remote_retrieve_response_code($response);
        error_log(
            '[RenewPlus Laravel] HTTP Status: ' . $http_code
        );

        error_log(
            '[RenewPlus Laravel] Response: ' .
            wp_remote_retrieve_body($response)
        );

        $response_body = json_decode(
            wp_remote_retrieve_body($response),
            true
        );

        if (
            $http_code >= 200 &&
            $http_code < 300 &&
            !empty($response_body['success'])
        ) {
            return [
                'status' => 'success',
                'reference' => $response_body['reference'] ?? null,
            ];
        }

        if ($http_code === 409) {
            return [
                'status' => 'duplicate',
                'reference' => null,
            ];
        }

        error_log(
            'RenewPlus Laravel API HTTP Error: ' . $http_code
        );

        return [
            'status' => 'failed',
            'reference' => null,
        ];
    }

    /**
     * Public enquiry form guard: caps field lengths server-side (the form's maxlength is only a browser hint) and
     * limits each visitor IP to 5 submissions per 10 minutes. Returns false when the visitor is over the limit.
     */
    private static function enquiry_guard()
    {
        $limits = array('customer_name' => 120, 'name' => 120, 'customer_email' => 190, 'email' => 190, 'customer_phone' => 40, 'phone' => 40, 'message' => 4000, 'clinic' => 190, 'treatment' => 190, 'date' => 40, 'city' => 120, 'investment' => 120, 'background' => 1000, 'enquiry_for' => 40, 'form_id' => 60);
        foreach ($limits as $key => $max) {
            if (isset($_POST[$key]) && is_string($_POST[$key]))
                $_POST[$key] = mb_substr($_POST[$key], 0, $max);
        }
        $ip = isset($_SERVER['REMOTE_ADDR']) ? sanitize_text_field(wp_unslash($_SERVER['REMOTE_ADDR'])) : '';
        $key = 'renewplus_enq_' . md5($ip);
        $count = (int) get_transient($key);
        if ($count >= 5)
            return false;
        set_transient($key, $count + 1, 10 * MINUTE_IN_SECONDS);
        return true;
    }
    /**
     * Person's name: 2-60 characters, letters (any language) plus spaces, dots, apostrophes and hyphens. No digits or symbols.
     */
    private static function is_valid_name($name)
    {
        $name = trim($name);
        return mb_strlen($name) >= 2 && mb_strlen($name) <= 60 && (bool) preg_match('/^\p{L}[\p{L}\p{M}\s.\'’-]*$/u', $name);
    }
    /**
     * Indian mobile number: optional +91 / 91 / 0 prefix, then 10 digits starting with 6-9. Only digits, +, (), -
     * and spaces are allowed, and a number made of one repeated digit (9999999999) is rejected.
     */
    private static function is_valid_phone($phone)
    {
        if (!preg_match('/^[0-9+()\-\s]+$/', $phone)) return false;
        $digits = preg_replace('/\D/', '', $phone);
        if (strlen($digits) === 12 && strpos($digits, '91') === 0) $digits = substr($digits, 2);
        elseif (strlen($digits) === 11 && $digits[0] === '0') $digits = substr($digits, 1);
        return (bool) preg_match('/^[6-9]\d{9}$/', $digits) && !preg_match('/^(\d)\1{9}$/', $digits);
    }
    public static function submit_enquiry_ajax()
    {
        if (!isset($_POST['renewplus_form_nonce']) || !wp_verify_nonce(sanitize_text_field(wp_unslash($_POST['renewplus_form_nonce'])), 'renewplus_submit_enquiry'))
            wp_send_json_error(array('message' => 'Security verification failed.'), 403);
        if (!empty($_POST['website']))
            wp_send_json_success();
        if (!self::enquiry_guard())
            wp_send_json_error(array('message' => 'Too many requests. Please try again in a few minutes.'), 429);
        $name = sanitize_text_field(wp_unslash($_POST['customer_name'] ?? $_POST['name'] ?? ''));
        $email = sanitize_email(wp_unslash($_POST['customer_email'] ?? $_POST['email'] ?? ''));
        $phone = sanitize_text_field(wp_unslash($_POST['customer_phone'] ?? $_POST['phone'] ?? ''));
        $message = sanitize_textarea_field(wp_unslash($_POST['message'] ?? ''));
        $form = sanitize_key(wp_unslash($_POST['form_id'] ?? 'general-contact'));
        $enquiry_for = sanitize_text_field(wp_unslash($_POST['enquiry_for'] ?? 'Treatment Enquiry'));
        if (!in_array($enquiry_for, array('Hair Treatment', 'Skin Treatment', 'Partner'), true))
            $enquiry_for = 'Treatment Enquiry';
        $clinic = sanitize_text_field(wp_unslash($_POST['clinic'] ?? ''));
        $treatment = sanitize_text_field(wp_unslash($_POST['treatment'] ?? ''));
        $date = sanitize_text_field(wp_unslash($_POST['date'] ?? ''));
        $city = sanitize_text_field(wp_unslash($_POST['city'] ?? ''));
        $investment = sanitize_text_field(wp_unslash($_POST['investment'] ?? ''));
        $background = sanitize_text_field(wp_unslash($_POST['background'] ?? ''));
        if ($enquiry_for === 'Partner')
            $message .= ($message ? "\n\n" : '') . 'Proposed city: ' . ($city ?: '—') . "\nInvestment capacity: " . ($investment ?: '—') . "\nBackground: " . ($background ?: '—');
        if (!self::is_valid_name($name))
            wp_send_json_error(array('message' => 'Please enter a valid name (letters only).'), 422);
        if ($phone !== '' && !self::is_valid_phone($phone))
            wp_send_json_error(array('message' => 'Please enter a valid phone number.'), 422);
        if (!$name || !is_email($email) || empty($_POST['consent']) || ($enquiry_for === 'Partner' && !$city))
            wp_send_json_error(array('message' => 'Please complete the required fields.'), 422);
        $to = get_option('renewplus_enquiry_recipient', get_option('admin_email'));
        if (!is_email($to))
            $to = get_option('admin_email');
        $id = wp_insert_post(array('post_type' => 'renewplus_enquiry', 'post_status' => 'private', 'post_title' => 'Enquiry - ' . $name . ' - ' . current_time('Y-m-d H:i'), 'post_content' => $message, 'meta_input' => array('_renewplus_enquiry-type' => $form, '_renewplus_name' => $name, '_renewplus_email' => $email, '_renewplus_phone' => $phone, '_renewplus_enquiry_for' => $enquiry_for, '_renewplus_clinic' => $clinic, '_renewplus_treatment' => $treatment, '_renewplus_date' => $date, '_renewplus_proposed_city' => $city, '_renewplus_investment_capacity' => $investment, '_renewplus_background' => $background, '_renewplus_recipient' => $to, '_renewplus_status' => 'new', '_renewplus_consent' => 'yes')), true);
        if (is_wp_error($id))
            wp_send_json_error(array('message' => 'Your enquiry could not be saved.'), 500);

        // Send enquiry to Laravel API before sending email
        $laravel_result = self::send_enquiry_to_laravel([
            'name' => $name,
            'phone' => $phone,
            'email' => $email,
            'message' => $message,
            'clinic' => $clinic,
            'treatment' => $treatment,
            'date' => $date,
        ]);

        // Save Laravel API synchronization status
        update_post_meta(
            $id,
            '_renewplus_laravel_status',
            $laravel_result['status']
        );

        if (!empty($laravel_result['reference'])) {
            update_post_meta(
                $id,
                '_renewplus_laravel_reference',
                $laravel_result['reference']
            );
        }

        $replacements = array('{logo_url}' => esc_url(self::email_logo_url()), '{name}' => esc_html($name), '{email}' => esc_html($email), '{phone}' => esc_html($phone), '{enquiry_for}' => esc_html($enquiry_for), '{clinic}' => esc_html($clinic ?: '—'), '{treatment}' => esc_html($treatment ?: '—'), '{date}' => esc_html($date ?: '—'), '{city}' => esc_html($city ?: '—'), '{investment}' => esc_html($investment ?: '—'), '{background}' => esc_html($background ?: '—'), '{message}' => nl2br(esc_html($message ?: '—')));
        $subject = strtr(self::email_subject_for($enquiry_for), array('{name}' => $name, '{enquiry_for}' => $enquiry_for));
        $body = strtr(self::email_template_for($enquiry_for), $replacements);
        update_post_meta($id, '_renewplus_email_subject', $subject);
        update_post_meta($id, '_renewplus_email_body', $body);
        $sent = wp_mail($to, $subject, $body, array('Content-Type: text/html; charset=UTF-8', 'Reply-To: ' . $name . ' <' . $email . '>'));
        update_post_meta($id, '_renewplus_email_status', $sent ? 'sent' : 'failed');
        wp_send_json_success(array('name' => $name));
    }
    public static function submit_enquiry()
    {
        $redirect = wp_get_referer();
        if (!$redirect)
            $redirect = home_url('/');
        if (!isset($_POST['renewplus_form_nonce']) || !wp_verify_nonce(sanitize_text_field(wp_unslash($_POST['renewplus_form_nonce'])), 'renewplus_submit_enquiry'))
            wp_die('Security verification failed. Please go back and try again.', 'Invalid request', array('response' => 403));
        if (!empty($_POST['website'])) {
            wp_safe_redirect(add_query_arg('enquiry', 'received', $redirect));
            exit;
        }
        if (!self::enquiry_guard())
            wp_die('Too many requests. Please wait a few minutes and try again.', 'Too many requests', array('response' => 429));
        $name = sanitize_text_field(wp_unslash($_POST['customer_name'] ?? $_POST['name'] ?? ''));
        $email = sanitize_email(wp_unslash($_POST['customer_email'] ?? $_POST['email'] ?? ''));
        $phone = sanitize_text_field(wp_unslash($_POST['customer_phone'] ?? $_POST['phone'] ?? ''));
        $message = sanitize_textarea_field(wp_unslash($_POST['message'] ?? ''));
        $form = sanitize_key(wp_unslash($_POST['form_id'] ?? 'general-contact'));
        $enquiry_for = sanitize_text_field(wp_unslash($_POST['enquiry_for'] ?? 'Treatment Enquiry'));
        $allowed = array('Hair Treatment', 'Skin Treatment', 'Partner');
        if (!in_array($enquiry_for, $allowed, true))
            $enquiry_for = 'Treatment Enquiry';
        $clinic = sanitize_text_field(wp_unslash($_POST['clinic'] ?? ''));
        $treatment = sanitize_text_field(wp_unslash($_POST['treatment'] ?? ''));
        $date = sanitize_text_field(wp_unslash($_POST['date'] ?? ''));
        $city = sanitize_text_field(wp_unslash($_POST['city'] ?? ''));
        $investment = sanitize_text_field(wp_unslash($_POST['investment'] ?? ''));
        $background = sanitize_text_field(wp_unslash($_POST['background'] ?? ''));
        // if ($enquiry_for === 'Partner')
        //     $message = sanitize_textarea_field(wp_unslash($_POST['message'] ?? ''));
        //     $city = sanitize_text_field(wp_unslash($_POST['city'] ?? ''));
        //     $investment = sanitize_text_field(wp_unslash($_POST['investment'] ?? ''));
        //     $background = sanitize_text_field(wp_unslash($_POST['background'] ?? ''));
        if (!$name || !self::is_valid_name($name) || ($phone !== '' && !self::is_valid_phone($phone)) || !is_email($email) || empty($_POST['consent']) || ($enquiry_for === 'Partner' && !$city))
            wp_safe_redirect(add_query_arg('enquiry', 'invalid', $redirect));
        else {
            $id = wp_insert_post(array('post_type' => 'renewplus_enquiry', 'post_status' => 'private', 'post_title' => 'Enquiry — ' . $name . ' — ' . current_time('Y-m-d H:i'), 'post_content' => $message, 'meta_input' => array('_renewplus_enquiry-type' => $form, '_renewplus_email' => $email, '_renewplus_phone' => $phone, '_renewplus_status' => 'new', '_renewplus_consent' => 'yes')), true);
            if (!is_wp_error($id)) {
                $to = get_option('renewplus_enquiry_recipient', get_option('admin_email'));
                if (!is_email($to))
                    $to = get_option('admin_email');
                update_post_meta($id, '_renewplus_name', $name);
                update_post_meta($id, '_renewplus_enquiry_for', $enquiry_for);
                update_post_meta($id, '_renewplus_clinic', $clinic);
                update_post_meta($id, '_renewplus_treatment', $treatment);
                update_post_meta($id, '_renewplus_date', $date);
                update_post_meta($id, '_renewplus_proposed_city', $city);
                update_post_meta($id, '_renewplus_investment_capacity', $investment);
                update_post_meta($id, '_renewplus_background', $background);
                update_post_meta($id, '_renewplus_recipient', $to);
                // Send enquiry to Laravel API before wp_mail()
                $laravel_result = self::send_enquiry_to_laravel([
                    'name' => $name,
                    'phone' => $phone,
                    'email' => $email,
                    'message' => $message,
                    'clinic' => $clinic,
                    'treatment' => $treatment,
                    'date' => $date,
                ]);

                update_post_meta(
                    $id,
                    '_renewplus_laravel_status',
                    $laravel_result['status']
                );

                if (!empty($laravel_result['reference'])) {
                    update_post_meta(
                        $id,
                        '_renewplus_laravel_reference',
                        $laravel_result['reference']
                    );
                }
                $replacements = array('{logo_url}' => esc_url(self::email_logo_url()), '{name}' => esc_html($name), '{email}' => esc_html($email), '{phone}' => esc_html($phone), '{enquiry_for}' => esc_html($enquiry_for), '{clinic}' => esc_html($clinic ?: '—'), '{treatment}' => esc_html($treatment ?: '—'), '{date}' => esc_html($date ?: '—'), '{investment}' => esc_html($investment ?: '—'), '{background}' => esc_html($background ?: '—'),  '{city}' => esc_html($city ?: '—'),  '{message}' => nl2br(esc_html($message ?: '—')));
                $subject = strtr(self::email_subject_for($enquiry_for), array('{name}' => $name, '{enquiry_for}' => $enquiry_for));
                $body = strtr(self::email_template_for($enquiry_for), $replacements);
                update_post_meta($id, '_renewplus_email_subject', $subject);
                update_post_meta($id, '_renewplus_email_body', $body);
                $sent = wp_mail($to, $subject, $body, array('Content-Type: text/html; charset=UTF-8', 'Reply-To: ' . $name . ' <' . $email . '>'));
                update_post_meta($id, '_renewplus_email_status', $sent ? 'sent' : 'failed');
                wp_safe_redirect(add_query_arg('enquiry', $sent ? 'success' : 'saved', $redirect));
            } else
                wp_safe_redirect(add_query_arg('enquiry', 'error', $redirect));
        }
        exit;
    }
    public static function admin_notice()
    {
        if (!current_user_can('manage_options') || empty($_GET['enquiry']))
            return;
        $v = sanitize_key(wp_unslash($_GET['enquiry']));
        $messages = array('success' => 'Enquiry received.', 'saved' => 'Enquiry saved, but email delivery could not be confirmed.', 'invalid' => 'Please complete the required fields correctly.', 'error' => 'The enquiry could not be saved.', 'received' => 'Thank you.', 'success' => 'Thank you — your enquiry has been submitted.');
        if (isset($messages[$v]))
            echo '<div class="notice notice-info"><p>' . esc_html($messages[$v]) . '</p></div>';
    }
}
RenewPlus_Core::init();
register_activation_hook(__FILE__, function () {
    RenewPlus_Core::register_content();
    flush_rewrite_rules();
});
register_deactivation_hook(__FILE__, function () {
    flush_rewrite_rules();
});