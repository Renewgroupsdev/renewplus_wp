<?php
/* Editable content for single clinic pages (single-renewplus_clinic.php).
   Every text field falls back to a default when left empty; {city}, {area}, {place} and {state} are replaced per clinic. */

function renewplus_clinic_page_fields()
{
    return array(
        'Hero' => array(
            'hero_eyebrow' => array('Eyebrow', 'text', 'RENEW+ CLINIC · {STATE}'),
            'hero_title' => array('Title', 'text', 'Renew+ {city}'),
            'hero_text' => array('Subtitle', 'text', 'Expert hair & skin care in {place}.'),
            'hero_image' => array('Background image URL (empty = featured image)', 'url', ''),
        ),
        'Facts strip' => array(),
        'Welcome' => array(
            'intro_eyebrow' => array('Eyebrow', 'text', 'WELCOME TO RENEW+ {CITY}'),
            'intro_heading' => array('Heading', 'text', 'Your nearest Renew+ clinic in {city}'),
            'intro_text' => array('Text (empty = main editor content, then default)', 'textarea', 'Our {city} clinic in {area} brings Renew+ doctor-led hair and skin treatments closer to you, from PRP, GFC and hair transplants to laser and advanced skin care. Walk in for a consultation or book ahead, and our specialists will build a treatment plan around you.'),
            'intro_points' => array('Key points (one per line)', 'textarea', "Doctor-led consultations and personalised plans\nAdvanced, US-FDA approved technology\nHair, scalp and skin treatments under one roof"),
            'intro_image' => array('Photo URL (empty = featured image)', 'url', ''),
            'intro_button' => array('Button text', 'text', 'Book Consultation'),
        ),
        'Visit us' => array(
            'visit_eyebrow' => array('Eyebrow', 'text', 'VISIT US'),
            'visit_heading' => array('Heading', 'text', 'Find us in {city}'),
            'visit_hours' => array('Opening hours line', 'text', 'Open all days, {hours}'),
            'visit_note' => array('Extra note (parking, landmark…)', 'textarea', ''),
        ),
        'Treatments' => array(
            'treat_eyebrow' => array('Eyebrow', 'text', 'TREATMENTS'),
            'treat_heading' => array('Heading', 'text', 'Available at Renew+ {city}'),
        ),
        'Nearby clinics' => array(
            'near_eyebrow' => array('Eyebrow', 'text', 'NEARBY'),
            'near_heading' => array('Heading', 'text', 'Other Renew+ clinics near {city}'),
            'near_count' => array('How many clinics to show', 'number', '3'),
        ),
    );
}

function renewplus_clinic_section_key($section)
{
    return '_rp_clinic_show_' . sanitize_key(str_replace(' ', '_', $section));
}

function renewplus_clinic_section_on($post_id, $section)
{
    return get_post_meta($post_id, renewplus_clinic_section_key($section), true) !== '0';
}

/* Field value with default + per-clinic tokens filled in. $d is RenewPlus_Core::clinic_data(). */
function renewplus_clinic_value($post_id, $key, $d)
{
    $default = '';
    foreach (renewplus_clinic_page_fields() as $fields)
        if (isset($fields[$key]))
            $default = $fields[$key][2];
    $v = (string) get_post_meta($post_id, '_rp_clinic_' . $key, true);
    if ($v === '')
        $v = $default;
    $place = $d['area'] ? $d['area'] . ', ' . $d['city'] : $d['city'];
    $tokens = array('{city}' => $d['city'], '{area}' => $d['area'] ?: $d['city'], '{place}' => $place, '{state}' => $d['state'], '{hours}' => $d['hours'],
        '{CITY}' => strtoupper($d['city']), '{STATE}' => strtoupper($d['state']));
    $v = strtr($v, $tokens);
    return trim(preg_replace('/\s*·\s*$/u', '', $v)); // drop a dangling separator when the state is empty
}

/* Treatments ticked for this clinic, as renewplus_treatment_list() items; empty = none picked. */
function renewplus_clinic_treatments($post_id)
{
    $ids = array_filter(array_map('absint', explode(',', (string) get_post_meta($post_id, '_rp_clinic_treatments', true))));
    if (!$ids || !function_exists('renewplus_treatment_list'))
        return array();
    $slugs = array();
    foreach ($ids as $tid)
        $slugs[] = get_post_field('post_name', $tid);
    $out = array('Hair Care' => array(), 'Skin Care' => array());
    foreach (array('hair' => 'Hair Care', 'skin' => 'Skin Care') as $cat => $label)
        foreach (renewplus_treatment_list($cat) as $item)
            if (in_array($item['slug'], $slugs, true))
                $out[$label][] = $item;
    return $out;
}

add_action('add_meta_boxes_renewplus_clinic', function () {
    add_meta_box('renewplus_clinic_page', 'Clinic Page Content', 'renewplus_render_clinic_page_box', 'renewplus_clinic', 'normal', 'high');
});

function renewplus_render_clinic_page_box($post)
{
    wp_nonce_field('renewplus_save_clinic_page', 'renewplus_clinic_page_nonce');
    echo '<p>Controls what visitors see on <a href="' . esc_url(get_permalink($post)) . '" target="_blank">this clinic&rsquo;s page</a>. Leave a field empty to use the default shown in grey. You can use <code>{city}</code>, <code>{area}</code>, <code>{place}</code>, <code>{state}</code> and <code>{hours}</code>, which are filled in from Renew Plus Details.</p>';
    foreach (renewplus_clinic_page_fields() as $section => $fields) {
        $on = renewplus_clinic_section_on($post->ID, $section);
        $sk = renewplus_clinic_section_key($section);
        echo '<h3 style="margin:22px 0 6px;padding-top:14px;border-top:1px solid #dcdcde">' . esc_html($section) . ' <label style="font-weight:400;font-size:13px;margin-left:10px"><input type="hidden" name="' . esc_attr($sk) . '" value="0"><input type="checkbox" name="' . esc_attr($sk) . '" value="1" ' . checked($on, true, false) . '> Show this section</label></h3>';
        if ($section === 'Facts strip')
            echo '<p class="description">Shows location, opening hours, phone and state from Renew Plus Details.</p>';
        if ($fields) {
            echo '<table class="form-table" role="presentation"><tbody>';
            foreach ($fields as $key => $f) {
                $name = '_rp_clinic_' . $key;
                $val = get_post_meta($post->ID, $name, true);
                echo '<tr><th><label for="' . esc_attr($name) . '">' . esc_html($f[0]) . '</label></th><td>';
                if ($f[1] === 'textarea')
                    echo '<textarea class="large-text" rows="' . ($key === 'intro_text' ? 4 : 3) . '" id="' . esc_attr($name) . '" name="' . esc_attr($name) . '" placeholder="' . esc_attr($f[2]) . '">' . esc_textarea($val) . '</textarea>';
                else
                    echo '<input class="' . ($f[1] === 'number' ? 'small-text' : 'large-text') . '" type="' . esc_attr($f[1]) . '"' . ($f[1] === 'number' ? ' min="1" max="6"' : '') . ' id="' . esc_attr($name) . '" name="' . esc_attr($name) . '" value="' . esc_attr($val) . '" placeholder="' . esc_attr($f[2]) . '">';
                echo '</td></tr>';
            }
            echo '</tbody></table>';
        }
        if ($section === 'Treatments') {
            $picked = array_filter(array_map('absint', explode(',', (string) get_post_meta($post->ID, '_rp_clinic_treatments', true))));
            echo '<p><strong>Treatments offered at this clinic</strong> <span class="description">(none ticked = show 4 hair and 4 skin treatments)</span></p><div style="columns:3 220px;margin-bottom:8px">';
            foreach (get_posts(array('post_type' => 'renewplus_treatment', 'post_status' => 'publish', 'numberposts' => -1, 'orderby' => array('menu_order' => 'ASC', 'title' => 'ASC'))) as $t)
                echo '<label style="display:block;margin:0 0 6px;break-inside:avoid"><input type="checkbox" name="_rp_clinic_treatments[]" value="' . (int) $t->ID . '" ' . checked(in_array($t->ID, $picked, true), true, false) . '> ' . esc_html($t->post_title) . '</label>';
            echo '</div>';
        }
    }
}

add_action('save_post_renewplus_clinic', function ($post_id) {
    if (!isset($_POST['renewplus_clinic_page_nonce']) || !wp_verify_nonce(sanitize_text_field(wp_unslash($_POST['renewplus_clinic_page_nonce'])), 'renewplus_save_clinic_page'))
        return;
    if ((defined('DOING_AUTOSAVE') && DOING_AUTOSAVE) || wp_is_post_revision($post_id) || !current_user_can('edit_post', $post_id))
        return;
    foreach (renewplus_clinic_page_fields() as $section => $fields) {
        $sk = renewplus_clinic_section_key($section);
        update_post_meta($post_id, $sk, (isset($_POST[$sk]) && $_POST[$sk] === '1') ? '1' : '0');
        foreach ($fields as $key => $f) {
            $name = '_rp_clinic_' . $key;
            if (!isset($_POST[$name]))
                continue;
            $raw = wp_unslash($_POST[$name]);
            $value = $f[1] === 'url' ? esc_url_raw($raw) : ($f[1] === 'textarea' ? sanitize_textarea_field($raw) : ($f[1] === 'number' ? ($raw === '' ? '' : (string) max(1, min(6, absint($raw)))) : sanitize_text_field($raw)));
            update_post_meta($post_id, $name, $value);
        }
    }
    $ids = isset($_POST['_rp_clinic_treatments']) ? array_map('absint', (array) wp_unslash($_POST['_rp_clinic_treatments'])) : array();
    update_post_meta($post_id, '_rp_clinic_treatments', implode(',', array_filter($ids)));
});

/* ---------- Our Clinics listing page (page-clinics.php): hero stat toggles ---------- */
add_action('add_meta_boxes_page', function ($post) {
    if (get_page_template_slug($post) !== 'page-clinics.php') return;
    add_meta_box('renewplus_clinics_listing', 'Clinics Page Options', function ($post) {
        wp_nonce_field('renewplus_clinics_listing', 'renewplus_clinics_listing_nonce');
        $hidden = get_post_meta($post->ID, '_renewplus_hide_location_count', true) === '1';
        echo '<p><label><input type="checkbox" name="renewplus_show_location_count" value="1" ' . checked(!$hidden, true, false) . '> Show locations count in the banner stats</label></p>';
    }, 'page', 'side', 'default');
});

add_action('save_post_page', function ($post_id) {
    if (!isset($_POST['renewplus_clinics_listing_nonce']) || !wp_verify_nonce(sanitize_text_field(wp_unslash($_POST['renewplus_clinics_listing_nonce'])), 'renewplus_clinics_listing')) return;
    if ((defined('DOING_AUTOSAVE') && DOING_AUTOSAVE) || wp_is_post_revision($post_id) || !current_user_can('edit_post', $post_id)) return;
    update_post_meta($post_id, '_renewplus_hide_location_count', empty($_POST['renewplus_show_location_count']) ? '1' : '');
});
