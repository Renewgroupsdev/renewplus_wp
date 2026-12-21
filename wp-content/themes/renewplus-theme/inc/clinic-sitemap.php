<?php

/**
 * Clinic-wise treatment URLs (/{clinic}/{treatment}/) for search engines.
 * These URLs are virtual (see inc/treatment-samples.php), so Yoast does not list them. This file:
 *  1. builds the list of URLs,
 *  2. adds them to the Yoast sitemap as "clinic-treatment-sitemap.xml",
 *  3. shows the same list in wp-admin: Renew Plus Core → Clinic Sitemap.
 */
if (!defined('ABSPATH')) {
    exit;
}

/**
 * Every clinic x treatment-page combination.
 * Each row: clinic, city, page, title, url, has_seo, included, reason.
 * A pair is listed in the sitemap when the clinic is open and the treatment has its own meta title or description for
 * that clinic (or when "include all" is ticked).
 */
function renewplus_clinic_sitemap_rows()
{
    $rows = array();
    $include_all = get_option('renewplus_sitemap_include_all') === '1';
    $clinics = get_posts(array('post_type' => 'renewplus_clinic', 'post_status' => 'publish', 'numberposts' => -1, 'orderby' => 'title', 'order' => 'ASC'));
    $pages = get_posts(array('post_type' => 'page', 'post_status' => 'publish', 'numberposts' => -1, 'orderby' => 'title', 'order' => 'ASC', 'meta_key' => '_wp_page_template', 'meta_value' => 'page-treatment-details.php'));
    $home = home_url('/');
    foreach ($clinics as $clinic) {
        $soon = get_post_meta($clinic->ID, '_renewplus_coming_soon_yes_or_empty', true) !== '';
        $city = function_exists('renewplus_clinic_city') ? renewplus_clinic_city($clinic) : $clinic->post_title;
        foreach ($pages as $page) {
            $custom = trim((string) get_post_meta($page->ID, '_renewplus_service_c' . $clinic->ID . '_url_slug', true), '/');
            $path = $clinic->post_name . '/' . ($custom !== '' ? $custom : get_page_uri($page)) . '/';
            $has_seo = trim((string) get_post_meta($page->ID, '_renewplus_service_c' . $clinic->ID . '_seo_title', true)) !== ''
                || trim((string) get_post_meta($page->ID, '_renewplus_service_c' . $clinic->ID . '_seo_desc', true)) !== '';
            $included = !$soon && ($has_seo || $include_all);
            $reason = $soon ? 'Clinic is "coming soon"' : ($included ? 'Listed' : 'No clinic meta title / description');
            $rows[] = array(
                'clinic' => $clinic->post_title,
                'city' => $city,
                'page' => $page->post_title,
                'url' => $home . $path,
                'has_seo' => $has_seo,
                'included' => $included,
                'reason' => $reason,
                'modified' => get_post_modified_time('c', true, $page),
            );
        }
    }
    return $rows;
}

function renewplus_clinic_sitemap_url()
{
    return home_url('/clinic-treatment-sitemap.xml');
}

/* ---- Yoast sitemap ---- */
add_action('init', function () {
    global $wpseo_sitemaps;
    if (!isset($wpseo_sitemaps) || !is_object($wpseo_sitemaps) || !method_exists($wpseo_sitemaps, 'register_sitemap')) return;
    $wpseo_sitemaps->register_sitemap('clinic-treatment', function () {
        global $wpseo_sitemaps;
        $xml = '<urlset xmlns="http://www.sitemaps.org/schemas/sitemap/0.9">' . "\n";
        foreach (renewplus_clinic_sitemap_rows() as $r) {
            if (!$r['included']) continue;
            $xml .= "\t<url>\n\t\t<loc>" . esc_url($r['url']) . "</loc>\n\t\t<lastmod>" . esc_html($r['modified']) . "</lastmod>\n\t</url>\n";
        }
        $xml .= '</urlset>';
        $wpseo_sitemaps->set_sitemap($xml);
    });
}, 20);

add_filter('wpseo_sitemap_index', function ($xml) {
    return $xml . "<sitemap>\n\t<loc>" . esc_url(home_url('/clinic-treatment-sitemap.xml')) . "</loc>\n\t<lastmod>" . esc_html(gmdate('c')) . "</lastmod>\n</sitemap>\n";
});

/* ---- wp-admin page ---- */
add_action('admin_init', function () {
    register_setting('renewplus_clinic_sitemap', 'renewplus_sitemap_include_all', array('type' => 'string', 'sanitize_callback' => function ($v) {
        return $v === '1' ? '1' : '';
    }));
});

add_action('admin_menu', function () {
    add_submenu_page('renewplus-core', 'Clinic Sitemap', 'Clinic Sitemap', 'manage_options', 'renewplus-clinic-sitemap', 'renewplus_clinic_sitemap_page');
}, 20);

function renewplus_clinic_sitemap_page()
{
    $rows = renewplus_clinic_sitemap_rows();
    $listed = count(array_filter($rows, function ($r) {
        return $r['included'];
    }));
    $map = renewplus_clinic_sitemap_url();
    echo '<div class="wrap"><h1>Clinic Sitemap</h1>';
    echo '<p>Clinic-wise treatment URLs (<code>/{clinic}/{treatment}/</code>) that are added to your Yoast sitemap. Submit <a href="' . esc_url(home_url('/sitemap_index.xml')) . '" target="_blank" rel="noopener">sitemap_index.xml</a> in Google Search Console; it already includes this list.</p>';
    echo '<p><strong>Sitemap file:</strong> <a href="' . esc_url($map) . '" target="_blank" rel="noopener">' . esc_html($map) . '</a> &nbsp;|&nbsp; <strong>' . (int) $listed . '</strong> of ' . count($rows) . ' URLs listed</p>';
    echo '<form method="post" action="options.php">';
    settings_fields('renewplus_clinic_sitemap');
    echo '<p><label><input type="checkbox" name="renewplus_sitemap_include_all" value="1" ' . checked(get_option('renewplus_sitemap_include_all'), '1', false) . '> List every clinic &amp; treatment URL, even when it has no clinic meta title / description of its own (not recommended: near-duplicate pages may not be indexed).</label></p>';
    submit_button('Save', 'secondary', 'submit', false);
    echo '</form><br>';
    echo '<table class="widefat striped"><thead><tr><th>#</th><th>Clinic</th><th>Treatment page</th><th>URL</th><th>Clinic SEO filled</th><th>In sitemap</th></tr></thead><tbody>';
    $i = 0;
    foreach ($rows as $r) {
        $i++;
        echo '<tr><td>' . $i . '</td><td>' . esc_html($r['clinic']) . '</td><td>' . esc_html($r['page']) . '</td><td><a href="' . esc_url($r['url']) . '" target="_blank" rel="noopener">' . esc_html($r['url']) . '</a></td><td>' . ($r['has_seo'] ? '&#10003;' : '&mdash;') . '</td><td>' . ($r['included'] ? '<span style="color:#1a7f37;font-weight:600">Yes</span>' : '<span style="color:#996800">No</span> <small>(' . esc_html($r['reason']) . ')</small>') . '</td></tr>';
    }
    echo '</tbody></table></div>';
}

/**
 * Plain, crawlable links from a clinic page to its clinic-wise treatment pages (same set as the sitemap), so search
 * engines can reach them by following links without needing the visitor's clinic cookie.
 */
function renewplus_clinic_treatment_links($clinic_id)
{
    $links = array();
    $clinic = get_post($clinic_id);
    if (!$clinic) return $links;
    foreach (renewplus_clinic_sitemap_rows() as $r) {
        if ($r['included'] && $r['clinic'] === $clinic->post_title) $links[] = array('title' => $r['page'], 'url' => $r['url']);
    }
    return $links;
}
