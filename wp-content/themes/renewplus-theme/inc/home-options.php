<?php

/**
 * Homepage options: one schema drives the defaults, the Customizer controls and the template helpers.
 * Field = array( label, type, default ). Types: text, textarea, url, image, checkbox, icon.
 * Image defaults are theme-relative paths (or '' to keep the CSS background image).
 * URL defaults starting with "/" are resolved against home_url().
 */
if (!defined('ABSPATH')) {
    exit;
}

function renewplus_icon_choices()
{
    return array(
        'award' => 'Award',
        'users' => 'Heart',
        'tech' => 'Flask / Technology',
        'person' => 'Person',
        'hair' => 'Hair',
        'drop' => 'Drop',
        'sparkle' => 'Sparkle',
        'cell' => 'Cells',
        'scalp' => 'Scalp',
        'face' => 'Face',
        'spot' => 'Skin spots',
        'laser' => 'Laser',
        'aging' => 'Anti-aging',
        'pin' => 'Location pin',
        'chat' => 'Chat',
        'plan' => 'Plan / document',
        'support' => 'Support',
        'building' => 'Clinic building',
    );
}

function renewplus_smiley_choices()
{
    return array(
        'concerned' => 'Concerned',
        'sad' => 'Sad',
        'worried' => 'Worried',
        'neutral' => 'Neutral',
        'okay' => 'Okay',
        'calm' => 'Calm',
        'content' => 'Content',
        'gentle' => 'Gentle smile',
        'happy' => 'Happy',
        'joyful' => 'Joyful',
        'grin' => 'Big grin',
        'laugh' => 'Laughing',
        'wink' => 'Wink',
        'amazed' => 'Amazed',
        'starstruck' => 'Star-struck',
        'cool' => 'Cool',
        'love' => 'In love (hearts)',
    );
}

function renewplus_slide_key($n, $f)
{
    static $legacy = array('eyebrow' => 'renewplus_eyebrow', 'h1' => 'renewplus_heading_1', 'h2' => 'renewplus_heading_2', 'copy' => 'renewplus_hero_description', 'b1t' => 'renewplus_primary_button_text', 'b1u' => 'renewplus_primary_button_url');
    return ($n === 1 && isset($legacy[$f])) ? $legacy[$f] : 'rp_s' . $n . '_' . $f;
}

function renewplus_home_schema()
{
    static $s = null;
    if ($s !== null) return $s;
    $s = array();
    $T = 'text';
    $A = 'textarea';
    $U = 'url';
    $I = 'image';
    $C = 'checkbox';
    $N = 'icon';

    $s['header'] = array('title' => 'Header', 'fields' => array(
        'rp_logo' => array('Logo (header and footer)', $I, 'assets/brand/logo-renew.png'),
        'renewplus_header_phone' => array('Phone number (leave empty to hide)', $T, '+91 90800 86365'),
        'rp_header_cta_text' => array('Button text', $T, 'Contact'),
        'rp_header_cta_url' => array('Button URL (#contact opens the booking form)', $U, '#contact'),
    ));

    $slides = array(
        1 => array('NATURAL CARE. ADVANCED SCIENCE.', 'Healthy Hair.', 'Radiant Skin.', 'Personalized treatments for stronger hair, clearer skin and greater confidence.', 'Watch Our Story', '/blogs/'),
        2 => array('ADVANCED HAIR RESTORATION', 'Stronger Hair.', 'Natural Results.', 'From PRP and GFC therapy to hair transplant, every plan is built around your scalp and your goals.', 'Explore Treatments', '#treatments'),
        3 => array('CLINICAL SKIN CARE', 'Clearer Skin.', 'Renewed Glow.', 'Skin rejuvenation, laser and acne-scar care delivered by experienced specialists.', 'View Results', '#results'),
    );
    $collage = array(
        2 => array(array('assets/treatments/hair-transplant.jpg', 'Hair Transplant'), array('assets/treatments/prp.jpg', 'PRP Therapy'), array('assets/treatments/scalp.jpg', 'Scalp Care')),
        3 => array(array('assets/treatments/skin-rejuvenation.jpg', 'Skin Rejuvenation'), array('assets/banners/cta.jpg', ''), array('assets/treatments/laser.jpg', 'Laser Care')),
    );
    foreach ($slides as $n => $d) {
        $f = array(
            renewplus_slide_key($n, 'eyebrow') => array('Small heading', $T, $d[0]),
            renewplus_slide_key($n, 'h1') => array('Heading line 1', $T, $d[1]),
            renewplus_slide_key($n, 'h2') => array('Heading line 2 (highlighted)', $T, $d[2]),
            renewplus_slide_key($n, 'copy') => array('Description', $A, $d[3]),
            renewplus_slide_key($n, 'b1t') => array('Primary button text', $T, 'Book Consultation'),
            renewplus_slide_key($n, 'b1u') => array('Primary button URL (#contact opens the booking form)', $U, '#contact'),
            renewplus_slide_key($n, 'b2t') => array('Second button text (empty hides it)', $T, $d[4]),
            renewplus_slide_key($n, 'b2u') => array('Second button URL', $U, $d[5]),
        );
        if ($n === 1) {
            $f['rp_s1_photo'] = array('Banner photo', $I, '');
            $f['rp_s1_chip_a'] = array('Floating label 1', $T, 'Hair Restoration');
            $f['rp_s1_chip_b'] = array('Floating label 2', $T, 'Skin Rejuvenation');
        } else {
            foreach ($collage[$n] as $i => $c) {
                $f['rp_s' . $n . '_img' . ($i + 1)] = array('Photo ' . ($i + 1), $I, $c[0]);
                $f['rp_s' . $n . '_cap' . ($i + 1)] = array('Photo ' . ($i + 1) . ' caption', $T, $c[1]);
            }
        }
        $s['hero' . $n] = array('title' => 'Hero Slide ' . $n . ($n === 1 ? ' (main banner)' : ''), 'fields' => $f);
    }

    $s['trust'] = array('title' => 'Trust Statistics', 'fields' => array('renewplus_trust_enabled' => array('Show this strip', $C, true)));
    $trust = array(array('award', '10+', 'Years in Hair Transplants'), array('users', '25K+', 'Satisfied Customers'), array('tech', 'Advanced', 'Technology'), array('building', '13', 'Clinic Locations'));
    foreach ($trust as $i => $t) {
        $n = $i + 1;
        $s['trust']['fields']['rp_tu' . $n . '_icon'] = array('Item ' . $n . ' icon', $N, $t[0]);
        $s['trust']['fields']['rp_tu' . $n . '_value'] = array('Item ' . $n . ' value (numbers count up, e.g. 25K+)', $T, $t[1]);
        $s['trust']['fields']['rp_tu' . $n . '_label'] = array('Item ' . $n . ' label', $T, $t[2]);
    }

    $s['treatments'] = array('title' => 'Treatments', 'fields' => array(
        'rp_show_treatments' => array('Show this section', $C, true),
        'rp_tr_eyebrow' => array('Small heading', $T, 'COMPLETE CARE FOR HAIR & SKIN'),
        'renewplus_treatments_heading' => array('Section heading', $T, 'Our Treatments'),
        'rp_tr_lead' => array('Sub-heading', $A, 'Advanced hair and skin care solutions tailored to your unique needs.'),
        'rp_tr_hair_title' => array('Hair group title', $T, 'Hair Treatments'),
        'rp_tr_hair_link_text' => array('Hair group link text', $T, 'All Hair Treatments'),
        'rp_tr_hair_link_url' => array('Hair group link URL', $U, '/hair-care/'),
        'rp_tr_skin_title' => array('Skin group title', $T, 'Skin Treatments'),
        'rp_tr_skin_link_text' => array('Skin group link text', $T, 'All Skin Treatments'),
        'rp_tr_skin_link_url' => array('Skin group link URL', $U, '/skin-care/'),
    ));
    $s['journey'] = array('title' => 'Patient Journey', 'fields' => array(
        'rp_show_journey' => array('Show this section', $C, true),
        'renewplus_journey_heading' => array('Section heading', $T, 'The Renew Patient Journey'),
        'rp_jr_lead' => array('Sub-heading', $T, 'A simple, personalised process designed around your goals and comfort.'),
    ));
    $steps = array(array('Consultation', 'Discuss your concerns with our specialists'), array('Assessment', 'Detailed evaluation of your hair or skin'), array('Personalized Plan', 'Treatment plan tailored to your needs'), array('Treatment & Care', 'Expert care with ongoing support'));
    foreach ($steps as $i => $st) {
        $n = $i + 1;
        $s['journey']['fields']['rp_jn' . $n . '_title'] = array('Step ' . $n . ' title', $T, $st[0]);
        $s['journey']['fields']['rp_jn' . $n . '_desc'] = array('Step ' . $n . ' description', $T, $st[1]);
    }

    $s['journey']['fields'] += array(
        'rp_jf_0' => array('Smiley before step 1 (walker at the start)', 'smiley', 'sad'),
        'rp_jf_1' => array('Smiley at step 1', 'smiley', 'concerned'),
        'rp_jf_2' => array('Smiley at step 2', 'smiley', 'neutral'),
        'rp_jf_3' => array('Smiley at step 3', 'smiley', 'gentle'),
        'rp_jf_4' => array('Final smiley (step 4)', 'smiley', 'love'),
        'rp_j_size' => array('Moving smiley size (%, 50-250)', 'number', 100),
        'rp_j_final_size' => array('Final smiley size (%, 50-250)', 'number', 100),
        'rp_j_ring' => array('Smiley ring and progress line colour', 'color', '#2fae6b'),
        'rp_j_heart' => array('Heart colour', 'color', '#ff3d6e'),
        'rp_j_hearts_on' => array('Show floating hearts', $C, true),
        'rp_j_animate' => array('Animate the smiley along the journey', $C, true),
    );
    $s['results'] = array('title' => 'Real Transformations', 'fields' => array(
        'rp_show_results' => array('Show this section', $C, true),
        'renewplus_results_heading' => array('Section heading', $T, 'Real Transformations'),
        'rp_rs_lead' => array('Sub-heading', $T, 'Visible results. Renewed confidence.'),
        'rp_rs_tab_hair' => array('Hair tab label', $T, 'Hair Results'),
        'rp_rs_tab_skin' => array('Skin tab label', $T, 'Skin Results'),
        'rp_rs_more_text' => array('More Results link text', $T, 'More Results'),
        'rp_rs_more_url' => array('More Results link URL', $U, '/gallery/'),
        'rp_rs_more_sub' => array('"More transformations" card subtitle', $T, 'Browse the full before & after gallery'),
    ));
    $res = array(array('Hair Transplant Results', 'Natural hairline. Natural look.'), array('PRP Therapy Results', 'Thicker, healthier hair.'), array('Acne Scar Treatment', 'Clearer, smoother skin.'), array('Skin Rejuvenation', 'Brighter, youthful complexion.'));
    foreach ($res as $i => $r) {
        $n = $i + 1;
        $s['results']['fields']['rp_rc' . $n . '_title'] = array('Card ' . $n . ' (' . ($n <= 2 ? 'hair' : 'skin') . ') title', $T, $r[0]);
        $s['results']['fields']['rp_rc' . $n . '_desc'] = array('Card ' . $n . ' description', $T, $r[1]);
        $s['results']['fields']['rp_rc' . $n . '_img'] = array('Card ' . $n . ' before/after photo', $I, '');
    }

    $s['testimonials'] = array('title' => 'Testimonials', 'fields' => array(
        'rp_show_testimonials' => array('Show this section', $C, true),
        'renewplus_testimonials_heading' => array('Section heading', $T, 'What Our Patients Say'),
        'rp_ts_lead' => array('Sub-heading', $T, 'Real experiences. Real confidence.'),
        'rp_ts_link_text' => array('Reviews link text', $T, 'Read Reviews'),
        'rp_ts_link_url' => array('Reviews link URL', $U, 'https://www.google.com/maps/search/?api=1&query=Renew+Hair+and+Skin+Care+reviews'),
    ));
    $tm = array(
        array('The treatment and care I received at Renew Plus was outstanding. I can see real results and my confidence has completely improved.', 'Karthik R.', 'Coimbatore'),
        array('Very professional team and personalised approach. My skin looks much healthier and clear now. Highly recommend Renew Plus.', 'Priya S.', 'Chennai'),
        array('Friendly staff, excellent care and great results. The entire process was smooth and comfortable.', 'Arun M.', 'Madurai'),
        array('The team explained every step of my treatment plan clearly. I felt comfortable throughout and I am happy with how my skin has improved.', 'Meena K.', 'Bengaluru'),
        array('Regular follow-ups and honest advice made all the difference. I would recommend Renew Plus to anyone worried about hair thinning.', 'Ramesh T.', 'Chennai'),
        array('Clean clinic, caring staff and a treatment plan that was tailored to me. The whole experience was reassuring from the first consultation.', 'Divya L.', 'Coimbatore'),
    );
    foreach ($tm as $i => $t) {
        $n = $i + 1;
        $s['testimonials']['fields']['rp_tm' . $n . '_quote'] = array('Review ' . $n . ' text', $A, $t[0]);
        $s['testimonials']['fields']['rp_tm' . $n . '_name'] = array('Review ' . $n . ' name', $T, $t[1]);
        $s['testimonials']['fields']['rp_tm' . $n . '_city'] = array('Review ' . $n . ' city', $T, $t[2]);
        $s['testimonials']['fields']['rp_tm' . $n . '_img'] = array('Review ' . $n . ' photo (empty keeps the default)', $I, '');
    }

    $s['clinics'] = array('title' => 'Clinics', 'fields' => array(
        'rp_show_clinics' => array('Show this section', $C, true),
        'renewplus_clinics_heading' => array('Section heading', $T, 'Our Centres'),
        'rp_cl_lead' => array('Sub-heading', $T, '11 clinics across Tamil Nadu, Puducherry and Bengaluru.'),
        'rp_cl_btn_text' => array('Button text', $T, 'Find a Clinic'),
        'rp_cl_btn_url' => array('Button URL', $U, '/clinics/'),
    ));
    $cl = array(array('Chennai', 'Tamil Nadu', '/clinics.html/#ch'), array('Madurai', 'Tamil Nadu', '/clinics.html/#ma'), array('Coimbatore', 'Tamil Nadu', '/clinics.html/#coimb'), array('Bengaluru', 'Karnataka', '/clinics.html/#beng'));
    foreach ($cl as $i => $c) {
        $n = $i + 1;
        $s['clinics']['fields']['rp_cc' . $n . '_city'] = array('Clinic ' . $n . ' city', $T, $c[0]);
        $s['clinics']['fields']['rp_cc' . $n . '_state'] = array('Clinic ' . $n . ' state / region', $T, $c[1]);
        $s['clinics']['fields']['rp_cc' . $n . '_url'] = array('Clinic ' . $n . ' link URL', $U, $c[2]);
        $s['clinics']['fields']['rp_cc' . $n . '_img'] = array('Clinic ' . $n . ' photo (empty keeps the default)', $I, '');
    }

    $s['cta'] = array('title' => 'Consultation CTA', 'fields' => array(
        'rp_show_cta' => array('Show this section', $C, true),
        'renewplus_cta_heading' => array('Heading', $T, 'Ready to Take the Next Step?'),
        'rp_cta_text' => array('Text', $A, 'Take the first step towards healthier hair and radiant skin with our expert specialists.'),
        'rp_cta_btn_text' => array('Button text', $T, 'Book Consultation'),
        'rp_cta_btn_url' => array('Button URL (#contact opens the booking form)', $U, '#contact'),
        'rp_cta_photo' => array('Photo (empty keeps the default)', $I, ''),
    ));
    $cb = array(array('chat', 'Expert|Consultation'), array('plan', 'Personalised|Treatment Plan'), array('tech', 'Advanced|Technology'), array('support', 'Long-term|Support'));
    foreach ($cb as $i => $b) {
        $n = $i + 1;
        $s['cta']['fields']['rp_cb' . $n . '_icon'] = array('Benefit ' . $n . ' icon', $N, $b[0]);
        $s['cta']['fields']['rp_cb' . $n . '_text'] = array('Benefit ' . $n . ' text (use | for a line break)', $T, $b[1]);
    }
    $cp = array(array('hair', 'Hair Restoration'), array('face', 'Skin Rejuvenation'), array('laser', 'Advanced Laser Care'), array('sparkle', 'Personalised Treatment'));
    foreach ($cp as $i => $p) {
        $n = $i + 1;
        $s['cta']['fields']['rp_cp' . $n . '_icon'] = array('Care pill ' . $n . ' icon', $N, $p[0]);
        $s['cta']['fields']['rp_cp' . $n . '_text'] = array('Care pill ' . $n . ' text', $T, $p[1]);
    }

    $s['booking'] = array('title' => 'Booking Form (popup)', 'fields' => array(
        'rp_bk_side_title' => array('Side panel heading', $T, 'Your first step to healthier hair and skin'),
        'rp_bk_side_list' => array('Side panel points (one per line)', $A, "Expert consultation\nPersonalised treatment plan\nAdvanced technology\nLong-term support"),
        'rp_bk_eyebrow' => array('Small heading', $T, 'BOOK A CONSULTATION'),
        'rp_bk_title' => array('Heading', $T, 'Tell us how we can help'),
        'rp_bk_sub' => array('Intro text', $T, 'Share a few details and our team will get in touch to confirm your visit.'),
        'rp_bk_clinics' => array('Clinic choices (one per line, or use the shortcode [renewplus_clinic_list] to load the clinics from Renew Plus Core)', $A, '[renewplus_clinic_list]'),
        'rp_bk_hair_treatments' => array('Hair treatment choices (one per line, or use [renewplus_treatment_list category="hair"] to load from Renew Plus Core)', $A, '[renewplus_treatment_list category="hair"]'),
        'rp_bk_skin_treatments' => array('Skin treatment choices (one per line, or use [renewplus_treatment_list category="skin"] to load from Renew Plus Core)', $A, '[renewplus_treatment_list category="skin"]'),
        'rp_bk_submit' => array('Submit button text', $T, 'Request Consultation'),
        'rp_bk_success' => array('Thank-you message', $T, 'We have received your request. Our team will contact you shortly to confirm your consultation.'),
    ));

    $s['footer'] = array('title' => 'Footer', 'fields' => array(
        'rp_ft_email' => array('Email (empty hides it)', $T, 'support@renewhairandskincare.com'),
        'rp_ft_phone' => array('Phone (empty hides it)', $T, '+91 90800 86365'),
        'rp_ft_facebook' => array('Facebook URL (empty hides it)', $U, 'https://www.facebook.com/profile.php?id=100071560623843'),
        'rp_ft_instagram' => array('Instagram URL (empty hides it)', $U, 'https://www.instagram.com/renewplushairandskincare/'),
        'rp_ft_whatsapp' => array('WhatsApp URL (empty hides it)', $U, 'https://wa.me/919080086365'),
        'rp_ft_h1' => array('Column 1 heading (links: Appearance > Menus > Footer Hair Treatments)', $T, 'Hair Treatments'),
        'rp_ft_h2' => array('Column 2 heading (links: Menus > Footer Skin Treatments)', $T, 'Skin Treatments'),
        'rp_ft_h3' => array('Column 3 heading (links: Menus > Footer Quick Links)', $T, 'Quick Links'),
        'renewplus_copyright_text' => array('Copyright text (the year is added automatically)', $T, 'Renew Plus Hair & Skin Care. All rights reserved.'),
        'rp_ft_tagline' => array('Tagline', $T, 'Renew your hair. Renew your skin.'),
        'rp_ft_credit' => array('Credit line (empty hides it)', $T, 'Developed and Managed by Zelora Infotech'),
        'rp_ft_credit_url' => array('Credit line link URL (opens in a new tab, empty = no link)', $U, ''),
    ));
    return $s;
}

function renewplus_home_defaults()
{
    static $d = null;
    if ($d !== null) return $d;
    $d = array();
    foreach (renewplus_home_schema() as $sec) foreach ($sec['fields'] as $k => $f) $d[$k] = $f[2];
    return $d;
}

function renewplus_field_sanitizer($type)
{
    switch ($type) {
        case 'textarea':
            return 'sanitize_textarea_field';
        case 'url':
        case 'image':
            return 'esc_url_raw';
        case 'checkbox':
            return 'rest_sanitize_boolean';
        case 'smiley':
            return function ($v) {
                return isset(renewplus_smiley_choices()[$v]) ? $v : 'neutral';
            };
        case 'color':
            return 'sanitize_hex_color';
        case 'number':
            return function ($v) {
                return max(50, min(250, absint($v)));
            };
        case 'icon':
            return function ($v) {
                return isset(renewplus_icon_choices()[$v]) ? $v : 'sparkle';
            };
        default:
            return 'sanitize_text_field';
    }
}

function renewplus_register_home_controls($wc)
{
    $priority = 30;
    foreach (renewplus_home_schema() as $id => $sec) {
        $wc->add_section('renewplus_' . $id, array('title' => $sec['title'], 'panel' => 'renewplus_homepage', 'priority' => $priority++));
        foreach ($sec['fields'] as $key => $f) {
            list($label, $type, $default) = $f;
            $wc->add_setting($key, array('default' => $type === 'image' ? '' : $default, 'sanitize_callback' => renewplus_field_sanitizer($type), 'transport' => 'refresh'));
            $args = array('label' => $label, 'section' => 'renewplus_' . $id);
            if ($type === 'image') $wc->add_control(new WP_Customize_Image_Control($wc, $key, $args));
            elseif ($type === 'icon') $wc->add_control($key, $args + array('type' => 'select', 'choices' => renewplus_icon_choices()));
            elseif ($type === 'smiley') $wc->add_control($key, $args + array('type' => 'select', 'choices' => renewplus_smiley_choices()));
            elseif ($type === 'color') $wc->add_control(new WP_Customize_Color_Control($wc, $key, $args));
            elseif ($type === 'number') $wc->add_control($key, $args + array('type' => 'number', 'input_attrs' => array('min' => 50, 'max' => 250, 'step' => 5)));
            else $wc->add_control($key, $args + array('type' => $type));
        }
    }
}

/* ---------- template helpers ---------- */
function rp_val($k)
{
    return get_theme_mod($k, renewplus_get_default($k));
}
function rp_h($k)
{
    return renewplus_rich(rp_val($k));
}
function rp_on($k)
{
    return (bool) rp_val($k);
}
function rp_br($k)
{
    return preg_replace('/\s*\|\s*/', '<br>', renewplus_rich(rp_val($k)));
}
function rp_url($k)
{
    $v = trim((string) rp_val($k));
    if ($v !== '' && $v[0] === '/') $v = home_url($v);
    return esc_url($v);
}
function rp_img($k)
{
    $v = get_theme_mod($k, '');
    if ($v) return esc_url($v);
    $d = renewplus_get_default($k);
    return $d ? esc_url(renewplus_asset_url($d)) : '';
}
function rp_bg($k)
{
    $v = get_theme_mod($k, '');
    return $v ? ' style="background-image:url(\'' . esc_url($v) . '\')"' : '';
}
function rp_book($k)
{
    return strpos((string) rp_val($k), '#contact') === 0 ? ' data-book' : '';
}
function rp_tel($k)
{
    return 'tel:' . preg_replace('/[^\d+]/', '', (string) rp_val($k));
}
function rp_lines($k)
{
    $v = (string) rp_val($k);
    if (strpos($v, '[') !== false) $v = do_shortcode($v);
    return array_values(array_filter(array_map('trim', preg_split('/\r\n|\r|\n/', $v)), 'strlen'));
}
function rp_smiley_url($k)
{
    $v = rp_val($k);
    $v = isset(renewplus_smiley_choices()[$v]) ? $v : 'neutral';
    $url = renewplus_asset_url('brand/smileys/' . $v . '.svg');
    $file = get_template_directory() . '/assets/brand/smileys/' . $v . '.svg';
    return esc_url(add_query_arg('v', file_exists($file) ? filemtime($file) : 1, $url));
}
function rp_icon($k)
{
    $v = rp_val($k);
    return isset(renewplus_icon_choices()[$v]) ? $v : 'sparkle';
}

/* ---------- menu rendering (used when a menu is assigned to the location) ---------- */
// function renewplus_menu_items($location)
// {
//     $locs = get_nav_menu_locations();
//     if (empty($locs[$location])) return array();
//     $items = wp_get_nav_menu_items($locs[$location]);
//     return $items ? $items : array();
// }

/**
 * Get WordPress menu items and dynamically add published clinics
 * under the Locations menu item.
 */
function renewplus_menu_items($location)
{
    $locs = get_nav_menu_locations();

    if (empty($locs[$location])) {
        return array();
    }

    $items = wp_get_nav_menu_items($locs[$location]);

    if (!$items) {
        return array();
    }

    // Only add clinics to the primary header navigation.
    if ($location !== 'primary') {
        return $items;
    }

    // Find Locations parent menu item.
    $parent_id = 0;

    foreach ($items as $item) {
        if (
            strtolower(trim(wp_strip_all_tags($item->title))) === 'locations'
            && (int) $item->menu_item_parent === 0
        ) {
            $parent_id = (int) $item->ID;
            break;
        }
    }

    if (!$parent_id) {
        return $items;
    }

    // Fetch all published clinics.
    $clinics = get_posts(array(
        'post_type'      => 'renewplus_clinic',
        'post_status'    => 'publish',
        'posts_per_page' => -1,
        'orderby'        => array(
            'menu_order' => 'ASC',
            'title'      => 'ASC',
        ),
    ));

    foreach ($clinics as $clinic) {

        // Exclude Coming Soon clinics.
        $coming_soon = get_post_meta(
            $clinic->ID,
            '_renewplus_coming_soon_yes_or_empty',
            true
        );

        if ($coming_soon !== '') {
            continue;
        }

        // Create a dynamic submenu item.
        $menu_item = new stdClass();

        $menu_item->ID = -1 * absint($clinic->ID);
        $menu_item->db_id = 0;
        
        $menu_item->menu_item_parent = $parent_id;
        $menu_item->object_id = $clinic->ID;
        $menu_item->post_parent = (int) $clinic->post_parent;
        $menu_item->object = 'renewplus_clinic';
        $menu_item->type = 'post_type';
        $menu_item->type_label = 'Clinic';

        $menu_item->title = get_the_title($clinic->ID);
        $menu_item->url = get_permalink($clinic->ID);

        $menu_item->target = '';
        $menu_item->attr_title = '';
        $menu_item->description = '';
        $menu_item->classes = array(
            'menu-item',
            'menu-item-type-post_type',
            'menu-item-object-renewplus_clinic',
            'dynamic-clinic-menu-item',
        );

        $menu_item->xfn = '';
        $menu_item->current = false;
        $menu_item->current_item_ancestor = false;
        $menu_item->current_item_parent = false;
        $menu_item->_invalid = false;

        $items[] = $menu_item;
    }

    return $items;
}

function renewplus_render_main_nav()
{
    $items = renewplus_menu_items('primary');
    /* WordPress only adds current-menu-item / current-menu-ancestor when asked to, so the current page can be highlighted */
    if ($items && function_exists('_wp_menu_item_classes_by_context')) _wp_menu_item_classes_by_context($items);
    $is_active = function ($it) {
        $c = (array) $it->classes;
        return (bool) array_intersect(array('current-menu-item', 'current-menu-ancestor', 'current-menu-parent'), $c);
    };
    $attrs = function ($it) {
        $a = ($it->target ? ' target="' . esc_attr($it->target) . '"' : '') . ($it->target === '_blank' ? ' rel="noopener noreferrer"' : '');
        return $a . ($it->attr_title ? ' title="' . esc_attr($it->attr_title) . '"' : '');
    };
    $kids = array();
    foreach ($items as $it) $kids[(int) $it->menu_item_parent][] = $it;
    foreach (isset($kids[0]) ? $kids[0] : array() as $it) {
        $href = esc_url($it->url);
        $title = esc_html($it->title);
        $active = $is_active($it) ? ' class="active"' : '';
        if (!empty($kids[$it->ID])) {
            echo '<div class="nav-item has-sub"><a href="' . $href . '"' . $active . $attrs($it) . ' aria-haspopup="true">' . $title . ' <small>&#9662;</small></a><div class="sub">';
            foreach ($kids[$it->ID] as $c) echo '<a href="' . esc_url($c->url) . '"' . ($is_active($c) ? ' class="active"' : '') . $attrs($c) . '>' . esc_html($c->title) . '</a>';
            echo '</div></div>';
        } else {
            echo '<a href="' . $href . '"' . $active . $attrs($it) . '>' . $title . '</a>';
        }
    }
}
function renewplus_render_footer_links($location)
{
    foreach (renewplus_menu_items($location) as $it) {
        if ((int) $it->menu_item_parent === 0) echo '<a href="' . esc_url($it->url) . '">' . esc_html($it->title) . '</a>';
    }
}
