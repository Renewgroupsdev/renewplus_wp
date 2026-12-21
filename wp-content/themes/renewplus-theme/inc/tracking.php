<?php

/**
 * Google Tag Manager and site-verification output.
 */
if (!defined('ABSPATH')) {
    exit;
}

// Google Tag Manager - Head Script
add_action('wp_head', function () {
    ?>
    <!-- Google Tag Manager -->
    <script>
	  window.dataLayer = window.dataLayer || [];
	  function gtag(){dataLayer.push(arguments);}
	  gtag('js', new Date());
	  /* Load Tag Manager after the page has finished (or on the first scroll / tap / key press), so it stays off the critical path. */
	  (function(){
	    var started = false;
	    function start(){
	      if (started) return; started = true;
	      var s = document.createElement('script');
	      s.async = true;
	      s.src = 'https://www.googletagmanager.com/gtm.js?id=GTM-5FZ336B8';
	      document.head.appendChild(s);
	    }
	    ['scroll', 'pointerdown', 'keydown', 'touchstart'].forEach(function(e){ addEventListener(e, start, {once: true, passive: true}); });
	    addEventListener('load', function(){ setTimeout(start, 3500); });
	  })();
	</script>
    <!-- End Google Tag Manager -->
    <?php
});

// Google Tag Manager - Body Script
add_action('wp_body_open', function () {
    ?>
    <!-- Google Tag Manager (noscript) -->
    <noscript>
        <iframe src="https://www.googletagmanager.com/ns.html?id=GTM-KDWFZR8V"
        height="0" width="0"
        style="display:none;visibility:hidden"></iframe>
    </noscript>
    <!-- End Google Tag Manager (noscript) -->
    <?php
});

add_action('wp_head', function () {
    echo '<meta name="google-site-verification" content="EgdrSN3A0C7f6v1S659fsTA051yjgY8aH2AIF1z2Zfw" />' . PHP_EOL;
}, 1);
