<?php get_header(); ?>
<main id="primary" class="site-main renewplus-archive">
    <header class="renewplus-archive-head">
        <h1><?php printf(esc_html__('Search results for "%s"', 'renewplus'), esc_html(get_search_query())); ?></h1>
    </header>
    <?php if (have_posts()) : ?>
        <div class="renewplus-card-grid">
            <?php while (have_posts()) : the_post();
                get_template_part('template-parts/loop/card');
            endwhile; ?>
        </div>
        <?php the_posts_pagination(); ?>
    <?php else : ?>
        <p><?php esc_html_e('Nothing found. Try different keywords.', 'renewplus'); ?></p>
        <?php get_search_form(); ?>
    <?php endif; ?>
</main>
<?php get_footer(); ?>
