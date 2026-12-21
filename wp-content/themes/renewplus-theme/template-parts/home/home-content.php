<?php
/**
 * Homepage content. Every text, link, image and icon comes from the Customizer
 * (Appearance > Customize > Renew Plus Homepage) through the rp_* helpers in inc/home-options.php.
 */
?>

<div class="loader" id="loader" aria-hidden="true">
  <div class="loader-box"><img src="<?php echo esc_url(renewplus_asset_url('brand/logo-3d.webp')); ?>" alt=""><span
      class="loader-ring"></span></div>
</div>
<?php get_template_part('template-parts/home/sprite'); ?>

<header class="site-header" id="top">
  <div class="nav-wrap">
    <a class="brand" href="#top" aria-label="Renew Plus home">
      <img src="<?php echo rp_img('rp_logo'); ?>" alt="Renew Plus Hair and Skin Care logo">
    </a>
    <button class="menu-toggle" aria-label="Toggle menu"
      aria-expanded="false"><span></span><span></span><span></span></button>
    <nav class="main-nav" aria-label="Main">
      <?php if (has_nav_menu('primary')):
        renewplus_render_main_nav(); else: ?>
        <a href="#top" class="active">Home</a>
        <a href="<?php echo esc_url(home_url('/about/')); ?>">About</a>
        <div class="nav-item has-sub">
          <a href="<?php echo esc_url(home_url('/hair-care/')); ?>" aria-haspopup="true">Hair Care
            <small>&#9662;</small></a>
          <div class="sub"><a href="<?php echo esc_url(home_url('/hair-care/')); ?>">All Hair Treatments</a><a
              href="<?php echo esc_url(home_url('/gfc-treatment/')); ?>">GFC Treatment</a><a
              href="<?php echo esc_url(home_url('/prp-treatment/')); ?>">PRP Treatment</a><a
              href="<?php echo esc_url(home_url('/fue-hair-treatment/')); ?>">FUE Hair Treatment</a><a
              href="<?php echo esc_url(home_url('/beard-transplant/')); ?>">Beard Transplant</a><a
              href="<?php echo esc_url(home_url('/mesotherapy-hair-treatment/')); ?>">Mesotherapy Hair Treatment</a><a
              href="<?php echo esc_url(home_url('/female-hair-transplant/')); ?>">Female Hair Transplant</a></div>
        </div>
        <div class="nav-item has-sub">
          <a href="<?php echo esc_url(home_url('/skin-care/')); ?>" aria-haspopup="true">Skin Care
            <small>&#9662;</small></a>
          <div class="sub"><a href="<?php echo esc_url(home_url('/skin-care/')); ?>">All Skin Treatments</a><a
              href="<?php echo esc_url(home_url('/hydra-facial-treatment/')); ?>">Hydrafacial Treatment</a><a
              href="<?php echo esc_url(home_url('/derma-planing-treatment/')); ?>">Derma Planing Treatment</a><a
              href="<?php echo esc_url(home_url('/chemical-peel-treatment/')); ?>">Chemical Peel Treatment</a><a
              href="<?php echo esc_url(home_url('/q-switch-laser-treatment/')); ?>">Q Switch Laser Treatment</a><a
              href="<?php echo esc_url(home_url('/iv-glutathione-treatment/')); ?>">IV Glutathione Treatment</a></div>
        </div>
        <a href="<?php echo esc_url(home_url('/gallery/')); ?>">Gallery</a>
        <a href="<?php echo esc_url(home_url('/blogs/')); ?>">Blogs</a>
        <a href="<?php echo esc_url(home_url('/clinics/')); ?>">Locations</a>
      <?php endif; ?>
    </nav>
    <?php if (rp_val('renewplus_header_phone')): ?><a class="nav-phone"
        href="<?php echo esc_attr(rp_tel('renewplus_header_phone')); ?>"><svg class="ico">
          <use href="#i-support" />
        </svg><?php echo rp_h('renewplus_header_phone'); ?></a><?php endif; ?>
    <?php if (rp_val('rp_header_cta_text')): ?><a class="btn btn-primary nav-cta"
        href="<?php echo rp_url('rp_header_cta_url'); ?>" <?php echo rp_book('rp_header_cta_url'); ?>><?php echo rp_h('rp_header_cta_text'); ?> <span>&rarr;</span></a><?php endif; ?>
  </div>
</header>

<main class="page">
  <section class="hero" id="about">
    <div class="hero-slides" aria-live="off">
      <?php for ($n = 1; $n <= 3; $n++):
        $k = function ($f) use ($n) {
          return renewplus_slide_key($n, $f); };
        $slide_class = array(1 => 'hero-slide s-both is-active', 2 => 'hero-slide s-hair', 3 => 'hero-slide s-skin');
        ?>
        <!-- Slide <?php echo $n; ?> -->
        <div class="<?php echo $slide_class[$n]; ?>" data-slide="<?php echo $n - 1; ?>" role="group"
          aria-roledescription="slide" aria-label="<?php echo $n; ?> of 3">
          <?php if ($n === 1): ?>
            <div class="hero-photo anim a-photo" role="img"
              aria-label="Smiling man and woman with healthy hair and radiant skin" <?php echo rp_bg('rp_s1_photo'); ?>>
            </div>
            <?php if (rp_val('rp_s1_chip_a')): ?> <span class="chip chip-a anim" style="--d:.9s"><svg class="ico">
                  <use href="#i-hair" />
                </svg><?php echo rp_h('rp_s1_chip_a'); ?></span>
            <?php endif;
            if (rp_val('rp_s1_chip_b')): ?> <span class="chip chip-b anim" style="--d:1.1s"><svg
                  class="ico">
                  <use href="#i-face" />
                </svg><?php echo rp_h('rp_s1_chip_b'); ?></span>
            <?php endif; else: ?>
            <?php echo renewplus_asset_img('leaves/' . ($n === 2 ? 'leaf-journey-l-sm' : 'leaf-journey-r-sm') . '.webp', 'leaf-sway hs-leaf hs-leaf-' . $n); ?>
            <div class="collage">
              <?php for ($i = 1; $i <= 3; $i++):
                $shot = ($n - 2) * 3 + $i;
                $cap = rp_val('rp_s' . $n . '_cap' . $i);
                ?>
                <figure class="shot shot-<?php echo $shot; ?> anim"
                  style="--d:<?php echo array(1 => '.25', 2 => '.45', 3 => '.65')[$i]; ?>s"><img
                    src="<?php echo rp_img('rp_s' . $n . '_img' . $i); ?>"
                    alt="<?php echo $cap ? esc_attr($cap) : 'Treatment photo'; ?>"><?php if ($cap): ?>
                    <figcaption><?php echo renewplus_rich($cap); ?></figcaption><?php endif; ?>
                </figure>
              <?php endfor; ?>
            </div>
          <?php endif; ?>
          <div class="hero-content">
            <p class="eyebrow anim" style="--d:.1s"><?php echo rp_h($k('eyebrow')); ?></p>
            <h1>
              <span class="line anim" style="--d:.2s">
                <?php echo implode('<br>', array_map('esc_html', array_map('trim', preg_split('/\s*\|\s*/', rp_h($k('h1')))))); ?></span>
              <span class="line anim" style="--d:.35s"><em><?php echo rp_h($k('h2')); ?></em></span></h1>
            <p class="hero-copy anim" style="--d:.5s"><?php echo implode('<br>', array_map('esc_html', array_map('trim', preg_split('/\s*\|\s*/', rp_h($k('copy')))))); ?></p>
            <div class="hero-actions anim" style="--d:.65s">
              <a class="btn btn-primary" href="<?php echo rp_url($k('b1u')); ?>" <?php echo rp_book($k('b1u')); ?>><?php echo rp_h($k('b1t')); ?> <span>&rarr;</span></a>
              <?php if (rp_val($k('b2t'))): ?> <a class="btn btn-light"
                  href="<?php echo rp_url($k('b2u')); ?>"><?php if ($n === 1): ?><span class="play">&#9654;</span>
                  <?php endif;
                         echo rp_h($k('b2t')); ?></a>
              <?php endif; ?>
            </div>
          </div>
        </div>

      <?php endfor; ?>
    </div>

    <div class="leaf-fx leaf-fx-hero" data-leaves="6" aria-hidden="true"></div>

    <div class="hero-controls">
      <div class="hc-dots" role="tablist" aria-label="Choose slide">
        <button class="is-active" role="tab" aria-label="Slide 1"></button>
        <button role="tab" aria-label="Slide 2"></button>
        <button role="tab" aria-label="Slide 3"></button>
      </div>
    </div>
    <button class="hero-arrow hero-arrow-prev" data-hero-prev aria-label="Previous slide">&lsaquo;</button>
    <button class="hero-arrow hero-arrow-next" data-hero-next aria-label="Next slide">&rsaquo;</button>

    <?php if (rp_on('renewplus_trust_enabled')): ?>
      <div class="trust-strip">
        <?php for ($n = 1; $n <= 4; $n++):
          $val = (string) rp_val('rp_tu' . $n . '_value');
          $count = preg_match('/^(\d+)(.*)$/', $val, $m) ? ' data-count="' . (int) $m[1] . '"' . ($m[2] !== '' ? ' data-suffix="' . esc_attr($m[2]) . '"' : '') : '';
          ?>
          <div><i class="ico-wrap"><svg class="ico">
                <use href="#i-<?php echo rp_icon('rp_tu' . $n . '_icon'); ?>" />
              </svg></i>
            <p>
              <strong<?php echo $count; ?>>
                <?php echo renewplus_rich($val); ?></strong><span><?php echo rp_h('rp_tu' . $n . '_label'); ?></span>
            </p>
          </div>
        <?php endfor; ?>
      </div>
    <?php endif; ?>
  </section>

  <?php if (rp_on('rp_show_treatments')):
    $treatment_groups = array(
      'hair' => renewplus_treatment_list('hair'),
      'skin' => renewplus_treatment_list('skin'),
    );
    $tcard = function ($treatment, $category) {
      $title = (string) $treatment['title'];
      $image = $treatment['image'] ?: renewplus_asset_url('treatments/' . ($category === 'skin' ? 'skin-rejuvenation.jpg' : 'hair-transplant.jpg'));
      $icon = sanitize_key($treatment['icon']);
      if (!isset(renewplus_icon_choices()[$icon]))
        $icon = $category === 'skin' ? 'face' : 'hair';
      echo '<article class="treatment-card reveal"><div class="treatment-photo" role="img" aria-label="' . esc_attr($title) . '" style="background-image:url(\'' . esc_url($image) . '\')"></div><span class="icon"><svg><use href="#i-' . esc_attr($icon) . '"/></svg></span><div class="tc-body"><h3>' . esc_html($title) . '</h3><p>' . esc_html($treatment['card']) . '</p></div><a class="go" href="' . esc_url($treatment['url']) . '" aria-label="Explore ' . esc_attr($title) . '">&rarr;</a></article>' . "\n";
    };
    ?>
    <section class="section treatments" id="treatments">
      <div class="mesh" aria-hidden="true"></div>
      <?php echo renewplus_asset_img('leaves/leaf-journey-r-sm.webp', 'leaf leaf-t-r'); ?>
      <?php echo renewplus_asset_img('leaves/leaf-clinic-l.webp', 'leaf leaf-t-l'); ?>
      <?php echo renewplus_asset_img('leaves/leaf-clinic-r.webp', 'leaf leaf-t-m'); ?>
      <div class="leaf-fx" data-leaves="7" aria-hidden="true"></div>
      <div class="inner">
        <div class="section-heading reveal">
          <div>
            <p class="eyebrow"><?php echo rp_h('rp_tr_eyebrow'); ?></p>
            <h2 class="h-lg"><?php echo rp_h('renewplus_treatments_heading'); ?></h2>
            <p class="section-lead"><?php echo rp_h('rp_tr_lead'); ?></p>
          </div>
        </div>
        <div class="treat-group" id="hair-treatments">
          <div class="treatment-carousel">
            <div class="group-head reveal">
              <h3 class="group-title"><?php echo rp_h('rp_tr_hair_title'); ?></h3>
              <div class="treatment-group-actions">
                <a href="<?php echo rp_url('rp_tr_hair_link_url'); ?>" class="text-link"><?php echo rp_h('rp_tr_hair_link_text'); ?> <span>&rarr;</span></a>
                <button class="tr-nav tr-prev" type="button" aria-label="Previous hair treatments" aria-controls="hair-treatment-track">&lsaquo;</button>
                <button class="tr-nav tr-next" type="button" aria-label="Next hair treatments" aria-controls="hair-treatment-track">&rsaquo;</button>
              </div>
            </div>
            <div class="treatment-grid treatment-track" id="hair-treatment-track" tabindex="0" aria-label="Hair treatments">
              <?php foreach ($treatment_groups['hair'] as $treatment)
                $tcard($treatment, 'hair'); ?>
            </div>
          </div>
        </div>
        <div class="treat-group" id="skin-treatments">
          <div class="treatment-carousel">
            <div class="group-head reveal">
              <h3 class="group-title"><?php echo rp_h('rp_tr_skin_title'); ?></h3>
              <div class="treatment-group-actions">
                <a href="<?php echo rp_url('rp_tr_skin_link_url'); ?>" class="text-link"><?php echo rp_h('rp_tr_skin_link_text'); ?> <span>&rarr;</span></a>
                <button class="tr-nav tr-prev" type="button" aria-label="Previous skin treatments" aria-controls="skin-treatment-track">&lsaquo;</button>
                <button class="tr-nav tr-next" type="button" aria-label="Next skin treatments" aria-controls="skin-treatment-track">&rsaquo;</button>
              </div>
            </div>
            <div class="treatment-grid treatment-track" id="skin-treatment-track" tabindex="0" aria-label="Skin treatments">
              <?php foreach ($treatment_groups['skin'] as $treatment)
                $tcard($treatment, 'skin'); ?>
            </div>
          </div>
        </div>
      </div>
    </section>
  <?php endif; ?>

  <?php if (rp_on('rp_show_journey')): ?>
    <section class="section journey" id="journey">
      <?php echo renewplus_asset_img('leaves/leaf-journey-l-sm.webp', 'leaf leaf-j-l'); ?>
      <?php echo renewplus_asset_img('leaves/leaf-journey-r-sm.webp', 'leaf leaf-j-r'); ?>
      <div class="inner">
        <div class="center-heading reveal">
          <h2 class="h-md"><?php echo rp_h('renewplus_journey_heading'); ?></h2>
          <p><?php echo rp_h('rp_jr_lead'); ?></p>
        </div>
        <div class="journey-line">
          <?php for ($n = 1; $n <= 4; $n++): ?>
            <div class="journey-step reveal"><b>0<?php echo $n; ?></b>
              <h3><?php echo rp_h('rp_jn' . $n . '_title'); ?></h3>
              <p><?php echo rp_h('rp_jn' . $n . '_desc'); ?></p>
            </div>
          <?php endfor; ?>
        </div>
      </div>
    </section>
  <?php endif; ?>

  <?php if (rp_on('rp_show_results')):
    $rc = array(1 => array('hair', ''), 2 => array('hair', ' alt'), 3 => array('skin', ' skin'), 4 => array('skin', ' skin2'));
    ?>
    <section class="section results" id="results">
      <div class="inner">
        <div class="section-heading reveal">
          <div>
            <h2 class="h-md"><?php echo rp_h('renewplus_results_heading'); ?></h2>
            <p class="section-lead"><?php echo rp_h('rp_rs_lead'); ?></p>
          </div>
          <div class="result-filters" role="group" aria-label="Result type">
            <button type="button" class="active" data-filter="hair"
              aria-pressed="true"><?php echo rp_h('rp_rs_tab_hair'); ?></button>
            <button type="button" data-filter="skin"
              aria-pressed="false"><?php echo rp_h('rp_rs_tab_skin'); ?></button>
            <a href="<?php echo rp_url('rp_rs_more_url'); ?>" class="outline"><?php echo rp_h('rp_rs_more_text'); ?>
              <span>&rarr;</span></a>
          </div>
        </div>
        <div class="result-grid" id="resultGrid">
          <?php for ($n = 1; $n <= 4; $n++): ?>
            <article class="result-card reveal" data-cat="<?php echo $rc[$n][0]; ?>" <?php echo $rc[$n][0] === 'skin' ? ' hidden' : ''; ?>>
              <div class="before-after<?php echo $rc[$n][1]; ?>" role="img"
                aria-label="<?php echo esc_attr(rp_val('rp_rc' . $n . '_title')); ?> before and after" <?php echo rp_bg('rp_rc' . $n . '_img'); ?>></div>
              <h3><?php echo rp_h('rp_rc' . $n . '_title'); ?></h3>
              <p><?php echo rp_h('rp_rc' . $n . '_desc'); ?></p>
            </article>
          <?php endfor; ?>
          <a class="result-more reveal" data-cat="hair" href="<?php echo rp_url('rp_rs_more_url'); ?>"><span
              class="sheen" aria-hidden="true"></span><strong id="moreTitle">More hair
              transformations</strong><span><?php echo rp_h('rp_rs_more_sub'); ?></span><i>&rarr;</i></a>
        </div>
      </div>
    </section>
  <?php endif; ?>

  <?php if (rp_on('rp_show_testimonials')):
    $av = array(1 => 'one', 'two', 'three', 'four', 'five', 'six');
    ?>
    <section class="section testimonials" id="testimonials">
      <div class="inner">
        <div class="section-heading reveal">
          <div>
            <h2 class="h-md"><?php echo rp_h('renewplus_testimonials_heading'); ?></h2>
            <p class="section-lead"><?php echo rp_h('rp_ts_lead'); ?></p>
          </div>
          <?php if (rp_val('rp_ts_link_text')): ?> <a href="<?php echo rp_url('rp_ts_link_url'); ?>"
              class="text-link" target="_blank" rel="noopener noreferrer"><?php echo rp_h('rp_ts_link_text'); ?>
              <span>&rarr;</span></a>
          <?php endif; ?>
        </div>
        <div class="carousel">
          <button class="arrow arrow-l" id="tPrev" aria-label="Previous testimonials">&lsaquo;</button>
          <div class="testimonial-slider" id="tTrack" tabindex="0" aria-label="Patient testimonials">
            <?php for ($n = 1; $n <= 6; $n++): ?>
              <article class="testimonial">
                <div class="avatar avatar--<?php echo $av[$n]; ?>" role="img"
                  aria-label="Patient <?php echo esc_attr(rp_val('rp_tm' . $n . '_name')); ?>" <?php echo rp_bg('rp_tm' . $n . '_img'); ?>></div>
                <div class="t-body">
                  <p>&ldquo;<?php echo rp_h('rp_tm' . $n . '_quote'); ?>&rdquo;</p>
                  <strong><?php echo rp_h('rp_tm' . $n . '_name'); ?></strong><small><?php echo rp_h('rp_tm' . $n . '_city'); ?></small>
                  <div class="stars">&#9733;&#9733;&#9733;&#9733;&#9733;</div>
                </div>
              </article>
            <?php endfor; ?>
          </div>
          <button class="arrow arrow-r" id="tNext" aria-label="Next testimonials">&rsaquo;</button>
        </div>
        <div class="dots" id="dots"></div>
      </div>
    </section>
  <?php endif; ?>

  <?php if (rp_on('rp_show_clinics')):
    $cc_cls = array(1 => 'chennai', 'madurai', 'coimbatore', 'bengaluru');
    ?>
    <section class="section clinics" id="clinics">
      <?php echo renewplus_asset_img('leaves/leaf-clinic-l.webp', 'leaf leaf-c-l'); ?>
      <?php echo renewplus_asset_img('leaves/leaf-clinic-r.webp', 'leaf leaf-c-r'); ?>
      <div class="inner">
        <div class="section-heading reveal">
          <div>
            <h2 class="h-lg"><?php echo rp_h('renewplus_clinics_heading'); ?></h2>
            <p class="section-lead"><?php echo rp_h('rp_cl_lead'); ?></p>
          </div><?php if (rp_val('rp_cl_btn_text')): ?><a href="<?php echo rp_url('rp_cl_btn_url'); ?>"
              class="pill-link"><?php echo rp_h('rp_cl_btn_text'); ?> <span>&rarr;</span></a><?php endif; ?>
        </div>
        <?php
        $cc_live = array_values(array_filter(get_posts(array('post_type' => 'renewplus_clinic', 'post_status' => 'publish', 'numberposts' => 24, 'orderby' => array('menu_order' => 'ASC', 'date' => 'ASC'))), function ($p) {
          return get_post_meta($p->ID, '_renewplus_coming_soon_yes_or_empty', true) === ''; }));
        if ($cc_live): ?>
          <div class="clinic-carousel reveal">
            <button class="cc-nav cc-prev" type="button" aria-label="Previous clinics">&lsaquo;</button>
            <button class="cc-nav cc-next" type="button" aria-label="Next clinics">&rsaquo;</button>
            <div class="clinic-track">
              <?php foreach ($cc_live as $cp):
                $city = get_post_meta($cp->ID, '_renewplus_city', true) ?: $cp->post_title;
                $state = get_post_meta($cp->ID, '_renewplus_state', true);
                $tid = get_post_thumbnail_id($cp->ID);
                $photo = ($tid && strpos((string) get_post_meta($tid, '_renewplus_asset', true), 'cities/') !== 0) ? wp_get_attachment_image_url($tid, 'large') : ''; // roadmap city art is for the About page only
                $link = get_permalink($cp); 
                // print_r($link); ?>
                <article class="clinic-card"><?php if ($photo): ?>
                    <a href="<?php echo esc_url($link); ?>">
                      <div class="clinic-photo" role="img" aria-label="Renew Plus clinic in <?php echo esc_attr($city); ?>"
                      style="background-image:url('<?php echo esc_url($photo); ?>')">
                      </div>
                    </a><?php else: ?>
                    <div class="clinic-photo clinic-photo--empty"><svg class="ico">
                        <use href="#i-pin" />
                      </svg><span><?php echo renewplus_rich($city); ?></span></div><?php endif; ?>
                  <div class="cc-body">
                    <div>
                      <h3><?php echo renewplus_rich($city); ?></h3>
                      <p><?php echo renewplus_rich($state); ?></p>
                    </div><a href="<?php echo esc_url($link); ?>"
                      aria-label="View <?php echo esc_attr($city); ?> clinic">&rarr;</a>
                  </div>
                </article>
              <?php endforeach; ?>
            </div>
          </div>
        <?php else: ?>
          <div class="clinic-grid">
            <?php for ($n = 1; $n <= 4; $n++):
              $city = rp_val('rp_cc' . $n . '_city'); ?>
              <article class="clinic-card reveal">
                <a href="<?php echo rp_url('rp_cc' . $n . '_url'); ?>"
                    aria-label="View <?php echo esc_attr($city); ?>">
                    <div class="clinic-photo clinic-photo--<?php echo $cc_cls[$n]; ?>" role="img"
                      aria-label="Renew Plus clinic in <?php echo esc_attr($city); ?>" <?php echo rp_bg('rp_cc' . $n . '_img'); ?>>
                    </div>
                </a>
                <div class="cc-body">
                  <div>
                    <h3><?php echo renewplus_rich($city); ?></h3>
                    <p><?php echo rp_h('rp_cc' . $n . '_state'); ?></p>
                  </div><a href="<?php echo rp_url('rp_cc' . $n . '_url'); ?>"
                    aria-label="View <?php echo esc_attr($city); ?> clinic">&rarr;</a>
                </div>
              </article>
            <?php endfor; ?>
          </div>
        <?php endif; ?>
      </div>
    </section>
  <?php endif; ?>

  <?php if (rp_on('rp_show_cta')): ?>
    <section class="next-step" id="contact">
      <svg class="cta-wave" viewBox="0 0 773 60" preserveAspectRatio="none" aria-hidden="true">
        <defs>
          <linearGradient id="wv" x1="0" y1="0" x2="0" y2="1">
            <stop offset="0" stop-color="#eaf5fb" />
            <stop offset="1" stop-color="#cfe6f3" />
          </linearGradient>
        </defs>
        <path d="M0 0H773V14C700 6 640 14 560 24 470 36 400 24 300 22 200 20 110 40 0 52Z" fill="url(#wv)" />
      </svg>
      <?php echo renewplus_asset_img('leaves/cta-leaf-l.webp', 'leaf cta-leaf'); ?>
      <div class="cta-photo" role="img" aria-label="Patient enjoying healthy, radiant skin" <?php echo rp_bg('rp_cta_photo'); ?>></div>
      <div class="next-inner">
        <div class="reveal">
          <h2><?php echo rp_h('renewplus_cta_heading'); ?></h2>
          <p><?php echo rp_h('rp_cta_text'); ?></p><a class="btn btn-primary"
            href="<?php echo rp_url('rp_cta_btn_url'); ?>" <?php echo rp_book('rp_cta_btn_url'); ?>><?php echo rp_h('rp_cta_btn_text'); ?> <span>&rarr;</span></a>
          <div class="next-benefits">
            <?php for ($n = 1; $n <= 4; $n++): ?>
              <span><svg class="ico">
                  <use href="#i-<?php echo rp_icon('rp_cb' . $n . '_icon'); ?>" />
                </svg><?php echo rp_br('rp_cb' . $n . '_text'); ?></span>
            <?php endfor; ?>
          </div>
        </div>
        <div class="care-pills reveal">
          <?php for ($n = 1; $n <= 4; $n++): ?>
            <span><i class="ico-wrap"><svg class="ico">
                  <use href="#i-<?php echo rp_icon('rp_cp' . $n . '_icon'); ?>" />
                </svg></i><?php echo rp_h('rp_cp' . $n . '_text'); ?></span>
          <?php endfor; ?>
        </div>
      </div>
    </section>
  <?php endif; ?>
</main>

<?php get_template_part('template-parts/page/site-footer'); ?>

<dialog class="zoombox" id="zoomBox" aria-label="Image viewer">
  <button class="zb-close" type="button" aria-label="Close image">&times;</button>
  <button class="zb-nav zb-prev" type="button" aria-label="Previous image">&lsaquo;</button>
  <figure><img id="zbImg" alt="">
    <figcaption id="zbCap"></figcaption>
  </figure>
  <button class="zb-nav zb-next" type="button" aria-label="Next image">&rsaquo;</button>
</dialog>