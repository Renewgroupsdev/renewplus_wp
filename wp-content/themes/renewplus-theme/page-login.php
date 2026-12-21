<?php
/* Template Name: Renew Plus Login */
get_header(); get_template_part('template-parts/page/site-header');
/* Only same-site redirect targets are accepted (blocks open redirects through ?redirect_to=). */
$redirect = isset($_GET['redirect_to']) ? wp_validate_redirect(esc_url_raw(wp_unslash($_GET['redirect_to'])), admin_url()) : admin_url();
$failed = isset($_GET['login']) && $_GET['login'] === 'failed';
?>
<main class="page pg lg" data-theme="hair">
<section class="pg-hero lg-hero">
  <div class="inner lg-inner">
    <div class="lg-card">
      <img class="lg-logo" src="<?php echo esc_url(renewplus_asset_url('brand/logo-renew.png')); ?>" alt="Renew Plus Hair and Skin Care">
      <p class="eyebrow">STAFF &amp; ADMIN</p>
      <h1><?php echo esc_html(get_the_title()); ?></h1>
      <?php if (is_user_logged_in()) : ?>
        <p class="pg-hero-copy">You are signed in as <strong><?php echo esc_html(wp_get_current_user()->display_name); ?></strong>.</p>
        <div class="td-actions"><a class="btn btn-primary" href="<?php echo esc_url(admin_url()); ?>">Go to Dashboard <span>&rarr;</span></a><a class="btn btn-light" href="<?php echo esc_url(wp_logout_url(home_url('/'))); ?>">Log out</a></div>
      <?php else : ?>
        <?php if ($failed) : ?><p class="lg-error" role="alert">Incorrect username or password. Please try again.</p><?php endif; ?>
        <?php wp_login_form(array('redirect' => $redirect, 'label_username' => 'Username or email', 'label_log_in' => 'Log in', 'remember' => true)); ?>
        <p class="lg-links"><a href="<?php echo esc_url(wp_lostpassword_url()); ?>">Forgot your password?</a></p>
      <?php endif; ?>
    </div>
  </div>
</section>
</main>
<?php get_footer();
