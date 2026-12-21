<?php
/** Sample content migrated from rp_ui_source.zip. */
if (!defined('ABSPATH')) { exit; }

function renewplus_treatment_samples() {
    return array(
        array('slug'=>'gfc-treatment','title'=>'GFC Treatment','category'=>'hair','short'=>'Growth Factor Concentrate','kind'=>'Non-surgical','image'=>'gfc-treatment.jpg','card'=>'A refined, concentrated growth-factor serum that reduces hair fall and builds density.'),
        array('slug'=>'prp-treatment','title'=>'PRP Treatment','category'=>'hair','short'=>'Platelet-Rich Plasma','kind'=>'Non-surgical','image'=>'prp-treatment.jpg','card'=>'Platelets from your own blood are injected into the scalp to activate hair follicles.','tagline'=>'A natural, non-surgical way to stimulate hair growth using your body’s own platelets.','overview'=>'PRP (Platelet-Rich Plasma) hair treatment is a natural, non-surgical solution that uses your body’s own platelets to stimulate hair growth. It is a minimally invasive procedure that targets hair loss, thinning and scalp health concerns.','procedure'=>'Platelets are separated from a small sample of your blood and injected into the scalp to activate the hair follicles. A numbing cream is applied beforehand to minimise discomfort during the injections.','facts'=>array(array('Type','Non-surgical'),array('Sessions','Multiple sessions'),array('Downtime','None'),array('Suitable for','Men & women')),'benefits'=>array('Natural regrowth using your body’s own growth factors','Strengthens hair, reduces hair fall and improves thickness','No cuts or stitches required','Resume daily activities straight away','Quick, comfort-focused procedure','Works for men and women with thinning or receding hairlines'),'candidates'=>'PRP works best for people with active hair follicles who are experiencing early hair loss or thinning. Completely bald areas may see limited results.','faqs'=>array(array('How much does PRP cost?','The cost varies with the number of sessions and your individual condition. We share a clear estimate after your consultation.'),array('Are there side effects?','Temporary redness or swelling may occur and usually subsides quickly.'))),
        array('slug'=>'fue-hair-treatment','title'=>'FUE Hair Treatment','category'=>'hair','short'=>'Follicular Unit Extraction','kind'=>'Surgical','image'=>'fue-hair-treatment.jpg','card'=>'Permanent hair restoration that rebuilds a natural-looking hairline, one follicle at a time.'),
        array('slug'=>'beard-transplant','title'=>'Beard Transplant','category'=>'hair','short'=>'Natural Beard Restoration','kind'=>'Surgical','image'=>'beard-transplant.jpg','card'=>'A fuller beard designed around your facial features and natural growth pattern.'),
        array('slug'=>'mesotherapy-hair-treatment','title'=>'Mesotherapy Hair Treatment','category'=>'hair','short'=>'Nutrient Scalp Therapy','kind'=>'Non-surgical','image'=>'mesotherapy-hair-treatment.jpg','card'=>'Targeted nutrients delivered to support a healthier scalp and stronger hair.'),
        array('slug'=>'female-hair-transplant','title'=>'Female Hair Transplant','category'=>'hair','short'=>'Restoration Designed for Women','kind'=>'Surgical','image'=>'female-hair-transplant.jpg','card'=>'A personalised transplant plan for women experiencing thinning or hairline changes.'),
        array('slug'=>'hydrafacial-treatment','title'=>'Hydrafacial Treatment','category'=>'skin','short'=>'Cleanse, Extract & Hydrate','kind'=>'Non-surgical','image'=>'hydrafacial-treatment.jpg','card'=>'A multi-step facial that deeply cleanses, exfoliates and hydrates for an instant glow.'),
        array('slug'=>'derma-planing-treatment','title'=>'Derma Planing Treatment','category'=>'skin','short'=>'Smooth & Brighten','kind'=>'Non-surgical','image'=>'dermaplaning-treatment.jpg','card'=>'A gentle exfoliation treatment that reveals smoother, brighter-looking skin.'),
        array('slug'=>'chemical-peel-treatment','title'=>'Chemical Peel Treatment','category'=>'skin','short'=>'Targeted Skin Renewal','kind'=>'Non-surgical','image'=>'chemical-peel-treatment.jpg','card'=>'A controlled peel tailored to concerns such as acne, pigmentation and uneven texture.'),
        array('slug'=>'q-switch-laser-treatment','title'=>'Q Switch Laser Treatment','category'=>'skin','short'=>'Pigmentation & Tattoo Care','kind'=>'Non-surgical','image'=>'q-switch-laser-treatment.jpg','card'=>'Precision laser care for pigmentation, tanning, uneven tone and tattoo removal.'),
        array('slug'=>'iv-glutathione-treatment','title'=>'IV Glutathione Treatment','category'=>'skin','short'=>'Antioxidant Skin Support','kind'=>'Non-surgical','image'=>'iv-glutathione-treatment.jpg','card'=>'Doctor-led antioxidant support for a more even, radiant-looking complexion.'),
    );
}

function renewplus_sample_treatment($slug) {
    foreach (renewplus_treatment_samples() as $treatment) if ($treatment['slug'] === $slug) return $treatment;
    return null;
}

function renewplus_treatment_detail_url($slug) {
    $pages = get_pages(array('meta_key' => '_renewplus_service_sample_slug', 'meta_value' => sanitize_key($slug), 'number' => 1));
    if (empty($pages)) $pages = get_pages(array('meta_key' => '_wp_page_template', 'meta_value' => 'page-treatment-details.php', 'number' => 1));
    $base = !empty($pages) ? get_permalink($pages[0]->ID) : home_url('/treatment-details/');
    return add_query_arg('treatment', sanitize_key($slug), $base);
}

function renewplus_service_page_defaults($slug = 'prp-treatment') {
    $sample = renewplus_sample_treatment($slug) ?: renewplus_sample_treatment('prp-treatment');
    $image = renewplus_asset_url('treatments/' . $sample['image']);
    $facts = !empty($sample['facts']) ? $sample['facts'] : array(array('Type', $sample['kind']), array('Sessions', 'Personalised plan'), array('Downtime', 'Minimal'), array('Suitable for', 'Men & women'));
    $fact_lines = array(); foreach ($facts as $fact) $fact_lines[] = $fact[0] . ' | ' . $fact[1];
    $faqs = !empty($sample['faqs']) ? $sample['faqs'] : array(array('Is this treatment right for me?', 'Your specialist will recommend a treatment plan after your consultation.'));
    $faq_lines = array(); foreach ($faqs as $faq) $faq_lines[] = $faq[0] . ' | ' . $faq[1];
    return array(
        'sample_slug' => $sample['slug'], 'hero_eyebrow' => strtoupper($sample['kind'] . ' · ' . $sample['short']),
        'hero_title' => $sample['title'], 'hero_description' => $sample['tagline'] ?? $sample['card'], 'hero_image' => $image,
        'facts' => implode("\n", $fact_lines), 'overview' => $sample['overview'] ?? $sample['card'],
        'procedure' => $sample['procedure'] ?? 'Your specialist assesses your concerns, explains the plan and performs the procedure with comfort and safety in mind.',
        'candidates' => $sample['candidates'] ?? 'Your specialist will confirm whether this treatment is right for you.',
        'benefits' => implode("\n", $sample['benefits'] ?? array('A personalised treatment plan', 'Specialist-led care', 'Comfort-focused process')),
        'faqs' => implode("\n", $faq_lines),
    );
}

function renewplus_service_page_value($page_id, $key, $defaults) {
    $value = get_post_meta($page_id, '_renewplus_service_' . $key, true);
    return $value === '' ? ($defaults[$key] ?? '') : $value;
}

function renewplus_service_page_enabled($page_id, $section) {
    $value = get_post_meta($page_id, '_renewplus_service_show_' . $section, true);
    return $value === '' || $value === '1';
}

/* Treatments for the compare table and related cards: Renew Plus Core entries, falling back to the bundled samples. */
function renewplus_treatment_list($category) {
    $items = array();
    $posts = get_posts(array('post_type' => 'renewplus_treatment', 'post_status' => 'publish', 'numberposts' => -1, 'orderby' => array('menu_order' => 'ASC', 'date' => 'ASC'),
        'tax_query' => array(array('taxonomy' => 'renewplus_treatment_category', 'field' => 'slug', 'terms' => $category))));
    foreach ($posts as $p) {
        $items[] = array('slug' => $p->post_name, 'title' => $p->post_title, 'kind' => get_post_meta($p->ID, '_renewplus_category_label', true), 'short' => get_post_meta($p->ID, '_renewplus_subtitle', true),
            'card' => has_excerpt($p) ? get_the_excerpt($p) : wp_trim_words($p->post_content, 24), 'icon' => get_post_meta($p->ID, '_renewplus_icon_class', true) ?: 'sparkle',
            'image' => get_the_post_thumbnail_url($p, 'large') ?: '', 'url' => get_post_meta($p->ID, '_renewplus_detail_page_url', true) ?: get_permalink($p));
    }
    if ($items) return $items;
    foreach (renewplus_treatment_samples() as $t) if ($t['category'] === $category)
        $items[] = array('slug' => $t['slug'], 'title' => $t['title'], 'kind' => $t['kind'], 'short' => $t['short'], 'card' => $t['card'], 'icon' => 'sparkle', 'image' => renewplus_asset_url('treatments/' . $t['image']), 'url' => renewplus_treatment_detail_url($t['slug']));
    return $items;
}