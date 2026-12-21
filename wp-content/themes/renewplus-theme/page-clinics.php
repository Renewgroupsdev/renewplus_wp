<?php
/* Template Name: Renew Plus Clinics */
get_header();
get_template_part('template-parts/page/site-header');
get_template_part('template-parts/home/sprite');
$live = get_posts(array('post_type' => 'renewplus_clinic', 'post_status' => 'publish', 'numberposts' => -1, 'fields' => 'ids'));
$live = array_filter($live, function ($id) {
  return get_post_meta($id, '_renewplus_coming_soon_yes_or_empty', true) === ''; });
$states = array_unique(array_filter(array_map(function ($id) {
  return get_post_meta($id, '_renewplus_state', true); }, $live)));
$eyebrow = get_post_meta(get_the_ID(), '_renewplus_listing_eyebrow', true) ?: 'OUR CLINIC LOCATIONS';
$copy = has_excerpt() ? get_the_excerpt() : 'Find a Renew+ clinic near you and experience advanced hair & skin treatments with our expert specialists.';
$ico = function ($n) {
  return '<svg class="ico"><use href="#i-' . $n . '" /></svg>'; };
?>
<main class="page pg" data-theme="clinics">
  <section class="lc-hero">
    <div class="lc-hero-bg" role="presentation"></div>
    <div class="lc-hero-in">
      <nav class="crumbs" aria-label="Breadcrumb"><a
          href="<?php echo esc_url(home_url('/')); ?>">Home</a><span>/</span>Locations</nav>
      <p class="eyebrow"><?php echo renewplus_rich($eyebrow); ?></p>
      <h1>Expert Care, <em>Closer to You</em></h1>
      <p class="lc-hero-copy"><?php echo renewplus_rich($copy); ?></p>
      <ul class="lc-feats">
        <li><i><?php echo $ico('pin'); ?></i>Modern Clinics</li>
        <li><i><?php echo $ico('users'); ?></i>Expert Specialists</li>
        <li><i><?php echo $ico('check'); ?></i>Trusted Across Tamil Nadu &amp; Neighbouring States</li>
      </ul>
    </div>
    <p class="lc-badge" aria-hidden="true">Same Expertise<br>More Locations</p>
    <div class="lc-stats">
      <?php //if (get_post_meta(get_the_ID(), '_renewplus_hide_location_count', true) !== '1'): ?>
      <div><i><?php echo $ico('pin'); ?></i><b
          data-count="<?php echo count($live); ?>"><?php echo count($live); ?></b><span>Locations</span></div>
      <?php //endif; ?>
      <div><i><?php echo $ico('award'); ?></i><b
          data-count="<?php echo count($states); ?>"><?php echo count($states); ?></b><span>States</span></div>
      <div><i><?php echo $ico('users'); ?></i><b data-count="25" data-suffix="K+">25K+</b><span>Happy Clients</span>
      </div>
      <div><i><?php echo $ico('tech'); ?></i><b>Advanced</b><span>Technology</span></div>
    </div>
  </section>
  <section class="lc-wrap">
    <?php while (have_posts()):
      the_post();
      the_content(); endwhile; ?>
  </section>
</main>
<?php get_footer();
