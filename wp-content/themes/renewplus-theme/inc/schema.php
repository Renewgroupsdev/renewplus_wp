<?php

/**
 * Structured data (JSON-LD): the business on the home page, a MedicalClinic per clinic page, a MedicalProcedure
 * per treatment page, and BreadcrumbList on clinic and treatment pages. Yoast already prints WebSite / WebPage /
 * Organization / Article, so only the medical and local-business pieces are added here.
 */
if (!defined('ABSPATH')) {
    exit;
}

function renewplus_schema_print($data)
{
    echo '<script type="application/ld+json">' . wp_json_encode($data, JSON_UNESCAPED_SLASHES | JSON_UNESCAPED_UNICODE | JSON_HEX_TAG) . "</script>\n";
}

function renewplus_schema_brand()
{
    $name = get_bloginfo('name');
    return array('@type' => 'Organization', '@id' => home_url('/#organization'), 'name' => $name, 'url' => home_url('/'));
}

/* "9:00 AM – 8:00 PM" -> opening hours for every day; empty when the text can't be read. */
function renewplus_schema_hours($text)
{
    if (!preg_match('/(\d{1,2})(?::(\d{2}))?\s*(AM|PM)\s*[–\-to]+\s*(\d{1,2})(?::(\d{2}))?\s*(AM|PM)/i', (string) $text, $m)) return array();
    $to24 = function ($h, $min, $ap) {
        $h = (int) $h % 12 + (strtoupper($ap) === 'PM' ? 12 : 0);
        return sprintf('%02d:%02d', $h, (int) $min);
    };
    return array(array(
        '@type' => 'OpeningHoursSpecification',
        'dayOfWeek' => array('Monday', 'Tuesday', 'Wednesday', 'Thursday', 'Friday', 'Saturday', 'Sunday'),
        'opens' => $to24($m[1], $m[2] ?: 0, $m[3]),
        'closes' => $to24($m[4], $m[5] ?: 0, $m[6]),
    ));
}

function renewplus_schema_clinic($clinic_id)
{
    if (!class_exists('RenewPlus_Core') || !method_exists('RenewPlus_Core', 'clinic_data')) return null;
    $d = RenewPlus_Core::clinic_data($clinic_id);
    if (!empty($d['soon'])) return null;
    $schema = array(
        '@type' => 'MedicalClinic',
        '@id' => trailingslashit($d['url']) . '#clinic',
        'name' => get_bloginfo('name') . ' - ' . $d['city'],
        'url' => $d['url'],
        'parentOrganization' => array('@id' => home_url('/#organization')),
        'address' => array_filter(array(
            '@type' => 'PostalAddress',
            'streetAddress' => $d['addr'],
            'addressLocality' => $d['city'],
            'addressRegion' => $d['state'],
            'addressCountry' => 'IN',
        )),
    );
    if ($d['phone']) $schema['telephone'] = $d['phone'];
    if ($d['img']) $schema['image'] = $d['img'];
    if ($d['lat'] || $d['lng']) $schema['geo'] = array('@type' => 'GeoCoordinates', 'latitude' => $d['lat'], 'longitude' => $d['lng']);
    if ($d['map'] && strpos($d['map'], 'google.com/maps/search') === false) $schema['hasMap'] = $d['map'];
    if ($hours = renewplus_schema_hours($d['hours'])) $schema['openingHoursSpecification'] = $hours;
    return $schema;
}

function renewplus_schema_breadcrumb($items)
{
    $list = array();
    foreach ($items as $name => $url) {
        $list[] = array('@type' => 'ListItem', 'position' => count($list) + 1, 'name' => wp_strip_all_tags($name), 'item' => $url);
    }
    return array('@type' => 'BreadcrumbList', 'itemListElement' => $list);
}

add_action('wp_head', function () {
    if (is_front_page()) {
        $same = array_values(array_filter(array(rp_val('rp_ft_facebook'), rp_val('rp_ft_instagram'))));
        $biz = array(
            '@context' => 'https://schema.org',
            '@type' => 'MedicalBusiness',
            '@id' => home_url('/#business'),
            'name' => get_bloginfo('name'),
            'url' => home_url('/'),
            'logo' => rp_img('rp_logo'),
            'image' => rp_img('rp_logo'),
            'telephone' => (string) rp_val('rp_ft_phone'),
            'email' => (string) rp_val('rp_ft_email'),
            'description' => get_bloginfo('description'),
            'areaServed' => array('@type' => 'Country', 'name' => 'India'),
            'parentOrganization' => array('@id' => home_url('/#organization')),
        );
        if ($same) $biz['sameAs'] = $same;
        renewplus_schema_print(array_filter($biz));
        return;
    }

    if (is_singular('renewplus_clinic')) {
        $id = get_queried_object_id();
        $clinic = renewplus_schema_clinic($id);
        if (!$clinic) return;
        $crumbs = array('Home' => home_url('/'));
        if ($list = get_page_by_path('clinics')) $crumbs[get_the_title($list)] = get_permalink($list);
        $crumbs[get_the_title($id)] = get_permalink($id);
        renewplus_schema_print(array('@context' => 'https://schema.org', '@graph' => array($clinic, renewplus_schema_breadcrumb($crumbs))));
        return;
    }

    if (is_page() && function_exists('renewplus_is_treatment_page') && renewplus_is_treatment_page(get_queried_object_id())) {
        $id = get_queried_object_id();
        $url = renewplus_treatment_canonical() ?: get_permalink($id);
        $clinic = function_exists('renewplus_current_clinic') && !empty($GLOBALS['rp_url_clinic']) ? renewplus_current_clinic() : null;
        $meta = function_exists('renewplus_seo_clinic_meta') ? renewplus_seo_clinic_meta() : null;
        $name = (string) get_post_meta($id, '_renewplus_service_hero_title', true) ?: get_the_title($id);
        $name = trim(wp_strip_all_tags(preg_replace('/\s*\|\s*/', ' ', $name)));
        $desc = $meta ? renewplus_seo_trim($meta['desc']) : renewplus_seo_trim((string) get_post_meta($id, '_renewplus_service_hero_description', true));
        $proc = array('@type' => 'MedicalProcedure', '@id' => $url . '#procedure', 'name' => $name, 'url' => $url);
        if ($desc !== '') $proc['description'] = $desc;
        $graph = array();
        $crumbs = array('Home' => home_url('/'));
        if ($clinic) {
            $c = renewplus_schema_clinic($clinic->ID);
            if ($c) {
                $proc['location'] = array('@id' => $c['@id']);
                $graph[] = $c;
            }
            $crumbs[get_the_title($clinic)] = get_permalink($clinic);
        }
        $crumbs[$name] = $url;
        array_unshift($graph, $proc);
        $graph[] = renewplus_schema_breadcrumb($crumbs);
        renewplus_schema_print(array('@context' => 'https://schema.org', '@graph' => $graph));
    }
}, 20);
