<?php if (!defined('ABSPATH')) { exit; } ?>
<div class="loader" id="loader" aria-hidden="true"><div class="loader-box"><img src="<?php echo esc_url(renewplus_asset_url('brand/logo-3d.png')); ?>" alt=""><span class="loader-ring"></span></div></div>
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
  <a class="nav-phone" href="tel:+919080086365">+91 90800 86365</a><a class="btn btn-primary nav-cta" href="#consultation">Contact <span>&rarr;</span></a>
</div></header>
