<?php get_header(); ?>
<main id="primary" class="site-main"
    style="max-width:var(--renewplus-content-width,1200px);margin:4rem auto;padding:0 1.25rem">
    <?php while (have_posts()):
        the_post(); ?>
        <article <?php post_class(); ?>>
            <h1><?php the_title(); ?></h1><?php if (has_post_thumbnail())
                  the_post_thumbnail('large'); ?>
            <div class="entry-content"><?php the_content(); ?></div>
        </article><?php endwhile; ?>
</main><?php get_footer(); ?>