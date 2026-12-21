<?php get_header(); ?>
<main id="primary" class="site-main renewplus-archive">
    <header class="renewplus-archive-head">
        <h1><?php echo is_home() && !is_front_page() ? esc_html(single_post_title('', false)) : esc_html(get_bloginfo('name')); ?></h1>
    </header>
    <?php if (have_posts()) : ?>
        <div class="renewplus-card-grid">
            <?php while (have_posts()) : the_post();
                get_template_part('template-parts/loop/card');
            endwhile; ?>
        </div>
        <?php the_posts_pagination(); ?>
    <?php else : ?>
        <p><?php esc_html_e('Nothing found.', 'renewplus'); ?></p>
    <?php endif; ?>
</main>
<?php get_footer(); ?>
