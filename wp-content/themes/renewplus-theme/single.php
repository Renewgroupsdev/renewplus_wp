<?php
get_header();
get_template_part('template-parts/page/site-header');
$phone = class_exists('RenewPlus_Core') ? RenewPlus_Core::contact_phone() : '+91 90800 86365';
while (have_posts()) : the_post();
  $cats = get_the_category();
  $cat = $cats ? $cats[0] : null;
    $hero = apply_filters('renewplus_blog_banner', add_query_arg('v', @filemtime(get_theme_file_path('assets/banners/blog-banner-1.webp')), renewplus_asset_url('banners/blog-banner-1.webp'))); ?>
  <main class="page pg" data-theme="blogs">
    <section class="pg-hero">
      <div class="pg-hero-bg" style="background-image:url('<?php echo esc_url($hero); ?>')" role="presentation"></div>
      <div class="inner">
        <nav class="crumbs" aria-label="Breadcrumb"><a href="<?php echo esc_url(home_url('/')); ?>">Home</a><span>/</span><a href="<?php echo esc_url(home_url('/blogs/')); ?>">Blogs</a><?php if ($cat) : ?><span>/</span><a href="<?php echo esc_url(home_url('/blogs/#' . $cat->slug)); ?>"><?php echo renewplus_rich($cat->name); ?></a><?php endif; ?></nav>
        <p class="eyebrow"><?php echo renewplus_rich($cat ? strtoupper($cat->name) : 'THE RENEW PLUS JOURNAL'); ?> &middot; <?php echo renewplus_rich(get_the_date()); ?></p>
        <h1><?php the_title(); ?></h1>
      </div>
    </section>
    <?php $side_cats = array_filter(get_categories(array('hide_empty' => true, 'orderby' => 'term_order name', 'exclude' => array((int) get_option('default_category')))), function ($c) {
      return $c->count > 0;
    }); ?>
    <section class="section pg-sec post-sec">
      <div class="inner post-layout">
        <div class="post-main">
          <?php if (has_post_thumbnail()) : ?><figure class="post-feature"><?php the_post_thumbnail('full', array('alt' => the_title_attribute(array('echo' => false)))); ?></figure><?php endif; ?>
          <article <?php post_class('entry-content'); ?>><?php the_content(); ?></article>
        </div>
        <?php if ($side_cats) : ?>
          <aside class="post-side" aria-label="Blog categories">
            <?php $cur_ids = wp_list_pluck(get_the_category(), 'term_id');
            $tabs = array();
            $first = true;
            foreach ($side_cats as $sc) {
              $sq = new WP_Query(array('post_type' => 'post', 'cat' => $sc->term_id, 'posts_per_page' => -1, 'ignore_sticky_posts' => true, 'no_found_rows' => true));
              if ($sq->have_posts()) $tabs[] = array($sc, $sq);
            }
            $active = 0;
            foreach ($tabs as $i => $t) {
              if (in_array($t[0]->term_id, $cur_ids, true)) {
                $active = $i;
                break;
              }
            } ?>
            <p class="post-side-title">Explore articles</p>
            <div class="post-tabs" role="tablist">
              <?php foreach ($tabs as $i => $t) : ?>
                <button type="button" role="tab" class="post-tab<?php echo $i === $active ? ' is-active' : ''; ?>" aria-selected="<?php echo $i === $active ? 'true' : 'false'; ?>" data-tab="<?php echo (int) $i; ?>"><span><?php echo renewplus_rich($t[0]->name); ?></span><em><?php echo (int) $t[1]->post_count; ?></em></button>
              <?php endforeach; ?>
            </div>
            <?php foreach ($tabs as $i => $t) : $sq = $t[1]; ?>
              <ul class="post-panel<?php echo $i === $active ? ' is-active' : ''; ?>" role="tabpanel" data-panel="<?php echo (int) $i; ?>">
                <?php while ($sq->have_posts()) : $sq->the_post(); ?>
                  <li<?php echo get_the_ID() === get_queried_object_id() ? ' class="is-current"' : ''; ?>><a href="<?php the_permalink(); ?>"><?php the_title(); ?></a></li>
                  <?php endwhile;
                wp_reset_postdata(); ?>
              </ul>
            <?php endforeach; ?>
          </aside>
        <?php endif; ?>
      </div>
    </section>
    <?php $faqs = array_values(array_filter(array_map('trim', preg_split('/\r\n|\r|\n/', (string) get_post_meta(get_the_ID(), '_renewplus_post_faqs', true))), 'strlen'));
    if ($faqs) : ?>
      <section class="section pg-sec">
        <div class="inner td-faq-wrap">
          <div class="center-heading reveal">
            <p class="eyebrow"><?php echo renewplus_rich(get_post_meta(get_the_ID(), '_renewplus_post_faq_eyebrow', true) ?: 'QUESTIONS'); ?></p>
            <h2 class="h-md">Frequently asked</h2>
          </div>
          <div class="faq reveal"><?php foreach ($faqs as $i => $faq) : $pair = array_map('trim', explode('|', $faq, 2)); ?><details<?php echo $i === 0 ? ' open' : ''; ?>>
                <summary><?php echo renewplus_rich($pair[0]); ?></summary>
                <p><?php echo renewplus_rich($pair[1] ?? ""); ?></p>
                </details><?php endforeach; ?></div>
        </div>
      </section>
    <?php endif; ?>
    <section class="pg-cta">
      <div class="inner pg-cta-inner reveal">
        <div>
          <h2>Ready to start your renewal?</h2>
          <p>Book a consultation and our specialists will build a plan around your hair, your skin and your goals.</p>
        </div>
        <div class="pg-cta-actions"><a class="btn btn-primary" href="<?php echo esc_url(home_url('/#contact')); ?>" data-book>Book Consultation <span>&rarr;</span></a><a class="btn btn-light" href="tel:<?php echo esc_attr(preg_replace('/[^\d+]/', '', $phone)); ?>">Call <?php echo renewplus_rich($phone); ?></a></div>
      </div>
    </section>
  </main>
  <script>
    (function() {
      var s = document.querySelector('.post-side');
      if (!s) return;
      var t = s.querySelectorAll('.post-tab'),
        p = s.querySelectorAll('.post-panel');
      t.forEach(function(b) {
        b.addEventListener('click', function() {
          t.forEach(function(x) {
            var on = x === b;
            x.classList.toggle('is-active', on);
            x.setAttribute('aria-selected', on)
          });
          p.forEach(function(x) {
            x.classList.toggle('is-active', x.getAttribute('data-panel') === b.getAttribute('data-tab'))
          })
        })
      })
    })();
  </script>
<?php endwhile;
get_footer();
