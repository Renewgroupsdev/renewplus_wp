<?php
/* Template Name: Renew Plus Treatment Details */
get_header();
get_template_part('template-parts/page/site-header');
get_template_part('template-parts/home/sprite');
// $page_id = get_the_ID();
// $requested = isset($_GET['treatment']) ? sanitize_key(wp_unslash($_GET['treatment'])) : '';
// $seed_slug = $requested ?: get_post_meta($page_id, '_renewplus_service_sample_slug', true);
// $defaults = renewplus_service_page_defaults($seed_slug ?: 'prp-treatment');
// $saved_slug = get_post_meta($page_id, '_renewplus_service_sample_slug', true);
// $use_query_seed = $requested && $requested !== $saved_slug;
// $clinic = $use_query_seed ? null : renewplus_current_clinic();
// $value = function ($key) use ($page_id, $defaults, $use_query_seed, $clinic) {
//     if ($use_query_seed) return $defaults[$key] ?? '';
//     if ($clinic) {
//         $c = renewplus_service_clinic_value($page_id, $clinic->ID, $key);
//         if ($c !== '') return $c;
//     }
//     return renewplus_service_page_value($page_id, $key, $defaults);
// };
// $clinic = renewplus_current_clinic();
// $value = function ($key) use ($page_id, $defaults, $clinic) {

//     // First priority: selected clinic's custom content.
//     if ($clinic) {
//         $c = renewplus_service_clinic_value(
//             $page_id,
//             $clinic->ID,
//             $key
//         );

//         if ($c !== '') {
//             return $c;
//         }
//     }

//     // Second priority: default treatment page content.
//     return renewplus_service_page_value(
//         $page_id,
//         $key,
//         $defaults
//     );
// };

$page_id = get_the_ID();

$saved_slug = get_post_meta(
    $page_id,
    '_renewplus_service_sample_slug',
    true
);

$defaults = renewplus_service_page_defaults(
    $saved_slug ?: 'prp-treatment'
);

$clinic = renewplus_current_clinic();

$value = function ($key) use (
    $page_id,
    $defaults,
    $clinic
) {

    // Clinic-specific content takes priority.
    if ($clinic) {

        $clinic_value = renewplus_service_clinic_value(
            $page_id,
            $clinic->ID,
            $key
        );

        if ($clinic_value !== '') {
            return $clinic_value;
        }
    }

    // Otherwise load the treatment page's default content.
    return renewplus_service_page_value(
        $page_id,
        $key,
        $defaults
    );
};

$enabled = function ($section) use ($page_id) {
    return renewplus_service_page_enabled($page_id, $section);
};
$sample = renewplus_sample_treatment($defaults['sample_slug']);
$lines = function ($text) {
    return array_values(array_filter(array_map('trim', preg_split('/\r\n|\r|\n/', (string) $text)), 'strlen'));
};
$facts = $lines($value('facts'));
$steps = $lines($value('procedure'));
$benefits = $lines($value('benefits'));
$faqs = $lines($value('faqs'));
$split = function ($line) {
    $parts = array_map('trim', explode('|', $line, 2));
    return count($parts) === 2 ? $parts : array($line, '');
};
$ico = function ($n) {
    return '<i class="ico-wrap"><svg class="ico"><use href="#i-' . esc_attr($n) . '"/></svg></i>';
};
$name = $value('hero_title');
$short = preg_replace('/ (Treatment|Therapy)$/', '', $name);
$category = $sample['category'];
$cat_label = $category === 'skin' ? 'Skin Care' : 'Hair Care';
/* per-clinic links: booking URL (empty = enquiry popup) and phone number */
$phone = trim($value('call_phone')) ?: (class_exists('RenewPlus_Core') ? RenewPlus_Core::contact_phone() : '+91 90800 86365');
$tel = 'tel:' . preg_replace('/[^\d+]/', '', $phone);
$book_custom = trim($value('book_url'));
$book = $book_custom ?: home_url('/#contact');
$book_attr = $book_custom ? '' : ' data-book';
$list = ($enabled('compare') || $enabled('related')) ? renewplus_treatment_list($category) : array();
$related = array_slice(array_values(array_filter($list, function ($i) use ($sample) {
    return $i['slug'] !== $sample['slug'];
})), 0, 4);
?>
<main class="page pg td-page" data-theme="<?php echo esc_attr($category); ?>">
    <?php if ($enabled('hero')) : ?><section class="pg-hero td-hero">
            <div class="td-hero-bg" style="background-image:url('<?php echo esc_url($value('hero_image')); ?>')" role="presentation"></div>
            <div class="inner td-hero-grid">
                <div>
                    <nav class="crumbs" aria-label="Breadcrumb"><a href="<?php echo esc_url(home_url('/')); ?>">Home</a><span>/</span><a href="<?php echo esc_url(home_url('/' . ($category === 'skin' ? 'skin-care' : 'hair-care') . '/')); ?>"><?php echo renewplus_rich($cat_label); ?></a><span>/</span><?php echo renewplus_rich($name); ?></nav><?php if ($clinic) : ?><p class="td-clinic">Showing details for our <strong><?php echo renewplus_rich(renewplus_clinic_city($clinic)); ?></strong> clinic &middot; <a href="<?php echo esc_url(home_url('/clinics/')); ?>">Change clinic</a> &middot; <a href="<?php echo esc_url(add_query_arg('clinic', 'all', home_url('/' . get_page_uri($page_id) . '/'))); ?>">View default</a></p><?php endif; ?><p class="eyebrow"><?php echo renewplus_rich($value('hero_eyebrow')); ?></p>
                    <h1><?php echo renewplus_rich($name); ?></h1>
                    <p class="pg-hero-copy"><?php echo renewplus_rich($value('hero_description')); ?></p>
                    <div class="td-actions"><a class="btn btn-primary" href="<?php echo esc_url($book); ?>"<?php echo $book_attr; ?>>Book Consultation <span>&rarr;</span></a><a class="btn btn-light" href="<?php echo esc_attr($tel); ?>">Call us</a></div>
                </div>
            </div>
        </section><?php endif; ?>
    <?php if ($enabled('facts') && $facts) : ?><section class="td-facts">
            <div class="inner td-facts-grid"><?php foreach ($facts as $fact) : $pair = $split($fact); ?><div class="reveal"><small><?php echo renewplus_rich($pair[0]); ?></small><strong><?php echo renewplus_rich($pair[1]); ?></strong></div><?php endforeach; ?></div>
        </section><?php endif; ?>
    <?php if ($enabled('overview')) : ?><section class="section pg-sec td-intro">
            <div class="inner td-intro-grid">
                <div class="reveal">
                    <p class="eyebrow"><?php echo renewplus_rich($value('overview_eyebrow') ?: 'OVERVIEW'); ?></p>
                    <h2 class="h-md"><?php echo renewplus_rich($value('overview_heading') ?: 'What is ' . $short . '?'); ?></h2>
                    <p><?php echo renewplus_rich($value('overview'), true); ?></p>
                    <p class="td-lead"><?php echo renewplus_rich($value('overview_note') ?: $value('hero_description'), true); ?></p><a class="btn btn-primary" href="<?php echo esc_url($book); ?>"<?php echo $book_attr; ?>>Book Consultation <span>&rarr;</span></a>
                </div>
                <figure class="td-photo reveal"><img src="<?php echo esc_url($value('hero_image')); ?>" alt="<?php echo esc_attr($name); ?> at Renew Plus" loading="lazy"></figure>
            </div>
        </section><?php endif; ?>
    <?php if ($enabled('procedure') && $steps) : ?><section class="section pg-alt td-proc">
            <div class="inner">
                <div class="center-heading reveal">
                    <p class="eyebrow"><?php echo renewplus_rich($value('procedure_eyebrow') ?: 'THE PROCEDURE'); ?></p>
                    <h2 class="h-md"><?php echo renewplus_rich($value('procedure_heading') ?: 'How ' . $short . ' works'); ?></h2><?php if ($value('procedure_description') !== '') : ?><p><?php echo renewplus_rich($value('procedure_description'), true); ?></p><?php endif; ?>
                </div>
                <ol class="td-steps"><?php foreach ($steps as $i => $step) : ?><li class="reveal"><b><?php echo renewplus_rich(sprintf('%02d', $i + 1)); ?></b>
                            <p><?php echo renewplus_rich($step); ?></p>
                        </li><?php endforeach; ?></ol>
            </div>
        </section><?php endif; ?>
    <?php if ($enabled('benefits')) : ?><section class="section pg-sec">
            <div class="inner td-two">
                <div class="reveal td-box">
                    <p class="eyebrow"><?php echo renewplus_rich($value('candidates_eyebrow') ?: 'WHO IS IT FOR'); ?></p>
                    <h2 class="h-md">Suitable candidates</h2>
                    <p><?php echo renewplus_rich($value('candidates'), true); ?></p>
                    <p class="td-note"><?php echo renewplus_rich($value('candidates_note') ?: 'Results vary from person to person. Your specialist will confirm the right plan after examining you.', true); ?></p>
                </div>
                <div class="reveal td-box">
                    <p class="eyebrow"><?php echo renewplus_rich($value('benefits_eyebrow') ?: 'WHY CHOOSE IT'); ?></p>
                    <h2 class="h-md">Key benefits</h2>
                    <ul class="td-benefits td-benefits--list"><?php foreach ($benefits as $benefit) : ?><li><?php echo $ico('check'); ?><span><?php echo renewplus_rich($benefit); ?></span></li><?php endforeach; ?></ul>
                </div>
            </div>
        </section><?php endif; ?>
    <?php if ($enabled('compare') && $list) : ?><section class="section pg-alt td-compare">
            <div class="inner">
                <div class="center-heading reveal">
                    <p class="eyebrow"><?php echo renewplus_rich($value('compare_eyebrow') ?: 'COMPARE OPTIONS'); ?></p>
                    <h2 class="h-md"><?php echo renewplus_rich($value('compare_title') ?: $cat_label . ' treatments at a glance'); ?></h2>
                    <p><?php echo renewplus_rich($value('compare_description') ?: 'See how ' . $short . ' fits alongside our other options.', true); ?></p>
                </div>
                <div class="td-table-wrap reveal">
                    <table class="td-table">
                        <thead>
                            <tr>
                                <th>Treatment</th>
                                <th>Type</th>
                                <th>Focus</th>
                                <th></th>
                            </tr>
                        </thead>
                        <tbody><?php foreach ($list as $item) : $current = $item['slug'] === $sample['slug']; ?><tr<?php echo $current ? ' class="is-current"' : ''; ?>>
                                    <td><strong><?php echo renewplus_rich($item['title']); ?></strong></td>
                                    <td><?php echo renewplus_rich($item['kind']); ?></td>
                                    <td><?php echo renewplus_rich($item['short']); ?></td>
                                    <td><?php echo $current ? 'You are here' : '<a class="text-link" href="' . esc_url($item['url']) . '">View <span>&rarr;</span></a>'; ?></td>
                                    </tr><?php endforeach; ?></tbody>
                    </table>
                </div>
            </div>
        </section><?php endif; ?>
    <?php if ($enabled('faqs') && $faqs) : ?><section class="section pg-sec">
            <div class="inner td-faq-wrap">
                <div class="center-heading reveal">
                    <p class="eyebrow"><?php echo renewplus_rich($value('faqs_eyebrow') ?: 'QUESTIONS'); ?></p>
                    <h2 class="h-md">Frequently asked</h2>
                </div>
                <div class="faq reveal"><?php foreach ($faqs as $i => $faq) : $pair = $split($faq); ?><details<?php echo $i === 0 ? ' open' : ''; ?>>
                            <summary><?php echo renewplus_rich($pair[0]); ?></summary>
                            <p><?php echo renewplus_rich($pair[1]); ?></p>
                            </details><?php endforeach; ?></div>
            </div>
        </section><?php endif; ?>
    <?php if ($enabled('related') && $related) : ?><section class="section pg-alt">
            <div class="inner">
                <div class="center-heading reveal">
                    <p class="eyebrow"><?php echo renewplus_rich($value('related_eyebrow') ?: 'MORE ' . strtoupper($cat_label)); ?></p>
                    <h2 class="h-md"><?php echo renewplus_rich($value('related_title') ?: 'Related treatments'); ?></h2>
                </div>
                <div class="tr-grid tr-grid--sm"><?php foreach ($related as $item) : ?><article class="tr-card reveal"><a class="tr-photo" href="<?php echo esc_url($item['url']); ?>" tabindex="-1" aria-hidden="true"><?php if ($item['image']) : ?><img src="<?php echo esc_url($item['image']); ?>" alt="" loading="lazy"><?php endif; ?><span class="tr-tag"><?php echo renewplus_rich($item['kind']); ?></span></a>
                            <div class="tr-body"><?php echo $ico($item['icon']); ?><h3><a href="<?php echo esc_url($item['url']); ?>"><?php echo renewplus_rich($item['title']); ?></a></h3><small><?php echo renewplus_rich($item['short']); ?></small>
                                <p><?php echo renewplus_rich($item['card']); ?></p><a class="text-link" href="<?php echo esc_url($item['url']); ?>">View treatment <span>&rarr;</span></a>
                            </div>
                        </article><?php endforeach; ?></div>
            </div>
        </section><?php endif; ?>
    <?php renewplus_cta_band($page_id, array('book' => $book_custom, 'phone' => trim($value('call_phone')))); ?>
</main><?php get_footer();
