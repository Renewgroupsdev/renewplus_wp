<?php
/* Template Name: Renew Plus Gallery */
get_header(); get_template_part('template-parts/page/site-header');
$eyebrow = get_post_meta(get_the_ID(), '_renewplus_listing_eyebrow', true) ?: 'RESULTS & CLINICAL EXAMPLES';
$copy = has_excerpt() ? get_the_excerpt() : 'Real results and the advanced technology behind them. Choose a category to filter.';
$phone = class_exists('RenewPlus_Core') ? RenewPlus_Core::contact_phone() : '+91 90800 86365';
?>
<main class="page pg" data-theme="gallery">
<section class="pg-hero">
  <div class="pg-hero-bg" style="background-image:url('<?php echo esc_url(renewplus_asset_url('results/result-hair.webp')); ?>')" role="presentation"></div>
  <div class="inner">
    <nav class="crumbs" aria-label="Breadcrumb"><a href="<?php echo esc_url(home_url('/')); ?>">Home</a><span>/</span>Gallery</nav>
    <p class="eyebrow"><?php echo renewplus_rich($eyebrow); ?></p>
    <h1>Our <em>gallery</em></h1>
    <p class="pg-hero-copy"><?php echo renewplus_rich($copy); ?></p>
  </div>
</section>
<section class="section pg-sec"><div class="inner"><?php while (have_posts()) : the_post(); the_content(); endwhile; ?></div></section>
<section class="pg-cta">
  <div class="inner pg-cta-inner reveal">
    <div><h2>Want results like these?</h2><p>Book a consultation to see what is possible for you.</p></div>
    <div class="pg-cta-actions"><a class="btn btn-primary" href="<?php echo esc_url(home_url('/#contact')); ?>" data-book>Book Consultation <span>&rarr;</span></a><a class="btn btn-light" href="tel:<?php echo esc_attr(preg_replace('/[^\d+]/', '', $phone)); ?>">Call <?php echo renewplus_rich($phone); ?></a></div>
  </div>
</section>
</main><?php get_footer();
