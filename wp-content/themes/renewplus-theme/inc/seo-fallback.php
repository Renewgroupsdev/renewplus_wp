<?php

/**
 * Built-in SEO (used only when Yoast SEO is not active): per-page meta title / description / keywords box,
 * "hide from search engines", home page values in the Customizer, and Open Graph / Twitter tags.
 * Loaded by inc/seo.php.
 */
if (!defined('ABSPATH')) {
    exit;
}

function renewplus_seo_post_types()
{
    return array('page', 'post', 'renewplus_clinic', 'renewplus_treatment');
}

function renewplus_seo_is_home()
{
    return is_front_page() || (is_home() && get_option('show_on_front') === 'posts');
}

/* ---------- Admin: SEO box on the edit screen ---------- */
add_action('add_meta_boxes', function () {
    foreach (renewplus_seo_post_types() as $type) {
        add_meta_box('renewplus_seo', 'SEO (search results)', 'renewplus_seo_box', $type, 'normal', 'low');
    }
});

function renewplus_seo_box($post)
{
    wp_nonce_field('renewplus_seo', 'renewplus_seo_nonce');
    $title = get_post_meta($post->ID, '_renewplus_seo_title', true);
    $desc = get_post_meta($post->ID, '_renewplus_seo_desc', true);
    $noindex = get_post_meta($post->ID, '_renewplus_seo_noindex', true); ?>
    <p><label for="rp-seo-title"><strong>Meta title</strong> <span class="rp-seo-count" data-for="rp-seo-title" data-max="60"></span></label>
        <input type="text" id="rp-seo-title" name="renewplus_seo_title" value="<?php echo esc_attr($title); ?>" class="widefat" placeholder="<?php echo esc_attr(get_the_title($post) . ' | ' . get_bloginfo('name')); ?>">
    </p>
    <p><label for="rp-seo-desc"><strong>Meta description</strong> <span class="rp-seo-count" data-for="rp-seo-desc" data-max="160"></span></label>
        <textarea id="rp-seo-desc" name="renewplus_seo_desc" rows="3" class="widefat"><?php echo esc_textarea($desc); ?></textarea>
    </p>
    <p><label for="rp-seo-keywords"><strong>Meta keywords</strong> (comma separated)</label>
        <input type="text" id="rp-seo-keywords" name="renewplus_seo_keywords" value="<?php echo esc_attr(get_post_meta($post->ID, '_renewplus_seo_keywords', true)); ?>" class="widefat">
    </p>
    <p><label><input type="checkbox" name="renewplus_seo_noindex" value="1" <?php checked($noindex, '1'); ?>> Hide this page from search engines (noindex)</label></p>
    <p class="description">Leave empty to use the page title and an automatic summary. Aim for up to 60 characters for the title and 120–160 for the description.</p>
    <script>
        document.querySelectorAll('.rp-seo-count').forEach(function(c) {
            var f = document.getElementById(c.dataset.for),
                max = +c.dataset.max;

            function u() {
                var n = f.value.length;
                c.textContent = '(' + n + ' / ' + max + ')';
                c.style.color = n > max ? '#b32d2e' : '#787c82';
            }
            f.addEventListener('input', u);
            u();
        });
    </script>
<?php }

add_action('save_post', function ($post_id) {
    if (!isset($_POST['renewplus_seo_nonce']) || !wp_verify_nonce(sanitize_text_field(wp_unslash($_POST['renewplus_seo_nonce'])), 'renewplus_seo')) return;
    if ((defined('DOING_AUTOSAVE') && DOING_AUTOSAVE) || wp_is_post_revision($post_id)) return;
    if (!current_user_can('edit_post', $post_id)) return;
    update_post_meta($post_id, '_renewplus_seo_title', sanitize_text_field(wp_unslash($_POST['renewplus_seo_title'] ?? '')));
    update_post_meta($post_id, '_renewplus_seo_desc', sanitize_textarea_field(wp_unslash($_POST['renewplus_seo_desc'] ?? '')));
    update_post_meta($post_id, '_renewplus_seo_keywords', sanitize_text_field(wp_unslash($_POST['renewplus_seo_keywords'] ?? '')));
    update_post_meta($post_id, '_renewplus_seo_noindex', empty($_POST['renewplus_seo_noindex']) ? '' : '1');
});

/* ---------- Admin: home page values (Appearance > Customize > SEO – Home page) ---------- */
add_action('customize_register', function ($wp_customize) {
    $wp_customize->add_section('renewplus_seo', array('title' => 'SEO – Home page', 'priority' => 160));
    $wp_customize->add_setting('rp_seo_home_title', array('default' => '', 'sanitize_callback' => 'sanitize_text_field'));
    $wp_customize->add_control('rp_seo_home_title', array('section' => 'renewplus_seo', 'label' => 'Meta title (up to 60 characters)', 'type' => 'text'));
    $wp_customize->add_setting('rp_seo_home_desc', array('default' => '', 'sanitize_callback' => 'sanitize_textarea_field'));
    $wp_customize->add_control('rp_seo_home_desc', array('section' => 'renewplus_seo', 'label' => 'Meta description (120–160 characters)', 'type' => 'textarea'));
});

/* ---------- Front end ---------- */
function renewplus_seo_title()
{
    if ($m = renewplus_seo_clinic_meta()) return $m['title'];
    if (renewplus_seo_is_home()) return (string) get_theme_mod('rp_seo_home_title', '');
    if (is_singular(renewplus_seo_post_types())) return (string) get_post_meta(get_queried_object_id(), '_renewplus_seo_title', true);
    return '';
}

function renewplus_seo_description()
{
    if ($m = renewplus_seo_clinic_meta()) return renewplus_seo_trim($m['desc']);
    if (renewplus_seo_is_home()) {
        $d = get_theme_mod('rp_seo_home_desc', '');
        return renewplus_seo_trim($d !== '' ? $d : get_bloginfo('description'));
    }
    if (is_singular()) {
        $id = get_queried_object_id();
        $d = (string) get_post_meta($id, '_renewplus_seo_desc', true);
        if ($d !== '') return renewplus_seo_trim($d);
        if (get_post_type($id) === 'renewplus_clinic') {
            $city = get_the_title($id);
            return renewplus_seo_trim('Visit Renew Plus Hair & Skin Care in ' . $city . ' for hair transplant, PRP, GFC and advanced skin treatments by expert doctors. Book a consultation.');
        }
        foreach (array('_renewplus_service_hero_description', '_renewplus_listing_description') as $key) {
            $d = (string) get_post_meta($id, $key, true);
            if ($d !== '') return renewplus_seo_trim($d);
        }
        $post = get_post($id);
        $d = $post->post_excerpt !== '' ? $post->post_excerpt : $post->post_content;
        if (trim(wp_strip_all_tags($d)) !== '') return renewplus_seo_trim($d);
    }
    if (is_category() || is_tag() || is_tax()) {
        $d = term_description();
        if ($d) return renewplus_seo_trim($d);
    }
    return renewplus_seo_trim(get_bloginfo('description'));
}

add_filter('pre_get_document_title', function ($title) {
    $custom = renewplus_seo_title();
    return $custom !== '' ? $custom : $title;
}, 20);

// "Hide from search engines" goes into WordPress's own robots tag
add_filter('wp_robots', function ($robots) {
    if (is_singular() && get_post_meta(get_queried_object_id(), '_renewplus_seo_noindex', true) === '1') {
        $robots['noindex'] = true;
        $robots['follow'] = true;
    }
    return $robots;
});

add_action('wp_head', function () {
    $desc = renewplus_seo_description();
    $title = wp_get_document_title();
    $url = renewplus_seo_is_home() ? home_url('/') : (is_singular() ? (renewplus_treatment_canonical() ?: get_permalink()) : '');
    $image = '';
    if (is_singular() && has_post_thumbnail()) $image = get_the_post_thumbnail_url(null, 'full');
    if (!$image && function_exists('renewplus_asset_url')) $image = renewplus_asset_url('brand/logo-renew.png');

    if ($desc !== '') echo '<meta name="description" content="' . esc_attr($desc) . '">' . "\n";
    $m = renewplus_seo_clinic_meta();
    echo '<meta property="og:site_name" content="' . esc_attr(get_bloginfo('name')) . '">' . "\n";
    echo '<meta property="og:type" content="' . (is_singular('post') ? 'article' : 'website') . '">' . "\n";
    echo '<meta property="og:title" content="' . esc_attr($title) . '">' . "\n";
    if ($desc !== '') echo '<meta property="og:description" content="' . esc_attr($desc) . '">' . "\n";
    if ($url) echo '<meta property="og:url" content="' . esc_url($url) . '">' . "\n";
    if ($image) echo '<meta property="og:image" content="' . esc_url($image) . '">' . "\n";
    echo '<meta name="twitter:card" content="summary_large_image">' . "\n";
}, 1);
