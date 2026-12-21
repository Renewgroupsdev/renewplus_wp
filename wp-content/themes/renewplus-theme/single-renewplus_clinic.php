<?php
/* Single clinic page: /clinic/{slug}/ — hero, quick facts, overview, map + contact, treatments, nearby clinics, CTA.
   Text and section visibility are edited per clinic in the "Clinic Page Content" box (inc/clinic-page.php). */
get_header(); get_template_part('template-parts/page/site-header'); get_template_part('template-parts/home/sprite');
the_post();
$id = get_the_ID();
$has_core = class_exists('RenewPlus_Core') && method_exists('RenewPlus_Core', 'clinic_data');
$d = $has_core ? RenewPlus_Core::clinic_data($id) : array('id' => $id, 'url' => get_permalink(), 'slug' => get_post_field('post_name', $id), 'city' => get_the_title(), 'state' => '', 'area' => '', 'addr' => '', 'phone' => '+91 90800 86365', 'hours' => '9:00 AM – 8:00 PM', 'lat' => 0, 'lng' => 0, 'soon' => false, 'popular' => false, 'img' => get_the_post_thumbnail_url($id, 'large'), 'icon' => false, 'map' => '');
$on = function ($section) use ($id) { return renewplus_clinic_section_on($id, $section); };
/* field value; coming-soon clinics get their own default while the field is left empty */
$v = function ($key, $soon_default = null) use ($id, $d) {
  if ($d['soon'] && $soon_default !== null && get_post_meta($id, '_rp_clinic_' . $key, true) === '')
    return $soon_default;
  return renewplus_clinic_value($id, $key, $d);
};
$email = $has_core ? RenewPlus_Core::contact_email() : '';
$tel = 'tel:' . preg_replace('/[^\d+]/', '', $d['phone']);
$book = home_url('/#contact');
$place = $d['area'] ? $d['area'] . ', ' . $d['city'] : $d['city'];
$featured = ($d['img'] && !$d['icon']) ? $d['img'] : renewplus_asset_url('clinics/clinic-chennai.jpg');
$hero_img = $v('hero_image') ?: (($d['img'] && !$d['icon'] && has_post_thumbnail($id)) ? get_the_post_thumbnail_url($id, 'full') : $featured);
$intro_img = $v('intro_image') ?: $featured;
$ico = function ($n) { return '<i class="ico-wrap"><svg class="ico"><use href="#i-' . esc_attr($n) . '"/></svg></i>'; };
$lines = function ($text) { return array_values(array_filter(array_map('trim', preg_split('/\r\n|\r|\n/', (string) $text)), 'strlen')); };

$intro_saved = trim((string) get_post_meta($id, '_rp_clinic_intro_text', true));
$content = trim(get_the_content());
if ($intro_saved !== '')
  $intro_html = wpautop(esc_html($v('intro_text')));
elseif ($content !== '')
  $intro_html = apply_filters('the_content', $content);
else
  $intro_html = '<p>' . esc_html($v('intro_text', 'Our ' . $d['city'] . ' clinic is opening soon, bringing Renew+ doctor-led hair and skin care closer to you. Call us to register your interest and be the first to book a consultation.')) . '</p>';

/* treatments: ticked ones, else the first 4 hair + 4 skin */
$groups = renewplus_clinic_treatments($id);
if (!array_filter($groups) && function_exists('renewplus_treatment_list'))
  $groups = array('Hair Care' => array_slice(renewplus_treatment_list('hair'), 0, 4), 'Skin Care' => array_slice(renewplus_treatment_list('skin'), 0, 4));

/* nearest other live clinics (straight-line distance) */
$nearby = array();
if ($has_core && $on('Nearby clinics')) {
  foreach (get_posts(array('post_type' => 'renewplus_clinic', 'post_status' => 'publish', 'numberposts' => 60, 'exclude' => array($id))) as $p) {
    $o = RenewPlus_Core::clinic_data($p->ID);
    if ($o['soon']) continue;
    $o['km'] = ($d['lat'] && $o['lat']) ? 6371 * 2 * asin(sqrt(pow(sin(deg2rad($o['lat'] - $d['lat']) / 2), 2) + cos(deg2rad($d['lat'])) * cos(deg2rad($o['lat'])) * pow(sin(deg2rad($o['lng'] - $d['lng']) / 2), 2))) : 99999;
    $nearby[] = $o;
  }
  usort($nearby, function ($a, $b) { return $a['km'] <=> $b['km']; });
  $nearby = array_slice($nearby, 0, max(1, min(6, (int) $v('near_count'))));
}
?>
<main class="page pg td-page cl-page" data-theme="clinics">
  <?php if ($on('Hero')) : ?>
  <section class="pg-hero td-hero cl-hero">
    <div class="td-hero-bg" style="background-image:url('<?php echo esc_url($hero_img); ?>')" role="presentation"></div>
    <div class="inner td-hero-grid"><div>
      <nav class="crumbs" aria-label="Breadcrumb"><a href="<?php echo esc_url(home_url('/')); ?>">Home</a><span>/</span><a href="<?php echo esc_url(home_url('/clinics/')); ?>">Locations</a><span>/</span><?php echo renewplus_rich($d['city']); ?></nav>
      <p class="eyebrow"><?php echo renewplus_rich($v('hero_eyebrow', 'COMING SOON')); ?></p>
      <h1><?php echo renewplus_rich($v('hero_title')); ?></h1>
      <p class="pg-hero-copy"><?php echo renewplus_rich($v('hero_text', 'Expert hair & skin care is coming to ' . $d['city'] . '.')); ?></p>
      <div class="td-actions">
        <a class="btn btn-primary" href="<?php echo esc_url($book); ?>" data-book>Book Consultation <span>&rarr;</span></a>
        <?php if ($d['map'] && !$d['soon']) : ?><a class="btn btn-light" href="<?php echo esc_url($d['map']); ?>" target="_blank" rel="noopener">Get Directions</a><?php endif; ?>
      </div>
    </div></div>
  </section>
  <?php endif; ?>

  <?php if ($on('Facts strip')) : ?>
  <section class="td-facts"><div class="inner td-facts-grid">
    <div class="reveal"><small>Location</small><strong><?php echo renewplus_rich($place); ?></strong></div>
    <div class="reveal"><small>Opening Hours</small><strong><?php echo renewplus_rich($d['soon'] ? 'Opening soon' : $d['hours']); ?></strong></div>
    <div class="reveal"><small>Call Us</small><strong><a href="<?php echo esc_attr($tel); ?>"><?php echo renewplus_rich($d['phone']); ?></a></strong></div>
    <div class="reveal"><small>State</small><strong><?php echo renewplus_rich($d['state'] ?: 'India'); ?></strong></div>
  </div></section>
  <?php endif; ?>

  <?php if ($on('Welcome')) : $points = $lines($v('intro_points')); ?>
  <section class="section pg-sec td-intro"><div class="inner td-intro-grid">
    <div class="reveal">
      <p class="eyebrow"><?php echo renewplus_rich($v('intro_eyebrow')); ?></p>
      <h2 class="h-md"><?php echo renewplus_rich($v('intro_heading')); ?></h2>
      <?php echo $intro_html; ?>
      <?php if ($points) : ?><ul class="td-benefits td-benefits--list cl-points"><?php foreach ($points as $pt) : ?><li><?php echo $ico('check'); ?><span><?php echo renewplus_rich($pt); ?></span></li><?php endforeach; ?></ul><?php endif; ?>
      <a class="btn btn-primary" href="<?php echo esc_url($book); ?>" data-book><?php echo renewplus_rich($v('intro_button')); ?> <span>&rarr;</span></a>
    </div>
    <figure class="td-photo reveal"><img src="<?php echo esc_url($intro_img); ?>" alt="Renew Plus clinic in <?php echo esc_attr($d['city']); ?>" loading="lazy"></figure>
  </div></section>
  <?php endif; ?>

  <?php if ($on('Visit us')) : $note = $v('visit_note'); ?>
  <section class="section pg-alt cl-visit" id="visit"><div class="inner">
    <div class="center-heading reveal"><p class="eyebrow"><?php echo renewplus_rich($v('visit_eyebrow')); ?></p><h2 class="h-md"><?php echo renewplus_rich($v('visit_heading')); ?></h2></div>
    <div class="cl-visit-grid<?php echo ($d['lat'] || $d['lng']) ? '' : ' cl-visit-grid--solo'; ?>">
      <?php if ($d['lat'] || $d['lng']) : ?>
        <div class="cl-map reveal" id="clMap" role="region" aria-label="Map showing the <?php echo esc_attr($d['city']); ?> clinic" data-lat="<?php echo esc_attr($d['lat']); ?>" data-lng="<?php echo esc_attr($d['lng']); ?>" data-name="<?php echo esc_attr($d['city']); ?>"></div>
      <?php endif; ?>
      <div class="cl-info reveal">
        <h3>Renew+ <?php echo renewplus_rich($d['city']); ?></h3>
        <ul>
          <li><?php echo $ico('pin'); ?><div><b>Address</b><span><?php echo renewplus_rich($d['addr'] ?: $place); ?></span></div></li>
          <li><?php echo $ico('plan'); ?><div><b>Opening Hours</b><span><?php echo renewplus_rich($d['soon'] ? 'Opening soon' : $v('visit_hours')); ?></span></div></li>
          <li><?php echo $ico('support'); ?><div><b>Phone</b><span><a href="<?php echo esc_attr($tel); ?>"><?php echo renewplus_rich($d['phone']); ?></a></span></div></li>
          <?php if ($email) : ?><li><?php echo $ico('chat'); ?><div><b>Email</b><span><a href="mailto:<?php echo esc_attr($email); ?>"><?php echo renewplus_rich($email); ?></a></span></div></li><?php endif; ?>
          <?php if ($note) : ?><li><?php echo $ico('building'); ?><div><b>Good to know</b><span><?php echo renewplus_rich($note, true); ?></span></div></li><?php endif; ?>
        </ul>
        <div class="cl-info-actions">
          <?php if ($d['map'] && !$d['soon']) : ?><a class="btn btn-primary" href="<?php echo esc_url($d['map']); ?>" target="_blank" rel="noopener">Get Directions <span>&rarr;</span></a><?php endif; ?>
          <a class="btn btn-light" href="<?php echo esc_attr($tel); ?>">Call Clinic</a>
        </div>
      </div>
    </div>
  </div></section>
  <?php endif; ?>

  <?php if ($on('Treatments') && array_filter($groups)) : ?>
  <section class="section pg-sec cl-treat"><div class="inner">
    <div class="center-heading reveal"><p class="eyebrow"><?php echo renewplus_rich($v('treat_eyebrow')); ?></p><h2 class="h-md"><?php echo renewplus_rich($v('treat_heading')); ?></h2></div>
    <?php foreach ($groups as $label => $items) : if (!$items) continue; ?>
      <h3 class="cl-sub reveal"><?php echo renewplus_rich($label); ?></h3>
      <div class="tr-grid tr-grid--sm"><?php foreach ($items as $item) : ?>
        <article class="tr-card reveal"><a class="tr-photo" href="<?php echo esc_url($item['url']); ?>" tabindex="-1" aria-hidden="true"><?php if ($item['image']) : ?><img src="<?php echo esc_url($item['image']); ?>" alt="" loading="lazy"><?php endif; ?><?php if ($item['kind']) : ?><span class="tr-tag"><?php echo renewplus_rich($item['kind']); ?></span><?php endif; ?></a>
          <div class="tr-body"><?php echo $ico($item['icon']); ?><h3><a href="<?php echo esc_url($item['url']); ?>"><?php echo renewplus_rich($item['title']); ?></a></h3><small><?php echo renewplus_rich($item['short']); ?></small><p><?php echo renewplus_rich($item['card']); ?></p><a class="text-link" href="<?php echo esc_url($item['url']); ?>">View treatment <span>&rarr;</span></a></div>
        </article>
      <?php endforeach; ?></div>
    <?php endforeach; ?>
  </div></section>
  <?php endif; ?>

  <?php $cl_links = function_exists('renewplus_clinic_treatment_links') ? renewplus_clinic_treatment_links($id) : array(); if ($cl_links) : ?>
  <section class="section pg-sec cl-treat-links"><div class="inner">
    <div class="center-heading reveal"><p class="eyebrow">TREATMENTS IN <?php echo esc_html(strtoupper($d['city'])); ?></p><h2 class="h-md">All treatments at Renew+ <?php echo esc_html($d['city']); ?></h2></div>
    <ul class="cl-links"><?php foreach ($cl_links as $l) : ?><li><a href="<?php echo esc_url($l['url']); ?>"><?php echo esc_html($l['title']); ?> in <?php echo esc_html($d['city']); ?></a></li><?php endforeach; ?></ul>
  </div></section>
  <?php endif; ?>

  <?php if ($nearby) : ?>
  <section class="section pg-alt cl-near"><div class="inner">
    <div class="center-heading reveal"><p class="eyebrow"><?php echo renewplus_rich($v('near_eyebrow')); ?></p><h2 class="h-md"><?php echo renewplus_rich($v('near_heading')); ?></h2></div>
    <div class="cl-near-grid"><?php foreach ($nearby as $o) : $img = ($o['img'] && !$o['icon']) ? $o['img'] : ''; ?>
      <a class="cl-near-card reveal" href="<?php echo esc_url($o['url']); ?>">
        <span class="cl-near-photo"><?php if ($img) : ?><img src="<?php echo esc_url($img); ?>" alt="" loading="lazy"><?php endif; ?></span>
        <span class="cl-near-body"><b><?php echo renewplus_rich($o['city']); ?></b><small><?php echo renewplus_rich($o['area'] ? $o['area'] . ', ' . $o['state'] : $o['state']); ?></small>
          <?php if ($o['km'] < 99999) : ?><em><?php echo renewplus_rich(number_format_i18n($o['km'])); ?> km away</em><?php endif; ?>
          <span class="text-link">View clinic <span>&rarr;</span></span></span>
      </a>
    <?php endforeach; ?></div>
    <p class="cl-all reveal"><a class="btn btn-light" href="<?php echo esc_url(home_url('/clinics/')); ?>">View All Locations <span>&rarr;</span></a></p>
  </div></section>
  <?php endif; ?>

  <?php if (function_exists('renewplus_cta_band')) renewplus_cta_band($id); ?>
</main>
<?php get_footer();
