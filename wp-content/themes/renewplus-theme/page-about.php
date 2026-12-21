<?php
/* Template Name: Renew Plus About */
get_header();
get_template_part('template-parts/page/site-header');
$page_id = get_the_ID();
$defaults = renewplus_about_defaults();
$value = function ($key) use ($page_id, $defaults) {
    return renewplus_about_value($page_id, $key, $defaults); };
$enabled = function ($key) use ($page_id) {
    return renewplus_about_enabled($page_id, $key); };
$asset = 'renewplus_asset_url';
$split = function ($line) {
    $p = array_map('trim', explode('|', $line, 2));
    return count($p) === 2 ? $p : array($line, ''); };
?>
<main class="page about">
    <?php if ($enabled('hero')): ?>
        <section class="ab-hero">
            <div class="ab-hero-bg" role="img" aria-label="Healthy hair and radiant skin"></div>
            <div class="inner">
                <div class="ab-hero-text">
                    <p class="eyebrow"><?php echo renewplus_rich($value('hero_eyebrow')); ?></p>
                    <h1><?php echo renewplus_rich($value('hero_title')); ?></h1>
                    <p class="ab-hero-copy"><?php echo renewplus_rich($value('hero_description')); ?></p><a
                        class="btn btn-primary" href="#story">Our Story <span>&rarr;</span></a>
                </div>
            </div>
        </section><?php endif; ?>
    <?php if ($enabled('story')): ?>
        <section class="section ab-story" id="story">
            <div class="inner ab-story-grid">
                <div class="founders">
                    <figure class="founder reveal">
                        <div class="founder-stage">
                            <div class="founder-frame"><img
                                    src="<?php echo esc_url($asset('team/lokesh-balakrishnan.webp')); ?>"
                                    alt="<?php echo esc_attr($value('founder_name')); ?>" loading="lazy"></div>
                        </div>
                        <figcaption>
                            <strong><?php echo renewplus_rich($value('founder_name')); ?></strong><span><?php echo renewplus_rich($value('founder_role')); ?></span>
                        </figcaption>
                    </figure>
                    <figure class="founder founder--co reveal">
                        <div class="founder-stage">
                            <div class="founder-frame"><img src="<?php echo esc_url($asset('team/divya-rajendran.jpg')); ?>"
                                    alt="<?php echo esc_attr($value('cofounder_name')); ?>" loading="lazy"></div>
                        </div>
                        <figcaption>
                            <strong><?php echo renewplus_rich($value('cofounder_name')); ?></strong><span><?php echo renewplus_rich($value('cofounder_role')); ?></span>
                        </figcaption>
                    </figure>
                </div>
                <div class="ab-story-copy reveal">
                    <p class="eyebrow"><?php echo renewplus_rich($value('story_eyebrow')); ?></p>
                    <h2 class="h-lg story-title"><?php echo renewplus_rich($value('story_title')); ?></h2>
                    <p><?php echo renewplus_rich($value('story_text'), true); ?></p>
                    <blockquote>“<?php echo renewplus_rich($value('quote')); ?>”</blockquote>
                </div>
            </div>
        </section><?php endif; ?>
    <?php $members = renewplus_about_members($page_id); if ($enabled('members') && $members): ?>
        <section class="section ab-team" id="team">
            <div class="inner">
                <div class="center-heading">
                    <p class="eyebrow"><?php echo renewplus_rich($value('members_eyebrow')); ?></p>
                    <h2 class="h-md"><?php echo renewplus_rich($value('members_title')); ?></h2>
                    <?php if ($value('members_description') !== ''): ?><p class="tm-intro"><?php echo renewplus_rich($value('members_description')); ?></p><?php endif; ?>
                </div>
                <div class="tm-grid">
                    <?php foreach ($members as $member): ?>
                        <article class="tm-card reveal">
                            <div class="tm-photo"><?php if ($member['photo']): ?><img src="<?php echo esc_url($member['photo']); ?>" alt="<?php echo esc_attr($member['name']); ?>" loading="lazy"><?php else: ?><span aria-hidden="true"><?php echo renewplus_rich($member['initials']); ?></span><?php endif; ?></div>
                            <div class="tm-plate">
                                <h3><?php echo renewplus_rich($member['name']); ?></h3>
                                <?php if ($member['role'] !== ''): ?><p class="tm-role"><?php echo implode('<br>', array_map('esc_html', array_map('trim', preg_split('/\s*\|\s*/', esc_html($member['role']))))); ?></p><?php endif; ?>
                            </div>
                            <?php if ($member['bio'] !== ''): ?><p class="tm-bio"><?php echo renewplus_rich($member['bio'], true); ?></p><?php endif; ?>
                        </article>
                    <?php endforeach; ?>
                </div>
            </div>
        </section><?php endif; ?>
    <?php if ($enabled('stats')): ?>
        <section class="ab-stats">
            <div class="inner ab-stats-grid"><?php $stat_icons = array('award', 'users', 'pin', 'star'); for ($i = 1; $i <= 4; $i++):
                $stat = $split($value('stat_' . $i)); $num = preg_match('/^(\d[\d,]*)(.*)$/', trim($stat[0]), $m) ? ' data-count="' . (int) str_replace(',', '', $m[1]) . '"' . ($m[2] !== '' ? ' data-suffix="' . esc_attr($m[2]) . '"' : '') : ''; ?>
                    <div><i class="ico-wrap" aria-hidden="true"><?php if ($stat_icons[$i - 1] === 'star') : ?><svg class="ico" viewBox="0 0 24 24"><path d="m12 3 2.75 5.58 6.16.9-4.46 4.35 1.05 6.14L12 17.08 6.5 19.97l1.05-6.14L3.1 9.48l6.16-.9Z"/></svg><?php else : ?><svg class="ico"><use href="#i-<?php echo esc_attr($stat_icons[$i - 1]); ?>"/></svg><?php endif; ?></i><strong<?php echo $num; ?>><?php echo renewplus_rich($stat[0]); ?></strong><span><?php echo renewplus_rich($stat[1]); ?></span></div>
                <?php endfor; ?>
            </div>
        </section><?php endif; ?>
    <?php if ($enabled('mission')): ?>
        <section class="section ab-mv">
            <div class="inner">
                <div class="center-heading">
                    <p class="eyebrow">WHAT DRIVES US</p>
                    <h2 class="h-md">Our Mission &amp; Vision</h2>
                </div>
                <div class="mv-grid">
                    <article class="mv-card">
                        <h3>Our Mission</h3>
                        <p><?php echo renewplus_rich($value('mission')); ?></p>
                    </article>
                    <article class="mv-card">
                        <h3>Our Vision</h3>
                        <p><?php echo renewplus_rich($value('vision')); ?></p>
                    </article>
                    <article class="mv-card">
                        <h3>Our Values</h3>
                        <p><?php echo renewplus_rich($value('values')); ?></p>
                    </article>
                </div>
            </div>
        </section><?php endif; ?>
    <?php if ($enabled('roadmap')): $branches = renewplus_about_roadmap($page_id); $colours=array('#1fc7b0','#6c6fe8','#a56be0','#ef6fc4','#1e8bff'); ?>
        <section class="section ab-road" id="roadmap"><div class="inner"><div class="center-heading"><p class="eyebrow">OUR JOURNEY</p><h2 class="h-md"><?php echo renewplus_rich($value('roadmap_title')); ?></h2><p><?php echo renewplus_rich($value('roadmap_description')); ?></p></div><div class="rd-nav"><a class="text-link rd-all" href="<?php echo esc_url(home_url('/clinics/')); ?>">View all centres <span>&rarr;</span></a><button type="button" class="rd-arrow rd-toggle" data-rd-toggle aria-pressed="false" aria-label="Pause roadmap animation" title="Pause">&#10074;&#10074;</button><button type="button" class="rd-arrow" data-rd="-1" aria-label="Scroll roadmap left">&lsaquo;</button><button type="button" class="rd-arrow" data-rd="1" aria-label="Scroll roadmap right">&rsaquo;</button></div><div class="rd-wrap" id="rdScroll" tabindex="0" aria-label="Branch roadmap, scroll horizontally"><div class="rd-track" style="--rd-n:<?php echo count($branches); ?>"><svg class="rd-road" viewBox="0 0 <?php echo count($branches)*200; ?> 360" preserveAspectRatio="none" aria-hidden="true"><path id="rdPath" d="<?php echo esc_attr(renewplus_roadmap_path(count($branches))); ?>" fill="none"/><use href="#rdPath" class="rd-edge"/><use href="#rdPath" class="rd-asphalt"/><use href="#rdPath" class="rd-dash"/></svg><div class="rd-rider" aria-hidden="true"><img src="<?php echo esc_url($asset('brand/logo-3d.webp')); ?>" alt="" width="30" height="30"></div><ol class="rd-cols"><?php foreach($branches as $i=>$branch): $next=$i===count($branches)-1; ?><li class="rd-col<?php echo $next?' next':''; ?>" style="--c:<?php echo esc_attr($colours[$i%5]); ?>;--ry:<?php echo $i%2===0?'225px':'285px'; ?>"><a class="rd-link" href="<?php echo esc_url($next ? '#consultation' : home_url('/clinics/#'.$branch['slug'])); ?>" aria-label="View the <?php echo esc_attr($branch['name']); ?> clinic"></a><div class="rd-top"><i class="rd-stem"></i><div class="rd-above"><small><?php echo renewplus_rich($branch['name']); ?></small><span><?php echo renewplus_rich($branch['state']); ?></span><b class="rd-pin has-img"><img src="<?php echo esc_url($branch['image']); ?>" alt="" loading="lazy"></b></div><i class="rd-dot"><?php echo renewplus_rich($i+1); ?></i><i class="rd-loc" aria-hidden="true">&#9679;</i></div></li><?php endforeach; ?></ol></div></div></div></section>
    <?php endif; ?>
    <?php if ($enabled('roadmap')): ?><script>
    (function () {
      var box = document.getElementById('rdScroll');
      if (!box || box.dataset.controlsReady) return;
      box.dataset.controlsReady = '1';
      document.querySelectorAll('[data-rd]').forEach(function (button) {
        button.addEventListener('click', function () {
          box.scrollBy({left: Number(button.dataset.rd) * Math.max(400, box.clientWidth * .7), behavior: 'smooth'});
        });
      });
      var startX = 0, startLeft = 0, dragging = false;
      box.addEventListener('pointerdown', function (event) {
        if (event.button !== 0 || event.pointerType !== 'mouse') return;
        dragging = true; startX = event.clientX; startLeft = box.scrollLeft; box.setPointerCapture(event.pointerId); box.classList.add('is-dragging');
      });
      box.addEventListener('pointermove', function (event) { if (dragging) box.scrollLeft = startLeft - (event.clientX - startX); });
      box.addEventListener('pointerup', function () { dragging = false; box.classList.remove('is-dragging'); });
      box.addEventListener('pointercancel', function () { dragging = false; box.classList.remove('is-dragging'); });
    })();
    </script><?php endif; ?>
    <?php if ($enabled('awards')): ?>
        <section class="section ab-awards">
            <div class="inner">
                <div class="aw-head">
                    <div>
                        <p class="eyebrow">RECOGNITION</p>
                        <h2 class="h-md">Awards &amp; Achievements</h2>
                    </div>
                </div>
                <?php echo do_shortcode('[renewplus_awards limit="4"]'); ?>
                <p class="center-heading" style="margin-top:22px"><a class="text-link" href="<?php echo esc_url(home_url('/awards/')); ?>">View all awards <span>&rarr;</span></a></p>
            </div>
        </section><?php endif; ?>
    <?php if ($enabled('partner')): ?>
        <section class="ab-partner" id="consultation">
            <div class="inner ab-partner-inner">
                <div>
                    <p class="eyebrow">FRANCHISE OPPORTUNITY</p>
                    <h2><?php echo renewplus_rich($value('partner_title')); ?></h2>
                    <p><?php echo renewplus_rich($value('partner_text')); ?></p><a class="btn btn-primary"
                        href="#partner-enquiry" data-partner>Enquire Now <span>&rarr;</span></a>
                </div>
                <ul class="ab-benefits">
                    <li><i class="ico-wrap"><svg class="ico"><use href="#i-award"></use></svg></i>Trusted, growing brand</li>
                    <li><i class="ico-wrap"><svg class="ico"><use href="#i-tech"></use></svg></i>Advanced treatment technology</li>
                    <li><i class="ico-wrap"><svg class="ico"><use href="#i-chat"></use></svg></i>Clinical &amp; staff training</li>
                    <li><i class="ico-wrap"><svg class="ico"><use href="#i-support"></use></svg></i>Ongoing business support</li>
                </ul>
            </div>
        </section><?php endif; ?>
</main>
<?php get_footer();
