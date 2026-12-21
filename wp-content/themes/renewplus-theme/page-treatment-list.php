<?php
/* Template Name: Renew Plus Treatment List */
get_header();
get_template_part('template-parts/page/site-header');
$category = sanitize_key(get_post_meta(get_the_ID(), '_renewplus_treatment_category', true));
if (!in_array($category, array('hair', 'skin'), true)) $category = strpos(sanitize_title(get_the_title()), 'skin') !== false ? 'skin' : 'hair';
$label = $category === 'skin' ? 'Skin Care' : 'Hair Care';
$samples = array_values(array_filter(renewplus_treatment_samples(), function ($item) use ($category) {
    return $item['category'] === $category;
}));
?>
<main class="page pg" data-theme="<?php echo esc_attr($category); ?>">
    <section class="pg-hero">
        <div class="pg-hero-bg" style="background-image:url('<?php echo esc_url(renewplus_asset_url('treatments/' . ($category === 'skin' ? 'skin-rejuvenation.jpg' : 'hair-transplant.jpg'))); ?>')"></div>
        <div class="inner">
            <nav class="crumbs"><a href="<?php echo esc_url(home_url('/')); ?>">Home</a><span>/</span><?php echo renewplus_rich($label); ?></nav>
            <p class="eyebrow"><?php echo renewplus_rich(strtoupper($label)); ?> &amp; RESTORATION</p>
            <h1><?php echo $category === 'skin' ? 'Skin treatments, <em>tailored to you</em>' : 'Hair treatments, <em>for every stage</em> of hair loss'; ?></h1>
            <p class="pg-hero-copy">Personalised, specialist-led care built around your concerns, goals and lifestyle.</p>
        </div>
    </section>
    <section class="section pg-sec">
        <div class="inner">
            <div class="center-heading reveal">
                <p class="eyebrow">OUR <?php echo renewplus_rich(strtoupper($label)); ?> TREATMENTS</p>
                <h2 class="h-md"><?php echo renewplus_rich(count(get_posts(array('post_type' => 'renewplus_treatment', 'post_status' => 'publish', 'numberposts' => -1, 'fields' => 'ids', 'tax_query' => array(array('taxonomy' => 'renewplus_treatment_category', 'field' => 'slug', 'terms' => $category)))))); ?> ways to renew your confidence</h2>
                <p>Treatments are managed under Renew Plus Core &rarr; Treatments.</p>
            </div><?php $body = trim(get_post_field('post_content', get_the_ID()));
                    echo do_shortcode($body !== '' ? $body : '[renewplus_treatments category="' . $category . '" limit="24"]'); ?>
        </div>
    </section>
    <?php renewplus_cta_band(get_the_ID()); ?>
</main><?php get_footer();
