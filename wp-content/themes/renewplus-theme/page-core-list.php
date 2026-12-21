<?php
/* Template Name: Renew Plus Core Listing */
get_header();
get_template_part('template-parts/page/site-header');
$eyebrow = get_post_meta(get_the_ID(), '_renewplus_listing_eyebrow', true);
?>
<main class="page pg" data-theme="hair">
    <section class="pg-hero">
        <div class="pg-hero-bg"
            style="background-image:url('<?php echo esc_url(renewplus_asset_url('treatments/hair-transplant.jpg')); ?>')">
        </div>
        <div class="inner">
            <nav class="crumbs"><a
                    href="<?php echo esc_url(home_url('/')); ?>">Home</a><span>/</span><?php echo renewplus_rich(get_the_title()); ?>
            </nav><?php if ($eyebrow): ?>
                <p class="eyebrow"><?php echo renewplus_rich($eyebrow); ?></p><?php endif; ?>
            <h1><?php echo renewplus_rich(get_the_title()); ?></h1><?php if (has_excerpt()): ?>
                <p class="pg-hero-copy"><?php echo renewplus_rich(get_the_excerpt()); ?></p><?php endif; ?>
        </div>
    </section>
    <section class="section pg-sec">
        <div class="inner"><?php while (have_posts()):
            the_post();
            the_content(); endwhile; ?></div>
    </section>
    <section class="pg-cta" id="consultation">
        <div class="inner pg-cta-inner">
            <div>
                <h2>Ready to start your renewal?</h2>
                <p>Book a consultation and our specialists will build a plan around you.</p>
            </div>
            <div class="pg-cta-actions"><a class="btn btn-light" href="tel:+919080086365">Call +91 90800 86365</a></div>
        </div>
    </section>
</main>
<?php get_footer();
