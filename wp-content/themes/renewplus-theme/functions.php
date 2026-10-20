<?php
if (!defined('ABSPATH')) {
    exit;
}

require_once get_template_directory() . '/inc/media-assets.php';
require_once get_template_directory() . '/inc/home-options.php';
require_once get_template_directory() . '/inc/treatment-samples.php';
require_once get_template_directory() . '/inc/clinic-page.php';

function renewplus_defaults()
{
    return array_merge(array(
        'renewplus_primary_color' => '#0a4a88',
        'renewplus_secondary_color' => '#b8d8f0',
        'renewplus_content_width' => 1200,
    ), renewplus_home_defaults());
}
function renewplus_get_default($key)
{
    $defaults = renewplus_defaults();
    return isset($defaults[$key]) ? $defaults[$key] : '';
}
function renewplus_setup()
{
    load_theme_textdomain('renewplus', get_template_directory() . '/languages');
    add_theme_support('title-tag');
    add_theme_support('post-thumbnails');
    add_post_type_support('page', 'excerpt');
    add_theme_support('custom-logo', array('height' => 100, 'width' => 300, 'flex-height' => true, 'flex-width' => true));
    add_theme_support('customize-selective-refresh-widgets');
    add_theme_support('html5', array('search-form', 'comment-form', 'comment-list', 'gallery', 'caption', 'style', 'script'));
    register_nav_menus(array('primary' => 'Header Navigation', 'footer' => 'Footer Navigation', 'footer_hair' => 'Footer Hair Treatments', 'footer_skin' => 'Footer Skin Treatments', 'footer_quick' => 'Footer Quick Links'));
}
add_action('after_setup_theme', 'renewplus_setup');

function renewplus_enqueue_assets()
{
    $uri = get_template_directory_uri();
    $dir = get_template_directory();
    $css = array('fonts.css', 'style.css', 'pages.css', 'effects.css', 'home2.css');
    foreach ($css as $file) {
        if (file_exists($dir . '/css/' . $file))
            wp_enqueue_style('renewplus-' . sanitize_key($file), renewplus_css_url($file), array(), null);
    }
    if (is_page_template('page-about.php') && file_exists($dir . '/css/about.css')) {
        wp_enqueue_style('renewplus-about', renewplus_css_url('about.css'), array(), null);
        if (file_exists($dir . '/js/about.js'))
            wp_enqueue_script('renewplus-about', $uri . '/js/about.js', array(), filemtime($dir . '/js/about.js'), true);
    }
    if (is_page_template('page-gallery.php') && file_exists($dir . '/js/gallery.js'))
        wp_enqueue_script('renewplus-gallery', $uri . '/js/gallery.js', array(), filemtime($dir . '/js/gallery.js'), true);
    if (is_page_template('page-blogs.php') && file_exists($dir . '/js/blogs.js'))
        wp_enqueue_script('renewplus-blogs', $uri . '/js/blogs.js', array(), filemtime($dir . '/js/blogs.js'), true);
    if (is_page_template('page-clinics.php')) {
        wp_enqueue_style('renewplus-leaflet', $uri . '/css/leaflet.css', array(), filemtime($dir . '/css/leaflet.css'));
        wp_enqueue_style('renewplus-locations', renewplus_css_url('locations.css'), array('renewplus-leaflet'), null);
        wp_enqueue_script('renewplus-leaflet', $uri . '/js/vendor/leaflet.js', array(), filemtime($dir . '/js/vendor/leaflet.js'), true);
        wp_enqueue_script('renewplus-clinics', $uri . '/js/clinics.js', array('renewplus-leaflet'), filemtime($dir . '/js/clinics.js'), true);
    }
    if (is_singular('renewplus_clinic')) {
        wp_enqueue_style('renewplus-leaflet', $uri . '/css/leaflet.css', array(), filemtime($dir . '/css/leaflet.css'));
        wp_enqueue_style('renewplus-locations', renewplus_css_url('locations.css'), array('renewplus-leaflet'), null);
        wp_enqueue_script('renewplus-leaflet', $uri . '/js/vendor/leaflet.js', array(), filemtime($dir . '/js/vendor/leaflet.js'), true);
        wp_enqueue_script('renewplus-clinic-single', $uri . '/js/clinic-single.js', array('renewplus-leaflet'), filemtime($dir . '/js/clinic-single.js'), true);
    }
    $js = array('script.js', 'nav.js', 'fx.js', 'journey.js', 'clinic-carousel.js', 'treatment-carousel.js');
    foreach ($js as $file) {
        if (file_exists($dir . '/js/' . $file))
            wp_enqueue_script('renewplus-' . sanitize_key($file), $uri . '/js/' . $file, array(), filemtime($dir . '/js/' . $file), true);
    }
    $primary = get_theme_mod('renewplus_primary_color', renewplus_get_default('renewplus_primary_color'));
    $secondary = get_theme_mod('renewplus_secondary_color', renewplus_get_default('renewplus_secondary_color'));
    $width = absint(get_theme_mod('renewplus_content_width', 1200));
    $custom = ':root{--renewplus-primary:' . sanitize_hex_color($primary) . ';--renewplus-secondary:' . sanitize_hex_color($secondary) . ';--renewplus-content-width:' . max(800, min(1600, $width)) . 'px}';
    $custom .= '.journey-line{--rail-scale:' . (absint(rp_val('rp_j_size')) / 100) . ';--smile-scale:' . (absint(rp_val('rp_j_final_size')) / 100) . ';--rail-color:' . sanitize_hex_color(rp_val('rp_j_ring')) . ';--heart-color:' . sanitize_hex_color(rp_val('rp_j_heart')) . '}';
    wp_add_inline_style('renewplus-effectscss', $custom);
    wp_localize_script('renewplus-journeyjs', 'renewplusJourney', array(
        'faces' => array(rp_smiley_url('rp_jf_1'), rp_smiley_url('rp_jf_2'), rp_smiley_url('rp_jf_3')),
        'pre' => rp_smiley_url('rp_jf_0'),
        'final' => rp_smiley_url('rp_jf_4'),
        'hearts' => rp_on('rp_j_hearts_on') ? 1 : 0,
        'animate' => rp_on('rp_j_animate') ? 1 : 0,
    ));
}
add_action('wp_enqueue_scripts', 'renewplus_enqueue_assets');

/* Blog posts: optional external article URL. When set, the Blogs page links out to it instead of the post. */
function renewplus_blog_url_meta_box()
{
    add_meta_box('renewplus_blog_url', 'External article link', function ($post) {
        wp_nonce_field('renewplus_save_blog_url', 'renewplus_blog_url_nonce');
        echo '<p><input class="large-text" type="url" name="_renewplus_blog_url" value="' . esc_attr(get_post_meta($post->ID, '_renewplus_blog_url', true)) . '" placeholder="https://"></p><p class="description">Optional. Leave empty to open this post on the site.</p>';
    }, 'post', 'side');
}
add_action('add_meta_boxes_post', 'renewplus_blog_url_meta_box');
add_action('save_post_post', function ($post_id) {
    if (!isset($_POST['renewplus_blog_url_nonce']) || !wp_verify_nonce($_POST['renewplus_blog_url_nonce'], 'renewplus_save_blog_url') || !current_user_can('edit_post', $post_id))
        return;
    $url = isset($_POST['_renewplus_blog_url']) ? esc_url_raw(wp_unslash($_POST['_renewplus_blog_url'])) : '';
    if ($url)
        update_post_meta($post_id, '_renewplus_blog_url', $url);
    else
        delete_post_meta($post_id, '_renewplus_blog_url');
});

function renewplus_service_page_meta_box($post_type, $post)
{
    if ($post_type !== 'page' || in_array(get_post_meta($post->ID, '_wp_page_template', true), array('page-about.php', 'page-treatment-list.php'), true))
        return;
    add_meta_box('renewplus_service_page_content', 'Service Page Content', 'renewplus_render_service_page_meta_box', 'page', 'normal', 'high');
}
add_action('add_meta_boxes', 'renewplus_service_page_meta_box', 10, 2);

function renewplus_render_service_page_meta_box($post)
{
    $template = get_post_meta($post->ID, '_wp_page_template', true);
    if ($template !== 'page-treatment-details.php') {
        echo '<p>These fields apply to the <strong>Renew Plus Treatment Details</strong> template. Choose that template in the page settings, then click <strong>Update</strong> and reload this screen to edit the content here.</p>';
        return;
    }
    $current_slug = get_post_meta($post->ID, '_renewplus_service_sample_slug', true) ?: 'prp-treatment';
    $defaults = renewplus_service_page_defaults($current_slug);
    $value = function ($key) use ($post, $defaults) {
        return renewplus_service_page_value($post->ID, $key, $defaults); };
    $enabled = function ($section) use ($post) {
        return renewplus_service_page_enabled($post->ID, $section); };
    wp_nonce_field('renewplus_save_service_page', 'renewplus_service_page_nonce');
    $field = function ($key, $label, $type = 'text', $help = '') use ($value) {
        $name = '_renewplus_service_' . $key;
        $val = $value($key);
        echo '<p><label for="' . esc_attr($name) . '"><strong>' . esc_html($label) . '</strong></label>';
        if ($type === 'textarea')
            echo '<textarea class="large-text" rows="4" id="' . esc_attr($name) . '" name="' . esc_attr($name) . '">' . esc_textarea($val) . '</textarea>';
        else
            echo '<input class="large-text" type="' . esc_attr($type) . '" id="' . esc_attr($name) . '" name="' . esc_attr($name) . '" value="' . esc_attr($val) . '">';
        if ($help)
            echo '<span class="description">' . esc_html($help) . '</span>';
        echo '</p>';
    };
    echo '<p class="description">All sections are visible by default. Untick a section to hide it. The selected source sample supplies defaults until you save your own values.</p>';
    echo '<p><label for="_renewplus_service_sample_slug"><strong>Seed content from source HTML</strong></label><select id="_renewplus_service_sample_slug" name="_renewplus_service_sample_slug">';
    foreach (renewplus_treatment_samples() as $sample)
        echo '<option value="' . esc_attr($sample['slug']) . '" ' . selected($current_slug, $sample['slug'], false) . '>' . esc_html($sample['title']) . '</option>';
    echo '</select><span class="description">Select a treatment, then save/update to load its default seed values into this page.</span></p>';
    echo '<hr><h3>Hero <label style="font-weight:normal;font-size:12px"><input type="checkbox" name="_renewplus_service_show_hero" value="1" ' . checked($enabled('hero'), true, false) . '> Show section</label></h3>';
    $field('hero_eyebrow', 'Eyebrow');
    $field('hero_title', 'Title');
    $field('hero_description', 'Description', 'textarea');
    $field('hero_image', 'Hero image URL', 'url');
    echo '<hr><h3>Quick facts <label style="font-weight:normal;font-size:12px"><input type="checkbox" name="_renewplus_service_show_facts" value="1" ' . checked($enabled('facts'), true, false) . '> Show section</label></h3>';
    $field('facts', 'Facts', 'textarea', 'One fact per line: Label | Value');
    echo '<hr><h3>Overview <label style="font-weight:normal;font-size:12px"><input type="checkbox" name="_renewplus_service_show_overview" value="1" ' . checked($enabled('overview'), true, false) . '> Show section</label></h3>';
    $field('overview_heading', 'Heading (empty = "What is …?")');
    $field('overview', 'Overview', 'textarea');
    echo '<hr><h3>Procedure <label style="font-weight:normal;font-size:12px"><input type="checkbox" name="_renewplus_service_show_procedure" value="1" ' . checked($enabled('procedure'), true, false) . '> Show section</label></h3>';
    $field('procedure_heading', 'Heading (empty = "How … works")');
    $field('procedure', 'Procedure steps', 'textarea', 'One step per row.');
    echo '<hr><h3>Suitability &amp; benefits <label style="font-weight:normal;font-size:12px"><input type="checkbox" name="_renewplus_service_show_benefits" value="1" ' . checked($enabled('benefits'), true, false) . '> Show section</label></h3>';
    $field('candidates', 'Suitable candidates', 'textarea');
    $field('candidates_note', 'Note under candidates (empty = default disclaimer)', 'textarea');
    $field('benefits', 'Benefits', 'textarea', 'One benefit per row.');
    echo '<hr><h3>FAQs <label style="font-weight:normal;font-size:12px"><input type="checkbox" name="_renewplus_service_show_faqs" value="1" ' . checked($enabled('faqs'), true, false) . '> Show section</label></h3>';
    $field('faqs', 'Frequently asked questions', 'textarea', 'One FAQ per line: Question | Answer');
    echo '<hr><h3>Compare table <label style="font-weight:normal;font-size:12px"><input type="checkbox" name="_renewplus_service_show_compare" value="1" ' . checked($enabled('compare'), true, false) . '> Show section</label></h3>';
    $field('compare_title', 'Heading (empty = default)');
    echo '<p class="description">The table lists the treatments of the same category from Renew Plus Core &rarr; Treatments.</p>';
    echo '<hr><h3>Related treatments <label style="font-weight:normal;font-size:12px"><input type="checkbox" name="_renewplus_service_show_related" value="1" ' . checked($enabled('related'), true, false) . '> Show section</label></h3>';
    $field('related_title', 'Heading (empty = default)');
    renewplus_service_editor_script();
}
function renewplus_service_editor_script()
{
    wp_enqueue_media();
    echo <<<'JS'
<style>.rp-rep{margin:6px 0}.rp-rep-row{display:flex;gap:6px;margin-bottom:6px;align-items:flex-start}.rp-rep-row input,.rp-rep-row textarea{flex:1}.rp-rep-row textarea{min-height:40px}.rp-hero-prev{display:block;max-width:260px;max-height:150px;margin:6px 0;border-radius:6px}</style>
<script>jQuery(function($){
var P='#_renewplus_service_';
var hero=$(P+'hero_image');
if(hero.length){var prev=$('<img class="rp-hero-prev" alt="">').attr('src',hero.val()).insertAfter(hero);
hero.on('input',function(){prev.attr('src',this.value)});
$('<button type="button" class="button">Select from Media</button>').insertAfter(hero).on('click',function(){var f=wp.media({title:'Select hero image',multiple:false,library:{type:'image'}});f.on('select',function(){var a=f.state().get('selection').first().toJSON();hero.val(a.url);prev.attr('src',a.url)});f.open()})}
function repeater(key,pair,ph){
 var ta=$(P+key); if(!ta.length) return; var box=$('<div class="rp-rep"></div>').insertAfter(ta); ta.hide();
 function sync(){var out=[];box.find('.rp-rep-row').each(function(){var v=$(this).find('.a').map(function(){return $(this).val().replace(/\|/g,'/').replace(/\s*\n\s*/g,' ').trim()}).get();if(v[0])out.push(pair?v[0]+' | '+(v[1]||''):v[0])});ta.val(out.join('\n'))}
 function add(a,b){var r=$('<div class="rp-rep-row"></div>');r.append($('<input type="text" class="a" placeholder="'+ph[0]+'">').val(a||''));
  if(pair)r.append($('<textarea class="a" placeholder="'+ph[1]+'"></textarea>').val(b||''));
  r.append($('<button type="button" class="button">Remove</button>').on('click',function(){r.remove();sync()}));box.append(r)}
 ta.val().split(/\r?\n/).forEach(function(l){l=l.trim();if(!l)return;var i=l.indexOf('|');pair?add(i<0?l:l.slice(0,i).trim(),i<0?'':l.slice(i+1).trim()):add(l)});
 box.on('input','.a',sync);
 $('<button type="button" class="button">+ Add</button>').insertAfter(box).on('click',function(){add();});
}
repeater('facts',true,['Label','Value']);repeater('procedure',false,['Step description']);repeater('benefits',false,['Benefit']);repeater('faqs',true,['Question','Answer']);
});</script>
JS;
}

function renewplus_save_service_page_meta($post_id, $post)
{
    if ($post->post_type !== 'page' || !isset($_POST['renewplus_service_page_nonce']) || !wp_verify_nonce(sanitize_text_field(wp_unslash($_POST['renewplus_service_page_nonce'])), 'renewplus_save_service_page'))
        return;
    if (defined('DOING_AUTOSAVE') && DOING_AUTOSAVE || wp_is_post_revision($post_id) || !current_user_can('edit_post', $post_id))
        return;
    $keys = array('sample_slug' => 'key', 'hero_eyebrow' => 'text', 'hero_title' => 'text', 'hero_description' => 'textarea', 'hero_image' => 'url', 'facts' => 'textarea', 'overview' => 'textarea', 'procedure' => 'textarea', 'candidates' => 'textarea', 'benefits' => 'textarea', 'faqs' => 'textarea', 'overview_heading' => 'text', 'procedure_heading' => 'text', 'compare_title' => 'text', 'related_title' => 'text', 'candidates_note' => 'text');
    $new_sample = isset($_POST['_renewplus_service_sample_slug']) ? sanitize_key(wp_unslash($_POST['_renewplus_service_sample_slug'])) : '';
    $old_sample = get_post_meta($post_id, '_renewplus_service_sample_slug', true);
    $seed = $new_sample && $new_sample !== $old_sample ? renewplus_service_page_defaults($new_sample) : array();
    foreach ($keys as $key => $type) {
        $name = '_renewplus_service_' . $key;
        if (!isset($_POST[$name]))
            continue;
        $raw = isset($seed[$key]) ? $seed[$key] : wp_unslash($_POST[$name]);
        $clean = $type === 'url' ? esc_url_raw($raw) : ($type === 'textarea' ? sanitize_textarea_field($raw) : ($type === 'key' ? sanitize_key($raw) : sanitize_text_field($raw)));
        update_post_meta($post_id, $name, $clean);
    }
    foreach (array('hero', 'facts', 'overview', 'procedure', 'benefits', 'faqs', 'compare', 'related') as $section)
        update_post_meta($post_id, '_renewplus_service_show_' . $section, isset($_POST['_renewplus_service_show_' . $section]) ? '1' : '0');
}
add_action('save_post_page', 'renewplus_save_service_page_meta', 10, 2);

function renewplus_about_defaults()
{
    return array(
        'hero_eyebrow' => 'ABOUT RENEW PLUS',
        'hero_title' => 'Restoring hair. Renewing confidence.',
        'hero_description' => 'Personalised hair and skin treatments for men and women across Tamil Nadu and Bengaluru.',
        'story_eyebrow' => 'OUR SUCCESS STORY',
        'story_title' => 'Safe, effective, personalised care',
        'story_text' => 'Renew Plus Hair and Skin Care provides personalised hair and skin treatments for men and women across Tamil Nadu and Bengaluru, with a focus on safe, effective results that enhance confidence.\n\nFrom hair transplant, PRP and GFC therapy to laser care, skin rejuvenation and acne & scar treatment, every plan is built around your scalp, your skin and your goals.',
        'quote' => 'Our promise is simple — natural results, delivered with care you can trust.',
        'members_eyebrow' => 'OUR TEAM',
        'members_title' => 'Meet the experts behind your results',
        'members_description' => '',
        'founder_name' => 'Mr. Lokesh Balakrishnan',
        'founder_role' => 'Founder',
        'cofounder_name' => 'Mrs. Divya Rajendran',
        'cofounder_role' => 'Co-Founder',
        'stat_1' => '10+|Years in Hair Transplantation',
        'stat_2' => '25K+|Satisfied Clients',
        'stat_3' => '13|Clinic Locations',
        'stat_4' => '98%|Client Review Rating',
        'mission' => 'To deliver safe, effective and personalised treatments that enhance confidence and promote healthy, radiant skin and hair.',
        'vision' => 'To make advanced hair restoration accessible to more people, built on medical excellence, ethical standards and the trust of our patients.',
        'values' => 'Natural-looking results, scientifically proven techniques, strict safety standards and honest consultations at every clinic.',
        'roadmap_title' => 'Roadmap of Our Branches',
        'roadmap_description' => '11 clinics across Tamil Nadu, Puducherry and Bengaluru — and Thenkasi opening soon.',
        'partner_title' => 'Partner With Us',
        'partner_text' => 'Open a Renew Plus clinic in your city. We provide the brand, clinical training, technology and ongoing operational support.',
    );
}
function renewplus_about_value($page_id, $key, $defaults)
{
    $value = get_post_meta($page_id, '_renewplus_about_' . $key, true);
    return $value === '' ? ($defaults[$key] ?? '') : $value;
}
function renewplus_about_enabled($page_id, $section)
{
    $value = get_post_meta($page_id, '_renewplus_about_show_' . $section, true);
    return $value === '' || $value === '1';
}
function renewplus_about_branches()
{
    return array(array('madurai', 'Madurai', 'Tamil Nadu'), array('chennai', 'Chennai', 'Tamil Nadu'), array('thiruvallur', 'Thiruvallur', 'Tamil Nadu'), array('thanjavur', 'Thanjavur', 'Tamil Nadu'), array('salem', 'Salem', 'Tamil Nadu'), array('karaikal', 'Karaikal', 'Puducherry'), array('coimbatore', 'Coimbatore', 'Tamil Nadu'), array('tirunelveli', 'Tirunelveli', 'Tamil Nadu'), array('bengaluru', 'Bengaluru', 'Karnataka'), array('trichy', 'Trichy', 'Tamil Nadu'), array('tiruppur', 'Tiruppur', 'Tamil Nadu'), array('thenkasi', 'Thenkasi', 'Tamil Nadu'), array('your-city', 'Your city?', 'Next opportunity'));
}
function renewplus_about_branch($page_id, $i)
{
    $branches = renewplus_about_branches();
    $d = $branches[$i];
    $name = get_post_meta($page_id, '_renewplus_about_branch_' . $i . '_name', true);
    $state = get_post_meta($page_id, '_renewplus_about_branch_' . $i . '_state', true);
    $image_id = absint(get_post_meta($page_id, '_renewplus_about_branch_' . $i . '_image', true));
    $image = $image_id ? wp_get_attachment_url($image_id) : '';
    return array('slug' => $d[0], 'name' => $name !== '' ? $name : $d[1], 'state' => $state !== '' ? $state : $d[2], 'image_id' => $image ? $image_id : 0, 'image' => $image ?: renewplus_asset_url('cities/' . $d[0] . '.png'));
}
function renewplus_about_roadmap($page_id)
{
    $list = array();
    $last = count(renewplus_about_branches()) - 1;
    foreach (array_keys(renewplus_about_branches()) as $i) {
        if ($i < $last)
            $list[] = renewplus_about_branch($page_id, $i);
    }
    $extra = get_post_meta($page_id, '_renewplus_about_extra_branches', true);
    foreach (is_array($extra) ? $extra : array() as $e) {
        $id = absint($e['image'] ?? 0);
        $url = $id ? wp_get_attachment_url($id) : '';
        $list[] = array('slug' => sanitize_title($e['name']), 'name' => $e['name'], 'state' => $e['state'] ?? '', 'image_id' => $url ? $id : 0, 'image' => $url ?: renewplus_asset_url('cities/your-city.png'));
    }
    $list[] = renewplus_about_branch($page_id, $last);
    return $list;
}
function renewplus_about_members($page_id)
{
    $list = array();
    $saved = get_post_meta($page_id, '_renewplus_about_members', true);
    foreach (is_array($saved) ? $saved : array() as $m) {
        $id = absint($m['photo'] ?? 0);
        $url = $id ? wp_get_attachment_image_url($id, 'medium_large') : '';
        $words = preg_split('/\s+/', trim(preg_replace('/^(Dr|Mr|Mrs|Ms|Miss)\.?\s+/i', '', $m['name'])));
        $initials = strtoupper(mb_substr($words[0], 0, 1) . (count($words) > 1 ? mb_substr(end($words), 0, 1) : ''));
        $list[] = array('name' => $m['name'], 'role' => $m['role'] ?? '', 'bio' => $m['bio'] ?? '', 'photo_id' => $url ? $id : 0, 'photo' => $url ?: '', 'initials' => $initials);
    }
    return $list;
}
function renewplus_awards_stats_defaults()
{
    return array(
        'stat_1' => '10+|Awards Won',
        'stat_2' => '1,000+|Satisfied Clients',
        'stat_3' => '98%|Client Review Rating',
        'stat_4' => '90–95%|Graft Survival Rate',
    );
}
function renewplus_awards_stats_value($page_id, $key)
{
    $value = get_post_meta($page_id, '_renewplus_awards_' . $key, true);
    $defaults = renewplus_awards_stats_defaults();
    return $value === '' ? ($defaults[$key] ?? '') : $value;
}
function renewplus_awards_stats_enabled($page_id)
{
    return get_post_meta($page_id, '_renewplus_awards_show_stats', true) !== '0';
}
function renewplus_awards_page_meta_box($post_type, $post)
{
    if ($post_type === 'page' && get_post_meta($post->ID, '_wp_page_template', true) === 'page-awards.php')
        add_meta_box('renewplus_awards_page_content', 'Awards Page Statistics', 'renewplus_render_awards_page_meta_box', 'page', 'normal', 'high');
}
add_action('add_meta_boxes', 'renewplus_awards_page_meta_box', 10, 2);
function renewplus_render_awards_page_meta_box($post)
{
    wp_nonce_field('renewplus_save_awards_page', 'renewplus_awards_page_nonce');
    echo '<p><label><input type="checkbox" name="_renewplus_awards_show_stats" value="1" ' . checked(renewplus_awards_stats_enabled($post->ID), true, false) . '> Show awards statistics</label></p>';
    echo '<p class="description">These statistics are separate from the About page. Format each as Number | Label.</p>';
    for ($i = 1; $i <= 4; $i++) {
        $key = 'stat_' . $i;
        $name = '_renewplus_awards_' . $key;
        echo '<p><label for="' . esc_attr($name) . '"><strong>Statistic ' . $i . '</strong></label><input class="large-text" type="text" id="' . esc_attr($name) . '" name="' . esc_attr($name) . '" value="' . esc_attr(renewplus_awards_stats_value($post->ID, $key)) . '"></p>';
    }
}
function renewplus_save_awards_page_meta($post_id, $post)
{
    if ($post->post_type !== 'page' || !isset($_POST['renewplus_awards_page_nonce']) || !wp_verify_nonce(sanitize_text_field(wp_unslash($_POST['renewplus_awards_page_nonce'])), 'renewplus_save_awards_page') || (defined('DOING_AUTOSAVE') && DOING_AUTOSAVE) || wp_is_post_revision($post_id) || !current_user_can('edit_post', $post_id))
        return;
    for ($i = 1; $i <= 4; $i++) {
        $key = '_renewplus_awards_stat_' . $i;
        if (isset($_POST[$key]))
            update_post_meta($post_id, $key, sanitize_text_field(wp_unslash($_POST[$key])));
    }
    update_post_meta($post_id, '_renewplus_awards_show_stats', isset($_POST['_renewplus_awards_show_stats']) ? '1' : '0');
}
add_action('save_post_page', 'renewplus_save_awards_page_meta', 10, 2);
function renewplus_about_page_meta_box($post_type, $post)
{
    if ($post_type === 'page' && get_post_meta($post->ID, '_wp_page_template', true) === 'page-about.php')
        add_meta_box('renewplus_about_page_content', 'About Page Content', 'renewplus_render_about_page_meta_box', 'page', 'normal', 'high');
}
add_action('add_meta_boxes', 'renewplus_about_page_meta_box', 10, 2);
function renewplus_render_about_page_meta_box($post)
{
    $defaults = renewplus_about_defaults();
    $value = function ($key) use ($post, $defaults) {
        return renewplus_about_value($post->ID, $key, $defaults); };
    $enabled = function ($key) use ($post) {
        return renewplus_about_enabled($post->ID, $key); };
    wp_nonce_field('renewplus_save_about_page', 'renewplus_about_page_nonce');
    $field = function ($key, $label, $textarea = false, $help = '') use ($value) {
        $name = '_renewplus_about_' . $key;
        echo '<p><label for="' . esc_attr($name) . '"><strong>' . esc_html($label) . '</strong></label>' . ($textarea ? '<textarea class="large-text" rows="4" id="' . esc_attr($name) . '" name="' . esc_attr($name) . '">' . esc_textarea($value($key)) . '</textarea>' : '<input class="large-text" type="text" id="' . esc_attr($name) . '" name="' . esc_attr($name) . '" value="' . esc_attr($value($key)) . '">') . ($help ? '<span class="description">' . esc_html($help) . '</span>' : '') . '</p>'; };
    echo '<p class="description">These fields are prefilled from the Renew Plus source template. Each section can be hidden without deleting its content.</p>';
    foreach (array('hero' => 'Hero', 'story' => 'Story and founders', 'members' => 'Team members', 'stats' => 'Statistics', 'mission' => 'Mission, vision and values', 'roadmap' => 'Branch roadmap', 'awards' => 'Awards', 'partner' => 'Partner call to action') as $section => $label) {
        echo '<hr><h3>' . esc_html($label) . ' <label style="font-weight:normal;font-size:12px"><input type="checkbox" name="_renewplus_about_show_' . esc_attr($section) . '" value="1" ' . checked($enabled($section), true, false) . '> Show section</label></h3>';
        if ($section === 'hero') {
            $field('hero_eyebrow', 'Eyebrow');
            $field('hero_title', 'Title');
            $field('hero_description', 'Description', true);
        }
        if ($section === 'story') {
            $field('founder_name', 'Founder name');
            $field('founder_role', 'Founder role');
            $field('cofounder_name', 'Co-founder name');
            $field('cofounder_role', 'Co-founder role');
            $field('story_eyebrow', 'Eyebrow');
            $field('story_title', 'Story title');
            $field('story_text', 'Story text', true);
            $field('quote', 'Quote', true);
        }
        if ($section === 'members') {
            $field('members_eyebrow', 'Eyebrow');
            $field('members_title', 'Title');
            $field('members_description', 'Description', true);
            renewplus_render_member_fields($post->ID);
        }
        if ($section === 'stats') {
            for ($i = 1; $i <= 4; $i++)
                $field('stat_' . $i, 'Statistic ' . $i, false, 'Format: Number | Label');
        }
        if ($section === 'mission') {
            $field('mission', 'Mission', true);
            $field('vision', 'Vision', true);
            $field('values', 'Values', true);
        }
        if ($section === 'roadmap') {
            $field('roadmap_title', 'Title');
            $field('roadmap_description', 'Description', true);
            renewplus_render_branch_fields($post->ID);
        }
        if ($section === 'partner') {
            $field('partner_title', 'Title');
            $field('partner_text', 'Description', true);
        }
    }
}
function renewplus_render_branch_fields($page_id)
{
    wp_enqueue_media();
    echo '<p><strong>Roadmap branches</strong><br><span class="description">Edit the name, state and image of each stop. Reset an image to use the default.</span></p>';
    echo '<table class="widefat striped" id="renewplus-branches"><thead><tr><th>#</th><th>Image</th><th>Name</th><th>State / note</th></tr></thead><tbody>';
    foreach (renewplus_about_branches() as $i => $d) {
        $b = renewplus_about_branch($page_id, $i);
        $p = '_renewplus_about_branch_' . $i;
        echo '<tr data-default="' . esc_url(renewplus_asset_url('cities/' . $d[0] . '.png')) . '"><td>' . ($i + 1) . '</td><td><img src="' . esc_url($b['image']) . '" alt="" style="width:56px;height:56px;object-fit:contain;display:block;margin-bottom:4px">';
        echo '<input type="hidden" name="' . $p . '_image" value="' . esc_attr($b['image_id'] ?: '') . '"><button type="button" class="button button-small rp-branch-pick">Select</button> <button type="button" class="button button-small rp-branch-clear">Reset</button></td>';
        echo '<td><input type="text" class="regular-text" name="' . $p . '_name" value="' . esc_attr($b['name']) . '"></td><td><input type="text" class="regular-text" name="' . $p . '_state" value="' . esc_attr($b['state']) . '"></td></tr>';
    }
    $extra = get_post_meta($page_id, '_renewplus_about_extra_branches', true);
    $extra = is_array($extra) ? array_values($extra) : array();
    $row = function ($n, $e) {
        $id = absint($e['image'] ?? 0);
        $img = $id ? wp_get_attachment_url($id) : renewplus_asset_url('cities/your-city.png');
        $p = '_renewplus_about_extra[' . $n . ']';
        return '<tr class="rp-extra"><td>+</td><td><img src="' . esc_url($img) . '" data-default="' . esc_url(renewplus_asset_url('cities/your-city.png')) . '" alt="" style="width:56px;height:56px;object-fit:contain;display:block;margin-bottom:4px"><input type="hidden" name="' . $p . '[image]" value="' . esc_attr($id ?: '') . '"><button type="button" class="button button-small rp-branch-pick">Select</button> <button type="button" class="button button-small rp-branch-clear">Reset</button></td><td><input type="text" class="regular-text" name="' . $p . '[name]" value="' . esc_attr($e['name'] ?? '') . '" placeholder="New branch name"></td><td><input type="text" class="regular-text" name="' . $p . '[state]" value="' . esc_attr($e['state'] ?? '') . '" placeholder="State"> <button type="button" class="button button-small rp-branch-remove">Remove</button></td></tr>';
    };
    foreach ($extra as $n => $e)
        echo $row($n, $e);
    echo '</tbody></table><p><button type="button" class="button" id="rp-branch-add" data-next="' . count($extra) . '">+ Add branch</button> <span class="description">New branches appear before the final &ldquo;Your city?&rdquo; stop.</span></p><script type="text/template" id="rp-branch-tpl">' . str_replace('[0]', '[__N__]', $row(0, array())) . '</script><script>jQuery(function($){$("#rp-branch-add").on("click",function(){var n=$(this).data("next");$(this).data("next",n+1);$("#renewplus-branches tbody").append($("#rp-branch-tpl").html().replace(/__N__/g,n))});$("#renewplus-branches").on("click",".rp-branch-remove",function(){$(this).closest("tr").remove()}).on("click",".rp-branch-pick",function(){var row=$(this).closest("tr"),frame=wp.media({title:"Select branch image",multiple:false,library:{type:"image"}});frame.on("select",function(){var a=frame.state().get("selection").first().toJSON();row.find("input[type=hidden]").val(a.id);row.find("img").attr("src",a.url)});frame.open()}).on("click",".rp-branch-clear",function(){var row=$(this).closest("tr");row.find("input[type=hidden]").val("");var im=row.find("img");im.attr("src",im.data("default")||row.data("default"))})});</script>';
}
function renewplus_render_member_fields($page_id)
{
    wp_enqueue_media();
    $placeholder = 'data:image/svg+xml,' . rawurlencode('<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 64 64"><rect width="64" height="64" rx="8" fill="#e3edf5"/><circle cx="32" cy="25" r="11" fill="#9fb5c9"/><path d="M12 56c2-11 10-17 20-17s18 6 20 17" fill="#9fb5c9"/></svg>');
    $row = function ($n, $m) use ($placeholder) {
        $id = absint($m['photo_id'] ?? 0);
        $img = $id ? wp_get_attachment_image_url($id, 'thumbnail') : $placeholder;
        $p = '_renewplus_about_members[' . $n . ']';
        return '<tr class="rp-member"><td><img src="' . esc_url($img, array('http', 'https', 'data')) . '" data-default="' . esc_url($placeholder, array('data')) . '" alt="" style="width:64px;height:64px;object-fit:cover;border-radius:8px;display:block;margin-bottom:4px"><input type="hidden" name="' . $p . '[photo]" value="' . esc_attr($id ?: '') . '"><button type="button" class="button button-small rp-member-pick">Select</button> <button type="button" class="button button-small rp-member-clear">Reset</button></td>'
            . '<td><input type="text" class="regular-text" name="' . $p . '[name]" value="' . esc_attr($m['name'] ?? '') . '" placeholder="Name" style="margin-bottom:6px"><br><input type="text" class="regular-text" name="' . $p . '[role]" value="' . esc_attr($m['role'] ?? '') . '" placeholder="Role"></td>'
            . '<td><textarea class="large-text" rows="3" name="' . $p . '[bio]" placeholder="Short bio">' . esc_textarea($m['bio'] ?? '') . '</textarea></td>'
            . '<td><button type="button" class="button button-small rp-member-up" aria-label="Move up">&uarr;</button> <button type="button" class="button button-small rp-member-down" aria-label="Move down">&darr;</button><br><button type="button" class="button button-small button-link-delete rp-member-remove" style="margin-top:6px">Remove</button></td></tr>';
    };
    $members = renewplus_about_members($page_id);
    echo '<p><strong>Member cards</strong><br><span class="description">Cards without a name are skipped. Members without a photo show their initials. The section is hidden until at least one member is added.</span></p>';
    echo '<table class="widefat striped" id="renewplus-members"><thead><tr><th style="width:150px">Photo</th><th>Name &amp; role</th><th>Bio</th><th style="width:90px"></th></tr></thead><tbody>';
    foreach ($members as $n => $m)
        echo $row($n, $m);
    echo '</tbody></table><p><button type="button" class="button" id="rp-member-add" data-next="' . count($members) . '">+ Add member</button></p><script type="text/template" id="rp-member-tpl">' . str_replace('[0]', '[__N__]', $row(0, array())) . '</script><script>jQuery(function($){var t=$("#renewplus-members");$("#rp-member-add").on("click",function(){var n=$(this).data("next");$(this).data("next",n+1);t.find("tbody").append($("#rp-member-tpl").html().replace(/__N__/g,n));t.find("tbody tr:last input[type=text]:first").trigger("focus")});t.on("click",".rp-member-remove",function(){$(this).closest("tr").remove()}).on("click",".rp-member-up",function(){var r=$(this).closest("tr");r.prev().before(r)}).on("click",".rp-member-down",function(){var r=$(this).closest("tr");r.next().after(r)}).on("click",".rp-member-pick",function(){var row=$(this).closest("tr"),frame=wp.media({title:"Select member photo",multiple:false,library:{type:"image"}});frame.on("select",function(){var a=frame.state().get("selection").first().toJSON();row.find("input[type=hidden]").val(a.id);row.find("img").attr("src",(a.sizes&&a.sizes.thumbnail?a.sizes.thumbnail.url:a.url))});frame.open()}).on("click",".rp-member-clear",function(){var row=$(this).closest("tr"),im=row.find("img");row.find("input[type=hidden]").val("");im.attr("src",im.data("default"))})});</script>';
}
function renewplus_save_about_page_meta($post_id, $post)
{
    if ($post->post_type !== 'page' || !isset($_POST['renewplus_about_page_nonce']) || !wp_verify_nonce(sanitize_text_field(wp_unslash($_POST['renewplus_about_page_nonce'])), 'renewplus_save_about_page') || (defined('DOING_AUTOSAVE') && DOING_AUTOSAVE) || wp_is_post_revision($post_id) || !current_user_can('edit_post', $post_id))
        return;
    $text = array('hero_eyebrow', 'hero_title', 'founder_name', 'founder_role', 'cofounder_name', 'cofounder_role', 'story_eyebrow', 'story_title', 'members_eyebrow', 'members_title', 'stat_1', 'stat_2', 'stat_3', 'stat_4', 'roadmap_title', 'partner_title');
    $areas = array('hero_description', 'story_text', 'quote', 'members_description', 'mission', 'vision', 'values', 'roadmap_description', 'partner_text');
    foreach (array_merge($text, $areas) as $key)
        if (isset($_POST['_renewplus_about_' . $key]))
            update_post_meta($post_id, '_renewplus_about_' . $key, in_array($key, $areas, true) ? sanitize_textarea_field(wp_unslash($_POST['_renewplus_about_' . $key])) : sanitize_text_field(wp_unslash($_POST['_renewplus_about_' . $key])));
    if (isset($_POST['renewplus_about_page_nonce'])) {
        $extra = array();
        foreach (isset($_POST['_renewplus_about_extra']) && is_array($_POST['_renewplus_about_extra']) ? wp_unslash($_POST['_renewplus_about_extra']) : array() as $e) {
            $name = sanitize_text_field($e['name'] ?? '');
            if ($name === '')
                continue;
            $extra[] = array('name' => $name, 'state' => sanitize_text_field($e['state'] ?? ''), 'image' => absint($e['image'] ?? 0));
        }
        update_post_meta($post_id, '_renewplus_about_extra_branches', $extra);
        $members = array();
        foreach (isset($_POST['_renewplus_about_members']) && is_array($_POST['_renewplus_about_members']) ? wp_unslash($_POST['_renewplus_about_members']) : array() as $m) {
            $name = sanitize_text_field($m['name'] ?? '');
            if ($name === '')
                continue;
            $members[] = array('name' => $name, 'role' => sanitize_text_field($m['role'] ?? ''), 'bio' => sanitize_textarea_field($m['bio'] ?? ''), 'photo' => absint($m['photo'] ?? 0));
        }
        update_post_meta($post_id, '_renewplus_about_members', $members);
    }
    foreach (array_keys(renewplus_about_branches()) as $i) {
        $p = '_renewplus_about_branch_' . $i;
        foreach (array('name', 'state') as $f)
            if (isset($_POST[$p . '_' . $f]))
                update_post_meta($post_id, $p . '_' . $f, sanitize_text_field(wp_unslash($_POST[$p . '_' . $f])));
        if (isset($_POST[$p . '_image']))
            update_post_meta($post_id, $p . '_image', absint($_POST[$p . '_image']));
    }
    foreach (array('hero', 'story', 'members', 'stats', 'mission', 'roadmap', 'awards', 'partner') as $section)
        update_post_meta($post_id, '_renewplus_about_show_' . $section, isset($_POST['_renewplus_about_show_' . $section]) ? '1' : '0');
}
add_action('save_post_page', 'renewplus_save_about_page_meta', 10, 2);

/* Editable call-to-action band (treatment list pages). Buttons use data-book to open the enquiry popup. */
function renewplus_cta_defaults()
{
    return array('heading' => 'Ready to start your renewal?', 'text' => 'Book a consultation and our specialists will build a plan around your hair, your skin and your goals.', 'primary' => 'Book Consultation', 'secondary' => '');
}
function renewplus_cta_value($page_id, $key)
{
    $v = get_post_meta($page_id, '_renewplus_cta_' . $key, true);
    $d = renewplus_cta_defaults();
    return $v === '' ? $d[$key] : $v;
}
function renewplus_cta_band($page_id)
{
    if (get_post_meta($page_id, '_renewplus_cta_show', true) === '0')
        return;
    $phone = class_exists('RenewPlus_Core') ? RenewPlus_Core::contact_phone() : '+91 90800 86365';
    $second = renewplus_cta_value($page_id, 'secondary') ?: 'Call ' . $phone;
    echo '<section class="pg-cta" id="consultation"><div class="inner pg-cta-inner reveal"><div><h2>' . esc_html(renewplus_cta_value($page_id, 'heading')) . '</h2><p>' . esc_html(renewplus_cta_value($page_id, 'text')) . '</p></div><div class="pg-cta-actions"><a class="btn btn-primary" href="' . esc_url(home_url('/#contact')) . '" data-book>' . esc_html(renewplus_cta_value($page_id, 'primary')) . ' <span>&rarr;</span></a><a class="btn btn-light" href="tel:' . esc_attr(preg_replace('/[^\d+]/', '', $phone)) . '">' . esc_html($second) . '</a></div></div></section>';
}
function renewplus_cta_meta_box($post_type, $post)
{
    if ($post_type === 'renewplus_clinic')
        add_meta_box('renewplus_cta_band', 'Call-to-action Band', 'renewplus_render_cta_meta_box', 'renewplus_clinic', 'normal', 'default');
    if ($post_type === 'page' && in_array(get_post_meta($post->ID, '_wp_page_template', true), array('page-treatment-list.php', 'page-treatment-details.php'), true))
        add_meta_box('renewplus_cta_band', 'Call-to-action Band', 'renewplus_render_cta_meta_box', 'page', 'normal', 'default');
}
add_action('add_meta_boxes', 'renewplus_cta_meta_box', 10, 2);
function renewplus_render_cta_meta_box($post)
{
    wp_nonce_field('renewplus_save_cta', 'renewplus_cta_nonce');
    $show = get_post_meta($post->ID, '_renewplus_cta_show', true) !== '0';
    echo '<p><label><input type="checkbox" name="_renewplus_cta_show" value="1" ' . checked($show, true, false) . '> Show this band</label></p>';
    $rows = array('heading' => array('Heading', false), 'text' => array('Text', true), 'primary' => array('Primary button text (opens the enquiry popup)', false), 'secondary' => array('Second button text (empty = "Call" + phone from Contact Details)', false));
    foreach ($rows as $k => $r) {
        $n = '_renewplus_cta_' . $k;
        $v = renewplus_cta_value($post->ID, $k);
        if ($k === 'secondary' && $v === '')
            $v = '';
        echo '<p><label for="' . esc_attr($n) . '"><strong>' . esc_html($r[0]) . '</strong></label>' . ($r[1] ? '<textarea class="large-text" rows="3" id="' . esc_attr($n) . '" name="' . esc_attr($n) . '">' . esc_textarea($v) . '</textarea>' : '<input class="large-text" type="text" id="' . esc_attr($n) . '" name="' . esc_attr($n) . '" value="' . esc_attr($v) . '">') . '</p>';
    }
}
function renewplus_save_cta_meta($post_id, $post)
{
    if (!in_array($post->post_type, array('page', 'renewplus_clinic'), true) || !isset($_POST['renewplus_cta_nonce']) || !wp_verify_nonce(sanitize_text_field(wp_unslash($_POST['renewplus_cta_nonce'])), 'renewplus_save_cta') || (defined('DOING_AUTOSAVE') && DOING_AUTOSAVE) || wp_is_post_revision($post_id) || !current_user_can('edit_post', $post_id))
        return;
    foreach (array('heading' => 'text', 'text' => 'area', 'primary' => 'text', 'secondary' => 'text') as $k => $t)
        if (isset($_POST['_renewplus_cta_' . $k])) {
            $raw = wp_unslash($_POST['_renewplus_cta_' . $k]);
            update_post_meta($post_id, '_renewplus_cta_' . $k, $t === 'area' ? sanitize_textarea_field($raw) : sanitize_text_field($raw));
        }
    update_post_meta($post_id, '_renewplus_cta_show', isset($_POST['_renewplus_cta_show']) ? '1' : '0');
}
add_action('save_post_page', 'renewplus_save_cta_meta', 10, 2);
add_action('save_post_renewplus_clinic', 'renewplus_save_cta_meta', 10, 2);
/* Login: branded wp-login.php, and failed front-end logins return to the /login/ page. */
function renewplus_login_styles()
{
    $logo = renewplus_asset_url('brand/logo-renew.png');
    echo '<style>body.login{background:#f3faff}.login h1 a{background:url(' . esc_url($logo) . ') center/contain no-repeat;width:240px;height:70px}.login form{border:0;border-radius:18px;box-shadow:0 18px 50px rgba(10,60,110,.14)}.login .button-primary{background:#2ba660;border-color:#2ba660;border-radius:999px;padding:2px 18px}.login .button-primary:hover{background:#1f8a4e;border-color:#1f8a4e}.login #nav a,.login #backtoblog a{color:#0a4a88}</style>';
}
add_action('login_enqueue_scripts', 'renewplus_login_styles');
add_filter('login_headerurl', function () {
    return home_url('/'); });
add_filter('login_headertext', function () {
    return get_bloginfo('name'); });
function renewplus_login_failed($username)
{
    $ref = wp_get_referer();
    if ($ref && !strstr($ref, 'wp-login') && !strstr($ref, 'wp-admin') && strpos($ref, home_url('/login')) === 0) {
        wp_safe_redirect(add_query_arg('login', 'failed', home_url('/login/')));
        exit;
    }
}
add_action('wp_login_failed', 'renewplus_login_failed');
function renewplus_customizer($wp_customize)
{
    $wp_customize->add_panel('renewplus_homepage', array('title' => 'Renew Plus Homepage', 'priority' => 30));
    renewplus_register_home_controls($wp_customize);
    $wp_customize->add_section('renewplus_design', array('title' => 'Global Design Settings', 'panel' => 'renewplus_homepage', 'priority' => 200));
    $wp_customize->add_setting('renewplus_primary_color', array('default' => '#0a4a88', 'sanitize_callback' => 'sanitize_hex_color'));
    $wp_customize->add_control(new WP_Customize_Color_Control($wp_customize, 'renewplus_primary_color', array('label' => 'Primary brand color', 'section' => 'renewplus_design')));
    $wp_customize->add_setting('renewplus_secondary_color', array('default' => '#b8d8f0', 'sanitize_callback' => 'sanitize_hex_color'));
    $wp_customize->add_control(new WP_Customize_Color_Control($wp_customize, 'renewplus_secondary_color', array('label' => 'Secondary brand color', 'section' => 'renewplus_design')));
    $wp_customize->add_setting('renewplus_content_width', array('default' => 1200, 'sanitize_callback' => function ($v) {
        return max(800, min(1600, absint($v))); }));
    $wp_customize->add_control('renewplus_content_width', array('label' => 'Content width (px)', 'section' => 'renewplus_design', 'type' => 'number', 'input_attrs' => array('min' => 800, 'max' => 1600, 'step' => 20)));
}
add_action('customize_register', 'renewplus_customizer');

function renewplus_theme_mod_value($key)
{
    return get_theme_mod($key, renewplus_get_default($key));
}

function renewplus_page_body_class($classes)
{
    $classes[] = 'renewplus-site';
    return $classes;
}
add_filter('body_class', 'renewplus_page_body_class');

function renewplus_fallback_menu()
{
    echo '<ul class="menu"><li><a href="' . esc_url(home_url('/')) . '">Home</a></li>';
    foreach (array('About' => 'about', 'Hair Treatments' => 'hair-care', 'Skin Treatments' => 'skin-care', 'Clinics' => 'clinics', 'Contact' => 'contact') as $label => $slug)
        echo '<li><a href="' . esc_url(home_url('/' . $slug . '/')) . '">' . esc_html($label) . '</a></li>';
    echo '</ul>';
}

function renewplus_roadmap_path($n)
{
    $d = 'M0 285 C50 285 50 225 100 225';
    $y = 225;
    $x = 100;
    for ($j = 1; $j < $n; $j++) {
        $ny = $j % 2 ? 285 : 225;
        $nx = 100 + 200 * $j;
        $d .= ' C' . ($x + 100) . ' ' . $y . ' ' . ($nx - 100) . ' ' . $ny . ' ' . $nx . ' ' . $ny;
        $x = $nx;
        $y = $ny;
    }
    return $d . ' C' . ($x + 50) . ' ' . $y . ' ' . ($x + 50) . ' 285 ' . ($x + 100) . ' 285';
}
