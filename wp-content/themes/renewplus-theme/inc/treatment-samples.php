<?php

/** Sample content migrated from rp_ui_source.zip. */
if (!defined('ABSPATH')) {
    exit;
}

function renewplus_treatment_samples()
{
    return array(
        array('slug' => 'gfc-treatment', 'title' => 'GFC Treatment', 'category' => 'hair', 'short' => 'Growth Factor Concentrate', 'kind' => 'Non-surgical', 'image' => 'gfc-treatment.jpg', 'card' => 'A refined, concentrated growth-factor serum that reduces hair fall and builds density.'),
        array('slug' => 'prp-treatment', 'title' => 'PRP Treatment', 'category' => 'hair', 'short' => 'Platelet-Rich Plasma', 'kind' => 'Non-surgical', 'image' => 'prp-treatment.jpg', 'card' => 'Platelets from your own blood are injected into the scalp to activate hair follicles.', 'tagline' => 'A natural, non-surgical way to stimulate hair growth using your body’s own platelets.', 'overview' => 'PRP (Platelet-Rich Plasma) hair treatment is a natural, non-surgical solution that uses your body’s own platelets to stimulate hair growth. It is a minimally invasive procedure that targets hair loss, thinning and scalp health concerns.', 'procedure' => 'Platelets are separated from a small sample of your blood and injected into the scalp to activate the hair follicles. A numbing cream is applied beforehand to minimise discomfort during the injections.', 'facts' => array(array('Type', 'Non-surgical'), array('Sessions', 'Multiple sessions'), array('Downtime', 'None'), array('Suitable for', 'Men & women')), 'benefits' => array('Natural regrowth using your body’s own growth factors', 'Strengthens hair, reduces hair fall and improves thickness', 'No cuts or stitches required', 'Resume daily activities straight away', 'Quick, comfort-focused procedure', 'Works for men and women with thinning or receding hairlines'), 'candidates' => 'PRP works best for people with active hair follicles who are experiencing early hair loss or thinning. Completely bald areas may see limited results.', 'faqs' => array(array('How much does PRP cost?', 'The cost varies with the number of sessions and your individual condition. We share a clear estimate after your consultation.'), array('Are there side effects?', 'Temporary redness or swelling may occur and usually subsides quickly.'))),
        array('slug' => 'fue-hair-treatment', 'title' => 'FUE Hair Treatment', 'category' => 'hair', 'short' => 'Follicular Unit Extraction', 'kind' => 'Surgical', 'image' => 'fue-hair-treatment.jpg', 'card' => 'Permanent hair restoration that rebuilds a natural-looking hairline, one follicle at a time.'),
        array('slug' => 'beard-transplant', 'title' => 'Beard Transplant', 'category' => 'hair', 'short' => 'Natural Beard Restoration', 'kind' => 'Surgical', 'image' => 'beard-transplant.jpg', 'card' => 'A fuller beard designed around your facial features and natural growth pattern.'),
        array('slug' => 'mesotherapy-hair-treatment', 'title' => 'Mesotherapy Hair Treatment', 'category' => 'hair', 'short' => 'Nutrient Scalp Therapy', 'kind' => 'Non-surgical', 'image' => 'mesotherapy-hair-treatment.jpg', 'card' => 'Targeted nutrients delivered to support a healthier scalp and stronger hair.'),
        array('slug' => 'female-hair-transplant', 'title' => 'Female Hair Transplant', 'category' => 'hair', 'short' => 'Restoration Designed for Women', 'kind' => 'Surgical', 'image' => 'female-hair-transplant.jpg', 'card' => 'A personalised transplant plan for women experiencing thinning or hairline changes.'),
        array('slug' => 'hydrafacial-treatment', 'title' => 'Hydrafacial Treatment', 'category' => 'skin', 'short' => 'Cleanse, Extract & Hydrate', 'kind' => 'Non-surgical', 'image' => 'hydrafacial-treatment.jpg', 'card' => 'A multi-step facial that deeply cleanses, exfoliates and hydrates for an instant glow.'),
        array('slug' => 'derma-planing-treatment', 'title' => 'Derma Planing Treatment', 'category' => 'skin', 'short' => 'Smooth & Brighten', 'kind' => 'Non-surgical', 'image' => 'dermaplaning-treatment.jpg', 'card' => 'A gentle exfoliation treatment that reveals smoother, brighter-looking skin.'),
        array('slug' => 'chemical-peel-treatment', 'title' => 'Chemical Peel Treatment', 'category' => 'skin', 'short' => 'Targeted Skin Renewal', 'kind' => 'Non-surgical', 'image' => 'chemical-peel-treatment.jpg', 'card' => 'A controlled peel tailored to concerns such as acne, pigmentation and uneven texture.'),
        array('slug' => 'q-switch-laser-treatment', 'title' => 'Q Switch Laser Treatment', 'category' => 'skin', 'short' => 'Pigmentation & Tattoo Care', 'kind' => 'Non-surgical', 'image' => 'q-switch-laser-treatment.jpg', 'card' => 'Precision laser care for pigmentation, tanning, uneven tone and tattoo removal.'),
        array('slug' => 'iv-glutathione-treatment', 'title' => 'IV Glutathione Treatment', 'category' => 'skin', 'short' => 'Antioxidant Skin Support', 'kind' => 'Non-surgical', 'image' => 'iv-glutathione-treatment.jpg', 'card' => 'Doctor-led antioxidant support for a more even, radiant-looking complexion.'),
    );
}

function renewplus_sample_treatment($slug)
{
    foreach (renewplus_treatment_samples() as $treatment) if ($treatment['slug'] === $slug) return $treatment;
    return null;
}

function renewplus_treatment_detail_url($slug)
{
    $pages = get_pages(array('meta_key' => '_renewplus_service_sample_slug', 'meta_value' => sanitize_key($slug), 'number' => 1));
    if (empty($pages)) $pages = get_pages(array('meta_key' => '_wp_page_template', 'meta_value' => 'page-treatment-details.php', 'number' => 1));
    $base = !empty($pages) ? get_permalink($pages[0]->ID) : home_url('/treatment-details/');
    return add_query_arg('treatment', sanitize_key($slug), $base);
}

function renewplus_service_page_defaults($slug = 'prp-treatment')
{
    $sample = renewplus_sample_treatment($slug) ?: renewplus_sample_treatment('prp-treatment');
    $image = renewplus_asset_url('treatments/' . $sample['image']);
    $facts = !empty($sample['facts']) ? $sample['facts'] : array(array('Type', $sample['kind']), array('Sessions', 'Personalised plan'), array('Downtime', 'Minimal'), array('Suitable for', 'Men & women'));
    $fact_lines = array();
    foreach ($facts as $fact) $fact_lines[] = $fact[0] . ' | ' . $fact[1];
    $faqs = !empty($sample['faqs']) ? $sample['faqs'] : array(array('Is this treatment right for me?', 'Your specialist will recommend a treatment plan after your consultation.'));
    $faq_lines = array();
    foreach ($faqs as $faq) $faq_lines[] = $faq[0] . ' | ' . $faq[1];
    return array(
        'sample_slug' => $sample['slug'],
        'hero_eyebrow' => strtoupper($sample['kind'] . ' · ' . $sample['short']),
        'hero_title' => $sample['title'],
        'hero_description' => $sample['tagline'] ?? $sample['card'],
        'hero_image' => $image,
        'facts' => implode("\n", $fact_lines),
        'overview' => $sample['overview'] ?? $sample['card'],
        'procedure' => $sample['procedure'] ?? 'Your specialist assesses your concerns, explains the plan and performs the procedure with comfort and safety in mind.',
        'candidates' => $sample['candidates'] ?? 'Your specialist will confirm whether this treatment is right for you.',
        'benefits' => implode("\n", $sample['benefits'] ?? array('A personalised treatment plan', 'Specialist-led care', 'Comfort-focused process')),
        'faqs' => implode("\n", $faq_lines),
    );
}

function renewplus_service_page_value($page_id, $key, $defaults)
{
    $value = get_post_meta($page_id, '_renewplus_service_' . $key, true);
    return $value === '' ? ($defaults[$key] ?? '') : $value;
}

/* Clinic the visitor picked (cookie rp_clinic, set by visiting a clinic page or ?clinic=slug). Null = show the default content. */
function renewplus_current_clinic()
{
    $slug = isset($_COOKIE['rp_clinic']) ? sanitize_title(wp_unslash($_COOKIE['rp_clinic'])) : '';
    if ($slug === '') return null;
    $clinic = get_page_by_path($slug, OBJECT, 'renewplus_clinic');
    return ($clinic && $clinic->post_status === 'publish') ? $clinic : null;
}

/* City-prefixed treatment URLs: /{clinic-slug}/{treatment-page}/ serves that treatment page for the clinic. */
function renewplus_is_treatment_page($page_id)
{
    return get_post_meta($page_id, '_wp_page_template', true) === 'page-treatment-details.php';
}

add_filter('request', function ($qv) {
    /* work from the requested path: WordPress may have matched a different rule (e.g. attachment) for /city/page/ */
    $path = isset($GLOBALS['wp']->request) ? trim($GLOBALS['wp']->request, '/') : '';
    if (substr_count($path, '/') !== 1) return $qv;
    list($first, $rest) = explode('/', $path, 2);
    if (get_page_by_path($path)) return $qv;
    $clinic = get_page_by_path($first, OBJECT, 'renewplus_clinic');
    if (!$clinic) return $qv;
    $page = get_page_by_path($rest);
    if (!$page || !renewplus_is_treatment_page($page->ID)) {
        /* a custom per-clinic URL slug */
        $found = get_posts(array('post_type' => 'page', 'post_status' => 'publish', 'numberposts' => 1, 'meta_key' => '_renewplus_service_c' . $clinic->ID . '_url_slug', 'meta_value' => $rest));
        $page = $found ? $found[0] : null;
    }
    if (!$page || !renewplus_is_treatment_page($page->ID)) return $qv;
    $GLOBALS['rp_url_clinic'] = $first;
    return array('pagename' => get_page_uri($page));
});
add_filter('redirect_canonical', function ($redirect) {
    return isset($GLOBALS['rp_url_clinic']) ? false : $redirect;
});

/* Treatment page links carry the selected clinic's city. */
add_filter('page_link', function ($link, $page_id) {
    if (is_admin() || (int) get_option('page_on_front') === (int) $page_id) return $link;
    $clinic = renewplus_current_clinic();
    if (!$clinic || !renewplus_is_treatment_page($page_id)) return $link;
    $home = home_url('/');
    $custom = renewplus_service_clinic_value($page_id, $clinic->ID, 'url_slug');
    if ($custom !== '') return $home . $clinic->post_name . '/' . $custom . '/';
    return strpos($link, $home . $clinic->post_name . '/') === 0 ? $link : preg_replace('#^' . preg_quote($home, '#') . '#', $home . $clinic->post_name . '/', $link, 1);
}, 10, 2);

/* Same for links stored as plain URLs (e.g. a treatment's "Detail page URL"). */
function renewplus_clinic_url($url)
{
    if (is_admin() || !$url || !renewplus_current_clinic()) return $url;
    $id = url_to_postid($url);
    if (!$id || !renewplus_is_treatment_page($id)) return $url;
    $query = wp_parse_url($url, PHP_URL_QUERY);
    return get_permalink($id) . ($query ? '?' . $query : '');
}

add_action('template_redirect', function () {
    $slug = '';
    if (isset($_GET['clinic'])) $slug = sanitize_title(wp_unslash($_GET['clinic']));
    elseif (!empty($GLOBALS['rp_url_clinic'])) $slug = $GLOBALS['rp_url_clinic'];
    elseif (is_singular('renewplus_clinic')) $slug = (string) get_post_field('post_name', get_queried_object_id());
    if ($slug === '') return;
    $valid = $slug !== 'all' && get_page_by_path($slug, OBJECT, 'renewplus_clinic');
    $value = $valid ? $slug : '';
    setcookie('rp_clinic', $value, $valid ? time() + 30 * DAY_IN_SECONDS : time() - DAY_IN_SECONDS, '/', '', is_ssl(), true);
    if ($valid) $_COOKIE['rp_clinic'] = $value;
    else unset($_COOKIE['rp_clinic']);
});

/* Per-clinic override for a treatment details page; '' = no override (use the default content). */
function renewplus_service_clinic_value($page_id, $clinic_id, $key)
{
    return (string) get_post_meta($page_id, '_renewplus_service_c' . (int) $clinic_id . '_' . $key, true);
}

function renewplus_service_page_enabled($page_id, $section)
{
    $value = get_post_meta($page_id, '_renewplus_service_show_' . $section, true);
    return $value === '' || $value === '1';
}

/* Treatments for the compare table and related cards: Renew Plus Core entries, falling back to the bundled samples. */

function renewplus_treatment_list($category)
{
    $items = array();

    $posts = get_posts(array(
        'post_type'      => 'renewplus_treatment',
        'post_status'    => 'publish',
        'numberposts'    => -1,
        'orderby'        => array(
            'menu_order' => 'ASC',
            'date'       => 'ASC'
        ),
        'tax_query'      => array(
            array(
                'taxonomy' => 'renewplus_treatment_category',
                'field'    => 'slug',
                'terms'    => $category
            )
        )
    ));

    $seen_titles = array();
    foreach ($posts as $p) {
        // Prevent duplicate treatment names.
        $title_key = strtolower(
            trim(wp_strip_all_tags($p->post_title))
        );

        if (isset($seen_titles[$title_key])) {
            continue;
        }

        $seen_titles[$title_key] = true;

        // 1. Get the actual Treatment Details page ID.
        $detail_page_id = absint(
            get_post_meta(
                $p->ID,
                '_renewplus_source_page_id',
                true
            )
        );

        // 2. Fallback: resolve the saved Detail Page URL.
        if (!$detail_page_id) {
            $saved_url = get_post_meta(
                $p->ID,
                '_renewplus_detail_page_url',
                true
            );

            if ($saved_url) {
                $detail_page_id = absint(
                    url_to_postid($saved_url)
                );
            }
        }
        // Prevent duplicate treatment names.
        $title_key = strtolower(
            trim(wp_strip_all_tags($p->post_title))
        );

        if (isset($seen_titles[$title_key])) {
            continue;
        }

        $seen_titles[$title_key] = true;

        // 3. Fallback: find a page using its treatment sample slug.
        if (
            !$detail_page_id ||
            get_post_meta(
                $detail_page_id,
                '_wp_page_template',
                true
            ) !== 'page-treatment-details.php'
        ) {
            $matching_pages = get_posts(array(
                'post_type'      => 'page',
                'post_status'    => 'publish',
                'numberposts'    => 1,
                'meta_query'     => array(
                    array(
                        'key'     => '_renewplus_service_sample_slug',
                        'value'   => $p->post_name,
                        'compare' => '='
                    ),
                    array(
                        'key'     => '_wp_page_template',
                        'value'   => 'page-treatment-details.php',
                        'compare' => '='
                    )
                )
            ));

            $detail_page_id = !empty($matching_pages)
                ? (int) $matching_pages[0]->ID
                : 0;
        }

        // 4. Generate the actual page URL.
        // Existing page_link filter adds the selected clinic prefix.
        $treatment_url = $detail_page_id
            ? get_permalink($detail_page_id)
            : '';

        $items[] = array(
            'slug'  => $p->post_name,
            'title' => $p->post_title,
            'kind'  => get_post_meta(
                $p->ID,
                '_renewplus_category_label',
                true
            ),
            'short' => get_post_meta(
                $p->ID,
                '_renewplus_subtitle',
                true
            ),
            'card'  => has_excerpt($p)
                ? get_the_excerpt($p)
                : wp_trim_words($p->post_content, 24),
            'icon'  => get_post_meta(
                $p->ID,
                '_renewplus_icon_class',
                true
            ) ?: 'sparkle',
            'image' => get_the_post_thumbnail_url(
                $p,
                'large'
            ) ?: '',
            'url'   => $treatment_url
        );
    }

    if ($items) {
        return $items;
    }

    // Bundled sample fallback.
    foreach (renewplus_treatment_samples() as $t) {

        if ($t['category'] !== $category) {
            continue;
        }

        $items[] = array(
            'slug'  => $t['slug'],
            'title' => $t['title'],
            'kind'  => $t['kind'],
            'short' => $t['short'],
            'card'  => $t['card'],
            'icon'  => 'sparkle',
            'image' => renewplus_asset_url(
                'treatments/' . $t['image']
            ),
            'url'   => renewplus_treatment_detail_url($t['slug'])
        );
    }

    return $items;
}

/* City name of a clinic (the City field, falling back to the post title). */
function renewplus_clinic_city($clinic) {
    if (class_exists('RenewPlus_Core') && method_exists('RenewPlus_Core', 'clinic_data')) {
        $d = RenewPlus_Core::clinic_data($clinic->ID);
        if (!empty($d['city'])) return $d['city'];
    }
    return get_the_title($clinic);
}
