<?php
/* Template Name: Renew Plus Blogs */
get_header(); get_template_part('template-parts/page/site-header');
$eyebrow = get_post_meta(get_the_ID(), '_renewplus_listing_eyebrow', true) ?: 'THE RENEW PLUS JOURNAL';
$copy = has_excerpt() ? get_the_excerpt() : 'Expert advice on hair loss, skin concerns and the treatments that help.';
$phone = class_exists('RenewPlus_Core') ? RenewPlus_Core::contact_phone() : '+91 90800 86365';
$fallback = array('Hair Care' => 'treatments/gfc.jpg', 'Skin Care' => 'treatments/skin-rejuvenation.jpg');
$cats = array_filter(get_categories(array('hide_empty' => true, 'orderby' => 'term_order name', 'exclude' => array((int) get_option('default_category')))), function ($c) { return $c->count > 0; });
$total = $cats ? (int) (new WP_Query(array('post_type' => 'post', 'category__in' => wp_list_pluck($cats, 'term_id'), 'posts_per_page' => 1, 'fields' => 'ids', 'ignore_sticky_posts' => true)))->found_posts : 0;
?>
<main class="page pg" data-theme="blogs">
<section class="pg-hero">
  <div class="pg-hero-bg" style="background-image:url('<?php echo esc_url(renewplus_asset_url('treatments/prp.jpg')); ?>')" role="presentation"></div>
  <div class="inner">
    <nav class="crumbs" aria-label="Breadcrumb"><a href="<?php echo esc_url(home_url('/')); ?>">Home</a><span>/</span>Blogs</nav>
    <p class="eyebrow"><?php echo renewplus_rich($eyebrow); ?></p>
    <h1>Hair &amp; skin care <em>blogs</em></h1>
    <p class="pg-hero-copy"><?php echo renewplus_rich($copy); ?></p>
  </div>
</section>
<section class="section pg-sec bl-page">
  <div class="inner">
    <?php if ($cats) : ?>
    <div class="gl-filters bl-filters" role="tablist" aria-label="Filter blogs by category">
      <button type="button" role="tab" class="gl-btn is-active" data-filter="All" aria-selected="true">All (<?php echo (int) $total; ?>)</button>
      <?php foreach ($cats as $c) : ?>
      <button type="button" role="tab" class="gl-btn" data-filter="<?php echo esc_attr($c->name); ?>" data-slug="<?php echo esc_attr($c->slug); ?>" aria-selected="false"><?php echo renewplus_rich($c->name); ?> (<?php echo (int) $c->count; ?>)</button>
      <?php endforeach; ?>
    </div>
    <?php foreach ($cats as $c) :
        $q = new WP_Query(array('post_type' => 'post', 'cat' => $c->term_id, 'posts_per_page' => -1, 'ignore_sticky_posts' => true));
        if (!$q->have_posts()) continue; ?>
    <section class="bl-cat" id="<?php echo esc_attr($c->slug); ?>" data-cat="<?php echo esc_attr($c->name); ?>" data-theme="blue">
      <header class="bl-cat-head reveal">
        <p class="eyebrow">CATEGORY</p>
        <h2 class="h-md"><?php echo renewplus_rich($c->name); ?></h2>
        <?php if ($c->description) : ?><p class="section-lead"><?php echo renewplus_rich($c->description); ?></p><?php endif; ?>
        <span class="bl-count"><?php echo (int) $q->found_posts; ?> article<?php echo $q->found_posts === 1 ? '' : 's'; ?></span>
      </header>
      <div class="bp-list">
      <?php while ($q->have_posts()) : $q->the_post();
          $ext = get_post_meta(get_the_ID(), '_renewplus_blog_url', true);
          $url = $ext ?: get_permalink();
          $attr = $ext ? ' target="_blank" rel="noopener"' : '';
          $img = has_post_thumbnail() ? get_the_post_thumbnail_url(get_the_ID(), 'large') : renewplus_asset_url($fallback[$c->name] ?? 'treatments/prp.jpg'); ?>
      <article class="bp reveal">
        <figure class="bp-media">
          <span class="bp-deco bp-deco-a"></span><span class="bp-deco bp-deco-b"></span>
          <a class="bp-img" href="<?php echo esc_url($url); ?>"<?php echo $attr; ?> tabindex="-1" aria-hidden="true"><img src="<?php echo esc_url($img); ?>" alt="" loading="lazy"><span class="tr-tag"><?php echo renewplus_rich($c->name); ?></span></a>
        </figure>
        <div class="bp-copy">
          <div class="bp-banner">
            <span class="bp-kicker"><?php echo renewplus_rich($c->name); ?></span>
            <h3 class="bp-title"><a href="<?php echo esc_url($url); ?>"<?php echo $attr; ?>><?php the_title(); ?></a></h3>
          </div>
          <p><?php echo renewplus_rich(wp_trim_words(get_the_excerpt(), 32)); ?></p>
          <a class="btn btn-primary bp-btn" href="<?php echo esc_url($url); ?>"<?php echo $attr; ?>>Read article <span>&rarr;</span></a>
        </div>
      </article>
      <?php endwhile; wp_reset_postdata(); ?>
      </div>
    </section>
    <?php endforeach; else : ?>
    <p style="text-align:center">No blog posts have been published yet.</p>
    <?php endif; ?>
  </div>
</section>
<section class="pg-cta">
  <div class="inner pg-cta-inner reveal">
    <div><h2>Ready to start your renewal?</h2><p>Book a consultation and our specialists will build a plan around your hair, your skin and your goals.</p></div>
    <div class="pg-cta-actions"><a class="btn btn-primary" href="<?php echo esc_url(home_url('/#contact')); ?>" data-book>Book Consultation <span>&rarr;</span></a><a class="btn btn-light" href="tel:<?php echo esc_attr(preg_replace('/[^\d+]/', '', $phone)); ?>">Call <?php echo renewplus_rich($phone); ?></a></div>
  </div>
</section>
</main><?php get_footer();
