<?php

/**
 * Front-end assets: CSS/JS enqueue, cache-busting version helper, Leaflet map assets.
 */
if (!defined('ABSPATH')) {
    exit;
}

/* Version string for a theme file: its modified time (cache-busting), or false when the file is missing. */
function renewplus_file_ver($rel)
{
    $path = get_template_directory() . '/' . ltrim($rel, '/');
    return file_exists($path) ? filemtime($path) : false;
}

/* Map assets (Leaflet + locations.css), shared by the clinics list and a single clinic page. */
function renewplus_enqueue_leaflet()
{
    $uri = get_template_directory_uri();
    wp_enqueue_style('renewplus-leaflet', $uri . '/css/leaflet.css', array(), renewplus_file_ver('css/leaflet.css'));
    wp_enqueue_style('renewplus-locations', renewplus_css_url('locations.css'), array('renewplus-leaflet'), null);
    wp_enqueue_script('renewplus-leaflet', $uri . '/js/vendor/leaflet.js', array(), renewplus_file_ver('js/vendor/leaflet.js'), true);
}

/*
 * Which CSS bundle (css/bundle-<type>.css) the current page uses, or '' for the five full stylesheets.
 * A bundle is skipped when it is missing or older than its source stylesheets (run tools/build-css.php to rebuild).
 */
function renewplus_css_bundle()
{
    if (isset($_GET['rp_css']) && $_GET['rp_css'] === 'full') return '';
    $type = '';
    if (is_front_page()) $type = 'home';
    elseif (is_singular('renewplus_clinic')) $type = 'clinic';
    elseif (is_singular('post')) $type = 'post';
    elseif (is_page_template('page-about.php')) $type = 'about';
    elseif (is_page_template('page-awards.php')) $type = 'awards';
    elseif (is_page_template('page-blogs.php')) $type = 'blogs';
    elseif (is_page_template('page-clinics.php')) $type = 'clinics';
    elseif (is_page_template('page-gallery.php')) $type = 'gallery';
    elseif (is_page_template('page-login.php')) $type = 'login';
    elseif (is_page_template(array('page-treatment-details.php', 'page-treatment-list.php', 'page-core-list.php'))) $type = 'treatment';
    elseif (is_home() || is_archive() || is_search()) $type = 'archive';
    if ($type === '') return '';
    $dir = get_template_directory() . '/css/';
    $file = $dir . 'bundle-' . $type . '.css';
    if (!file_exists($file)) return '';
    foreach (array('fonts.css', 'style.css', 'pages.css', 'effects.css', 'home2.css') as $src) {
        if (!file_exists($dir . $src) || filemtime($dir . $src) > filemtime($file)) return '';
    }
    return $type;
}

function renewplus_enqueue_assets()
{
    $uri = get_template_directory_uri();
    $dir = get_template_directory();
    $post_id = get_queried_object_id();
    $hide_location_count = get_post_meta(
        $post_id,
        '_renewplus_hide_location_count',
        true
    );
    $bundle = renewplus_css_bundle();
    if ($bundle) {
        /* One stylesheet holding only the rules this kind of page uses (built by tools/build-css.php). */
        $main_style = 'renewplus-bundle';
        wp_enqueue_style($main_style, renewplus_css_url('bundle-' . $bundle . '.css'), array(), null);
    } else {
        $main_style = 'renewplus-effectscss';
        $css = array('fonts.css', 'style.css', 'pages.css', 'effects.css', 'home2.css');
        foreach ($css as $file) {
            if (file_exists($dir . '/css/' . $file))
                wp_enqueue_style('renewplus-' . sanitize_key($file), renewplus_css_url($file), array(), null);
        }
    }
    if (is_page_template('page-about.php') && file_exists($dir . '/css/about.css')) {
        wp_enqueue_style('renewplus-about', renewplus_css_url('about.css'), array(), null);
        if (file_exists($dir . '/js/about.js'))
            wp_enqueue_script('renewplus-about', renewplus_js_url('about.js'), array(), filemtime($dir . '/js/about.js'), true);
    }
    if (is_page_template('page-gallery.php') && file_exists($dir . '/js/gallery.js'))
        wp_enqueue_script('renewplus-gallery', renewplus_js_url('gallery.js'), array(), filemtime($dir . '/js/gallery.js'), true);
    if (is_page_template('page-blogs.php') && file_exists($dir . '/js/blogs.js'))
        wp_enqueue_script('renewplus-blogs', renewplus_js_url('blogs.js'), array(), filemtime($dir . '/js/blogs.js'), true);
    if (is_page_template('page-clinics.php')) {
        renewplus_enqueue_leaflet();
        wp_enqueue_script('renewplus-clinics', renewplus_js_url('clinics.js'), array('renewplus-leaflet'), filemtime($dir . '/js/clinics.js'), true);
        wp_localize_script(
            'renewplus-clinics',
            'renewplusData',
            array(
                'hideLocationCount' => $hide_location_count === '1'
            )
        );
    }
    if (is_singular('renewplus_clinic')) {
        renewplus_enqueue_leaflet();
        wp_enqueue_script('renewplus-clinic-single', renewplus_js_url('clinic-single.js'), array('renewplus-leaflet'), filemtime($dir . '/js/clinic-single.js'), true);
    }
    $js = array('script.js', 'nav.js', 'fx.js', 'journey.js', 'clinic-carousel.js', 'treatment-carousel.js');
    foreach ($js as $file) {
        if (file_exists($dir . '/js/' . $file))
            wp_enqueue_script('renewplus-' . sanitize_key($file), renewplus_js_url($file), array(), filemtime($dir . '/js/' . $file), true);
    }
    $primary = get_theme_mod('renewplus_primary_color', renewplus_get_default('renewplus_primary_color'));
    $secondary = get_theme_mod('renewplus_secondary_color', renewplus_get_default('renewplus_secondary_color'));
    $width = absint(get_theme_mod('renewplus_content_width', 1200));
    $custom = ':root{--renewplus-primary:' . sanitize_hex_color($primary) . ';--renewplus-secondary:' . sanitize_hex_color($secondary) . ';--renewplus-content-width:' . max(800, min(1600, $width)) . 'px}';
    $custom .= '.journey-line{--rail-scale:' . (absint(rp_val('rp_j_size')) / 100) . ';--smile-scale:' . (absint(rp_val('rp_j_final_size')) / 100) . ';--rail-color:' . sanitize_hex_color(rp_val('rp_j_ring')) . ';--heart-color:' . sanitize_hex_color(rp_val('rp_j_heart')) . '}';
    wp_add_inline_style($main_style, $custom);
    wp_localize_script('renewplus-journeyjs', 'renewplusJourney', array(
        'faces' => array(rp_smiley_url('rp_jf_1'), rp_smiley_url('rp_jf_2'), rp_smiley_url('rp_jf_3')),
        'pre' => rp_smiley_url('rp_jf_0'),
        'final' => rp_smiley_url('rp_jf_4'),
        'hearts' => rp_on('rp_j_hearts_on') ? 1 : 0,
        'animate' => rp_on('rp_j_animate') ? 1 : 0,
    ));
}
add_action('wp_enqueue_scripts', 'renewplus_enqueue_assets');

/* Home page: fetch the hero photo (a CSS background the browser would otherwise find late) right away. */
add_action('wp_head', function () {
    if (!is_front_page()) return;
    $hero = get_theme_mod('rp_s1_photo', '') ?: renewplus_asset_url('banners/hero.jpg');
    echo '<link rel="preload" as="image" href="' . esc_url($hero) . '" fetchpriority="high">' . "\n";
}, 1);
