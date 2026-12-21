<?php

/**
 * SEO glue for Yoast SEO: clinic-specific meta on treatment pages. Without Yoast, inc/seo-fallback.php supplies the built-in tags.
 */
if (!defined('ABSPATH')) {
    exit;
}

function renewplus_seo_trim($text, $len = 160)
{
    $text = trim(preg_replace('/\s+/', ' ', wp_strip_all_tags(strip_shortcodes((string) $text))));
    if (mb_strlen($text) <= $len) return $text;
    $cut = mb_substr($text, 0, $len - 1);
    $space = mb_strrpos($cut, ' ');
    return rtrim($space ? mb_substr($cut, 0, $space) : $cut, " ,.;:–-") . '…';
}

/* Treatment details page viewed for a chosen clinic: its own meta title / description / keywords (city-filled when not set). */
function renewplus_seo_clinic_meta()
{
    static $meta = false;
    if ($meta !== false) return $meta;
    $meta = null;
    if (!is_page() || !function_exists('renewplus_current_clinic')) return $meta;
    $id = get_queried_object_id();
    if (!renewplus_is_treatment_page($id)) return $meta;
    $saved = get_post_meta($id, '_renewplus_service_sample_slug', true);
    $requested = isset($_GET['treatment']) ? sanitize_key(wp_unslash($_GET['treatment'])) : '';
    /* Only a clinic URL (/{clinic}/treatment/) gets clinic-specific meta: the cookie alone must not change what search engines see. */
    $clinic = ($requested && $requested !== $saved) || empty($GLOBALS['rp_url_clinic']) ? null : renewplus_current_clinic();
    if (!$clinic) return $meta;
    $own = function ($k) use ($id, $clinic) {
        return renewplus_service_clinic_value($id, $clinic->ID, $k);
    };
    $city = renewplus_clinic_city($clinic);
    $name = $own('hero_title') ?: (string) get_post_meta($id, '_renewplus_service_hero_title', true) ?: get_the_title($id);
    $lead = $own('hero_description') ?: (string) get_post_meta($id, '_renewplus_service_hero_description', true);
    $auto = renewplus_seo_localized_defaults($id, $city);
    $meta = array(
        'title' => $own('seo_title') ?: $auto['title'] ?: $name . ' in ' . $city . ' | ' . get_bloginfo('name'),
        'desc' => $own('seo_desc') ?: $auto['desc'] ?: 'Book ' . $name . ' at Renew Plus ' . $city . '. ' . $lead,
        'keywords' => $own('seo_keywords') ?: $auto['keywords'] ?: implode(', ', array($name . ' in ' . $city, $name . ' ' . $city, 'hair and skin clinic in ' . $city, 'Renew Plus ' . $city))
    );
    return $meta;
}

/* The page's default meta title / description / keywords (Yoast or theme SEO box) with "India" swapped for the clinic city.
   A field that has no default or no "India" in it comes back empty so the caller can use its own fallback. */
function renewplus_seo_localized_defaults($page_id, $city)
{
    $get = function ($keys) use ($page_id) {
        foreach ($keys as $k) {
            $v = trim((string) get_post_meta($page_id, $k, true));
            if ($v !== '' && strpos($v, '%%') === false) return $v;
        }
        return '';
    };
    $swap = function ($text) use ($city) {
        $out = preg_replace('/\bIndia\b/i', $city, $text, -1, $n);
        return ($text !== '' && $n) ? $out : '';
    };
    return array(
        'title' => $swap($get(array('_yoast_wpseo_title', '_renewplus_seo_title'))),
        'desc' => $swap($get(array('_yoast_wpseo_metadesc', '_renewplus_seo_desc'))),
        'keywords' => $swap($get(array('_renewplus_seo_keywords')))
    );
}

/* Yoast: swap in the clinic's values on treatment pages (Yoast has no keywords tag, so it is printed here). */
foreach (array('wpseo_title', 'wpseo_opengraph_title', 'wpseo_twitter_title') as $rp_hook)
    add_filter($rp_hook, function ($v) {
        $m = renewplus_seo_clinic_meta();
        return $m ? $m['title'] : $v;
    }, 20);
foreach (array('wpseo_metadesc', 'wpseo_opengraph_desc', 'wpseo_twitter_description') as $rp_hook)
    add_filter($rp_hook, function ($v) {
        $m = renewplus_seo_clinic_meta();
        return $m ? renewplus_seo_trim($m['desc']) : $v;
    }, 20);
/* Treatment pages are served at /treatment/ and /{clinic}/treatment/. The canonical is the URL that was requested (no query
   string), so it never depends on the visitor's clinic cookie. Empty when the page is not a treatment page. */
function renewplus_treatment_canonical()
{
    /* Clinic pages: always the real permalink (Yoast's saved indexable can hold an outdated /blog/ prefix). */
    if (is_singular('renewplus_clinic')) return get_permalink(get_queried_object_id());
    if (!is_page() || !function_exists('renewplus_is_treatment_page') || !renewplus_is_treatment_page(get_queried_object_id())) return '';
    $path = isset($GLOBALS['wp']->request) ? trim((string) $GLOBALS['wp']->request, '/') : '';
    return $path === '' ? '' : home_url(user_trailingslashit($path));
}
foreach (array('wpseo_canonical', 'wpseo_opengraph_url', 'get_canonical_url') as $rp_hook)
    add_filter($rp_hook, function ($v) {
        $c = renewplus_treatment_canonical();
        return $c !== '' ? $c : $v;
    }, 20);

// Without Yoast SEO (or a compatible plugin), the theme prints its own titles, descriptions and social tags.
if (!(defined('WPSEO_VERSION') || class_exists('WPSEO_Options'))) {
    require_once get_template_directory() . '/inc/seo-fallback.php';
}
