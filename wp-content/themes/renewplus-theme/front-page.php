<?php get_header(); ?>
<main id="primary" class="site-main">
<?php
$part = get_template_directory().'/template-parts/home/home-content.php';
if (file_exists($part)) include $part;
?>
</main>
<?php get_footer(); ?>
