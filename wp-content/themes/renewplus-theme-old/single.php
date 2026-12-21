<?php
get_header(); get_template_part('template-parts/page/site-header');
$phone = class_exists('RenewPlus_Core') ? RenewPlus_Core::contact_phone() : '+91 90800 86365';
while (have_posts()) : the_post();
    $cats = get_the_category();
    $cat = $cats ? $cats[0] : null;
    $hero = has_post_thumbnail() ? get_the_post_thumbnail_url(get_the_ID(), 'full') : renewplus_asset_url('treatments/prp.jpg'); ?>
<main class="page pg" data-theme="blogs">
<section class="pg-hero">
  <div class="pg-hero-bg" style="background-image:url('<?php echo esc_url($hero); ?>')" role="presentation"></div>
  <div class="inner">
    <nav class="crumbs" aria-label="Breadcrumb"><a href="<?php echo esc_url(home_url('/')); ?>">Home</a><span>/</span><a href="<?php echo esc_url(home_url('/blogs/')); ?>">Blogs</a><?php if ($cat) : ?><span>/</span><a href="<?php echo esc_url(home_url('/blogs/#' . $cat->slug)); ?>"><?php echo esc_html($cat->name); ?></a><?php endif; ?></nav>
    <p class="eyebrow"><?php echo esc_html($cat ? strtoupper($cat->name) : 'THE RENEW PLUS JOURNAL'); ?> &middot; <?php echo esc_html(get_the_date()); ?></p>
    <h1><?php the_title(); ?></h1>
  </div>
</section>
<section class="section pg-sec"><div class="inner" style="max-width:820px"><article <?php post_class('entry-content'); ?>><?php the_content(); ?></article></div></section>
<section class="pg-cta">
  <div class="inner pg-cta-inner reveal">
    <div><h2>Ready to start your renewal?</h2><p>Book a consultation and our specialists will build a plan around your hair, your skin and your goals.</p></div>
    <div class="pg-cta-actions"><a class="btn btn-primary" href="<?php echo esc_url(home_url('/#contact')); ?>" data-book>Book Consultation <span>&rarr;</span></a><a class="btn btn-light" href="tel:<?php echo esc_attr(preg_replace('/[^\d+]/', '', $phone)); ?>">Call <?php echo esc_html($phone); ?></a></div>
  </div>
</section>
</main>
<?php endwhile; get_footer();
