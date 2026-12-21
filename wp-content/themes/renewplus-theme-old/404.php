<?php
get_header(); get_template_part('template-parts/page/site-header');
$links = array(array('Hair Care', '/hair-care/'), array('Skin Care', '/skin-care/'), array('Our Clinics', '/clinics/'), array('Gallery', '/gallery/'), array('About Us', '/about/'));
?>
<main class="page pg nf" data-theme="hair">
<section class="pg-hero nf-hero">
  <div class="inner nf-inner">
    <p class="nf-code" aria-hidden="true">404</p>
    <p class="eyebrow">PAGE NOT FOUND</p>
    <h1>This page has <em>moved on</em></h1>
    <p class="pg-hero-copy">The page you are looking for may have moved or no longer exists. Try a search or one of the links below.</p>
    <div class="nf-search"><?php get_search_form(); ?></div>
    <div class="td-actions"><a class="btn btn-primary" href="<?php echo esc_url(home_url('/')); ?>">Back to Home <span>&rarr;</span></a><a class="btn btn-light" href="<?php echo esc_url(home_url('/#contact')); ?>" data-book>Book Consultation</a></div>
    <ul class="nf-links"><?php foreach ($links as $l) : ?><li><a href="<?php echo esc_url(home_url($l[1])); ?>"><?php echo esc_html($l[0]); ?> <span>&rarr;</span></a></li><?php endforeach; ?></ul>
  </div>
</section>
</main>
<?php get_footer();
