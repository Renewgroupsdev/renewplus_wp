<?php get_header(); ?>
<main id="primary" class="site-main" style="max-width:var(--renewplus-content-width,1200px);margin:4rem auto;padding:0 1.25rem">
<?php if (have_posts()) : while (have_posts()) : the_post(); ?>
<article <?php post_class(); ?>><h1><a href="<?php the_permalink(); ?>"><?php the_title(); ?></a></h1>
<?php if (has_post_thumbnail()) the_post_thumbnail('large'); ?>
<div><?php the_excerpt(); ?></div></article>
<?php endwhile; the_posts_pagination(); else: ?><h1><?php esc_html_e('Nothing found','renewplus'); ?></h1><?php endif; ?>
</main>
<?php get_footer(); ?>
