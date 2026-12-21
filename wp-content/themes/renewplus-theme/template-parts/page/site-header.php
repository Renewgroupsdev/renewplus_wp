<?php if (!defined('ABSPATH')) { exit; } ?>
<div class="loader" id="loader" aria-hidden="true"><div class="loader-box"><img src="<?php echo esc_url(renewplus_asset_url('brand/logo-3d.webp')); ?>" alt=""><span class="loader-ring"></span></div></div>
<?php get_template_part('template-parts/home/sprite'); ?>
<header class="site-header" id="top"><div class="nav-wrap">
  <a class="brand" href="<?php echo esc_url(home_url('/')); ?>" aria-label="Renew Plus home"><img src="<?php echo esc_url(renewplus_asset_url('brand/logo-renew.png')); ?>" alt="Renew Plus Hair and Skin Care logo"></a>
  <button class="menu-toggle" aria-label="Toggle menu" aria-expanded="false"><span></span><span></span><span></span></button>
  <nav class="main-nav" aria-label="Main">
    <?php if (has_nav_menu('primary')) : renewplus_render_main_nav(); else : ?>
    <a href="<?php echo esc_url(home_url('/')); ?>">Home</a><a href="<?php echo esc_url(home_url('/about/')); ?>">About</a>
    <a href="<?php echo esc_url(home_url('/hair-care/')); ?>">Hair Care</a><a href="<?php echo esc_url(home_url('/skin-care/')); ?>">Skin Care</a>
    <a href="<?php echo esc_url(home_url('/gallery/')); ?>">Gallery</a><a href="<?php echo esc_url(home_url('/clinics/')); ?>">Locations</a>
    <?php endif; ?>
  </nav>
  <?php if (rp_val('renewplus_header_phone')): ?><a class="nav-phone"
      href="<?php echo esc_attr(rp_tel('renewplus_header_phone')); ?>"><svg class="ico">
        <use href="#i-support" />
      </svg><?php echo rp_h('renewplus_header_phone'); ?></a><?php endif; ?>
  <?php if (rp_val('rp_header_cta_text')): ?><a class="btn btn-primary nav-cta"
      href="<?php echo rp_url('rp_header_cta_url'); ?>" <?php echo rp_book('rp_header_cta_url'); ?>><?php echo rp_h('rp_header_cta_text'); ?> <span>&rarr;</span></a><?php endif; ?>
</div></header>
