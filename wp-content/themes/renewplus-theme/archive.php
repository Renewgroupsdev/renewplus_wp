<?php get_header(); ?>
<main id="primary" class="site-main renewplus-archive">
    <header class="renewplus-archive-head">
        <h1><?php the_archive_title(); ?></h1>
        <?php the_archive_description('<div class="renewplus-archive-desc">', '</div>'); ?>
    </header>
    <?php if (have_posts()) : ?>
        <div class="renewplus-card-grid">
            <?php while (have_posts()) : the_post();
                get_template_part('template-parts/loop/card');
            endwhile; ?>
        </div>
        <?php the_posts_pagination(); ?>
    <?php else : ?>
        <p><?php esc_html_e('No content has been published yet.', 'renewplus'); ?></p>
    <?php endif; ?>
</main>
<?php get_footer(); ?>
