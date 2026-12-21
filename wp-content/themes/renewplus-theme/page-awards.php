<?php
/* Template Name: Renew Plus Awards */
get_header(); get_template_part('template-parts/page/site-header'); get_template_part('template-parts/home/sprite');
$page_id = get_the_ID();
$split = function ($line) {
  $parts = array_map('trim', explode('|', $line, 2));
  return count($parts) === 2 ? $parts : array($line, '');
};
$count = count(get_posts(array('post_type' => 'renewplus_award', 'post_status' => 'publish', 'numberposts' => -1, 'fields' => 'ids')));
$eyebrow = get_post_meta(get_the_ID(), '_renewplus_listing_eyebrow', true) ?: 'ABOUT · AWARDS';
$copy = has_excerpt() ? get_the_excerpt() : 'Recognition for hair restoration and aesthetic care, built on results patients can see.';
$ico = function ($n) { return '<svg class="ico"><use href="#i-' . $n . '" /></svg>'; };
?>
<main class="page pg" data-theme="awards">
<section class="pg-hero">
  <div class="pg-hero-bg" style="background-image:url('<?php echo esc_url(renewplus_asset_url('clinics/clinic-chennai.jpg')); ?>')" role="presentation"></div>
  <div class="inner">
    <nav class="crumbs" aria-label="Breadcrumb"><a href="<?php echo esc_url(home_url('/')); ?>">Home</a><span>/</span><a href="<?php echo esc_url(home_url('/about/')); ?>">About</a><span>/</span>Awards</nav>
    <p class="eyebrow"><?php echo renewplus_rich($eyebrow); ?></p>
    <h1>Award-winning <em>excellence</em></h1>
    <p class="pg-hero-copy"><?php echo renewplus_rich($copy); ?></p>
  </div>
</section>
<section class="section pg-sec">
  <div class="inner">
<?php if (renewplus_awards_stats_enabled($page_id)): ?>
      <div class="ab-stats-grid aw-stats aw-stats--in reveal"><?php $stat_icons = array('award', 'users', 'pin', 'star'); for ($i = 1; $i <= 4; $i++):
          $stat = $split(renewplus_awards_stats_value($page_id, 'stat_' . $i)); $num = preg_match('/^(\d[\d,]*)(.*)$/', trim($stat[0]), $m) ? ' data-count="' . (int) str_replace(',', '', $m[1]) . '"' . ($m[2] !== '' ? ' data-suffix="' . esc_attr($m[2]) . '"' : '') : ''; ?>
              <div><i class="ico-wrap" aria-hidden="true"><?php if ($stat_icons[$i - 1] === 'star') : ?><svg class="ico" viewBox="0 0 24 24"><path d="m12 3 2.75 5.58 6.16.9-4.46 4.35 1.05 6.14L12 17.08 6.5 19.97l1.05-6.14L3.1 9.48l6.16-.9Z"/></svg><?php else : ?><svg class="ico"><use href="#i-<?php echo esc_attr($stat_icons[$i - 1]); ?>"/></svg><?php endif; ?></i><strong<?php echo $num; ?>><?php echo renewplus_rich($stat[0]); ?></strong><span><?php echo renewplus_rich($stat[1]); ?></span></div>
          <?php endfor; ?>
      </div>
  <?php endif; ?>
    <div class="center-heading reveal"><p class="eyebrow">ALL AWARDS</p><h2 class="h-md">Our awards &amp; recognition</h2></div>
    <?php while (have_posts()) : the_post(); the_content(); endwhile; ?>
  </div>
</section>
<section class="pg-cta">
  <div class="inner pg-cta-inner reveal">
    <div><h2>Experience award-winning care</h2><p>Meet our specialists and see why thousands of patients trust Renew Plus.</p></div>
    <div class="pg-cta-actions"><a class="btn btn-primary" href="<?php echo esc_url(home_url('/#contact')); ?>" data-book>Book Consultation <span>&rarr;</span></a><a class="btn btn-light" href="tel:+919080086365">Call +91 90800 86365</a></div>
  </div>
</section>
</main><?php get_footer();
