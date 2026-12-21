<?php

/**
 * Treatment details page: meta box, editor script and save handler.
 */
if (!defined('ABSPATH')) {
    exit;
}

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
    /* clinic being edited (0 = default content); each clinic stores its own overrides under _renewplus_service_c{ID}_{key} */
    $clinic_id = isset($_GET['rp_clinic']) ? absint($_GET['rp_clinic']) : 0;
    if ($clinic_id && get_post_type($clinic_id) !== 'renewplus_clinic')
        $clinic_id = 0;
    $pre = '_renewplus_service_' . ($clinic_id ? 'c' . $clinic_id . '_' : '');
    $value = function ($key) use ($post, $defaults, $clinic_id) {
        if ($clinic_id) {
            $own = renewplus_service_clinic_value($post->ID, $clinic_id, $key);
            if ($own !== '')
                return $own;
        }
        return renewplus_service_page_value($post->ID, $key, $defaults);
    };
    $enabled = function ($section) use ($post) {
        return renewplus_service_page_enabled($post->ID, $section);
    };
    wp_nonce_field('renewplus_save_service_page', 'renewplus_service_page_nonce');
    $field = function ($key, $label, $type = 'text', $help = '') use ($value, $pre) {
        $name = $pre . $key;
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
    $clinics = get_posts(array('post_type' => 'renewplus_clinic', 'post_status' => 'publish', 'numberposts' => -1, 'orderby' => 'title', 'order' => 'ASC'));
    $base = remove_query_arg('rp_clinic', get_edit_post_link($post->ID, 'url'));
    echo '<p><label for="rp_service_clinic"><strong>Edit content for</strong></label> <select id="rp_service_clinic" onchange="location.href=this.value"><option value="' . esc_url($base) . '">Default (all clinics)</option>';
    foreach ($clinics as $c)
        echo '<option value="' . esc_url(add_query_arg('rp_clinic', $c->ID, $base)) . '" ' . selected($clinic_id, $c->ID, false) . '>' . esc_html($c->post_title) . '</option>';
    echo '</select><span class="description"> Switching reloads the editor, so click Update first to keep unsaved changes.</span></p>';
    if ($clinic_id) {
        echo '<input type="hidden" name="_renewplus_service_edit_clinic" value="' . (int) $clinic_id . '">';
        echo '<div class="notice notice-info inline"><p>Editing the <strong>' . esc_html(get_the_title($clinic_id)) . '</strong> clinic version. Visitors who chose this clinic see these values; any field left unchanged (or identical to the default) keeps following the default content. Section show/hide follows the default.</p></div>';
    } else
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
    $field('overview_eyebrow', 'Eyebrow (empty = "OVERVIEW")');
    $field('overview_heading', 'Heading (empty = "What is …?")');
    $field('overview', 'Overview', 'textarea');
    $field('overview_note', 'Note under description (empty = hero description)', 'textarea');
    echo '<hr><h3>Procedure <label style="font-weight:normal;font-size:12px"><input type="checkbox" name="_renewplus_service_show_procedure" value="1" ' . checked($enabled('procedure'), true, false) . '> Show section</label></h3>';
    $field('procedure_eyebrow', 'Eyebrow (empty = "THE PROCEDURE")');
    $field('procedure_heading', 'Heading (empty = "How … works")');
    $field('procedure_description', 'Description (shown under the heading; empty = none)', 'textarea');
    $field('procedure', 'Procedure steps', 'textarea', 'One step per row.');
    echo '<hr><h3>Suitability &amp; benefits <label style="font-weight:normal;font-size:12px"><input type="checkbox" name="_renewplus_service_show_benefits" value="1" ' . checked($enabled('benefits'), true, false) . '> Show section</label></h3>';
    $field('candidates_eyebrow', 'Candidates eyebrow (empty = "WHO IS IT FOR")');
    $field('candidates', 'Suitable candidates', 'textarea');
    $field('candidates_note', 'Note under candidates (empty = default disclaimer)', 'textarea');
    $field('benefits_eyebrow', 'Benefits eyebrow (empty = "WHY CHOOSE IT")');
    $field('benefits', 'Benefits', 'textarea', 'One benefit per row.');
    echo '<hr><h3>FAQs <label style="font-weight:normal;font-size:12px"><input type="checkbox" name="_renewplus_service_show_faqs" value="1" ' . checked($enabled('faqs'), true, false) . '> Show section</label></h3>';
    $field('faqs_eyebrow', 'Eyebrow (empty = "QUESTIONS")');
    $field('faqs', 'Frequently asked questions', 'textarea', 'One FAQ per line: Question | Answer');
    echo '<hr><h3>Compare table <label style="font-weight:normal;font-size:12px"><input type="checkbox" name="_renewplus_service_show_compare" value="1" ' . checked($enabled('compare'), true, false) . '> Show section</label></h3>';
    $field('compare_eyebrow', 'Eyebrow (empty = "COMPARE OPTIONS")');
    $field('compare_title', 'Heading (empty = default)');
    $field('compare_description', 'Description (empty = default)', 'textarea');
    echo '<p class="description">The table lists the treatments of the same category from Renew Plus Core &rarr; Treatments.</p>';
    echo '<hr><h3>Related treatments <label style="font-weight:normal;font-size:12px"><input type="checkbox" name="_renewplus_service_show_related" value="1" ' . checked($enabled('related'), true, false) . '> Show section</label></h3>';
    $field('related_eyebrow', 'Eyebrow (empty = "MORE HAIR/SKIN CARE")');
    $field('related_title', 'Heading (empty = default)');
    if ($clinic_id) {
        $clinic_slug = get_post_field('post_name', $clinic_id);
        echo '<hr><h3>Links for this clinic</h3>';
        $field('url_slug', 'Page URL slug', 'text', 'Page opens at ' . home_url('/' . $clinic_slug . '/') . '{slug}/ when this clinic is selected. Empty = the page\'s own slug (' . get_post_field('post_name', $post->ID) . '). The default URL keeps working.');
        $field('book_url', 'Book Consultation button URL', 'url', 'Empty = open the enquiry popup. Applies to the hero, overview and call-to-action buttons.');
        $field('call_phone', 'Call button phone number', 'text', 'Empty = the phone number from Contact Details.');
        echo '<hr><h3>SEO for this clinic</h3>';
        $auto = function_exists('renewplus_seo_localized_defaults') ? renewplus_seo_localized_defaults($post->ID, renewplus_clinic_city(get_post($clinic_id))) : array();
        $field('seo_title', 'Meta title', 'text', 'Empty = ' . (!empty($auto['title']) ? 'default title with the city: "' . $auto['title'] . '"' : '"Treatment in City | Site name"') . '. Keep under 60 characters.');
        $field('seo_desc', 'Meta description', 'textarea', 'Empty = ' . (!empty($auto['desc']) ? 'default description with the city: "' . $auto['desc'] . '"' : 'automatic text with the city') . '. 120–160 characters.');
        $field('seo_keywords', 'Meta keywords', 'text', 'Comma separated. Empty = ' . (!empty($auto['keywords']) ? 'default keywords with the city.' : 'automatic city keywords.'));
    }
    renewplus_service_editor_script($pre, $clinic_id);
}
function renewplus_service_editor_script($pre = '_renewplus_service_', $clinic_id = 0)
{
    wp_enqueue_media();
    echo '<script>window.RP_PRE=' . wp_json_encode($pre) . ';window.RP_CLINIC=' . (int) $clinic_id . ';</script>';
    echo <<<'JS'
<style>.rp-rep{margin:6px 0}.rp-rep-row{display:flex;gap:6px;margin-bottom:6px;align-items:flex-start}.rp-rep-row input,.rp-rep-row textarea{flex:1}.rp-rep-row textarea{min-height:40px}.rp-hero-prev{display:block;max-width:260px;max-height:150px;margin:6px 0;border-radius:6px}</style>
<script>jQuery(function($){
var P='#'+window.RP_PRE;
if(window.RP_CLINIC){$('input[name^="_renewplus_service_show_"]').closest('label').hide();$('#_renewplus_service_sample_slug').closest('p').hide()}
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
    $keys = array('sample_slug' => 'key', 'hero_eyebrow' => 'text', 'hero_title' => 'text', 'hero_description' => 'textarea', 'hero_image' => 'url', 'facts' => 'textarea', 'overview' => 'textarea', 'procedure' => 'textarea', 'candidates' => 'textarea', 'benefits' => 'textarea', 'faqs' => 'textarea', 'overview_heading' => 'text', 'procedure_heading' => 'text', 'compare_title' => 'text', 'related_title' => 'text', 'candidates_note' => 'textarea', 'overview_note' => 'textarea', 'compare_eyebrow' => 'text', 'compare_description' => 'textarea', 'overview_eyebrow' => 'text', 'procedure_eyebrow' => 'text', 'procedure_description' => 'textarea', 'candidates_eyebrow' => 'text', 'benefits_eyebrow' => 'text', 'faqs_eyebrow' => 'text', 'related_eyebrow' => 'text', 'seo_title' => 'text', 'seo_desc' => 'textarea', 'seo_keywords' => 'text', 'url_slug' => 'slug', 'book_url' => 'url', 'call_phone' => 'text');
    $clean_value = function ($type, $raw) {
        if ($type === 'slug')
            return sanitize_title($raw);
        return $type === 'url' ? esc_url_raw($raw) : ($type === 'textarea' ? sanitize_textarea_field($raw) : ($type === 'key' ? sanitize_key($raw) : sanitize_text_field($raw)));
    };
    $clinic_id = isset($_POST['_renewplus_service_edit_clinic']) ? absint($_POST['_renewplus_service_edit_clinic']) : 0;
    if ($clinic_id) {
        /* clinic version: store only values that differ from the default content, so the rest keeps following it */
        if (get_post_type($clinic_id) !== 'renewplus_clinic')
            return;
        $defaults = renewplus_service_page_defaults(get_post_meta($post_id, '_renewplus_service_sample_slug', true) ?: 'prp-treatment');
        foreach ($keys as $key => $type) {
            $name = '_renewplus_service_c' . $clinic_id . '_' . $key;
            if ($key === 'sample_slug' || !isset($_POST[$name]))
                continue;
            $clean = $clean_value($type, wp_unslash($_POST[$name]));
            if ($clean === '' || $clean === (string) renewplus_service_page_value($post_id, $key, $defaults))
                delete_post_meta($post_id, $name);
            else
                update_post_meta($post_id, $name, $clean);
        }
        return;
    }
    $new_sample = isset($_POST['_renewplus_service_sample_slug']) ? sanitize_key(wp_unslash($_POST['_renewplus_service_sample_slug'])) : '';
    $old_sample = get_post_meta($post_id, '_renewplus_service_sample_slug', true);
    $seed = $new_sample && $new_sample !== $old_sample ? renewplus_service_page_defaults($new_sample) : array();
    foreach ($keys as $key => $type) {
        $name = '_renewplus_service_' . $key;
        if (!isset($_POST[$name]))
            continue;
        $raw = isset($seed[$key]) ? $seed[$key] : wp_unslash($_POST[$name]);
        update_post_meta($post_id, $name, $clean_value($type, $raw));
    }
    foreach (array('hero', 'facts', 'overview', 'procedure', 'benefits', 'faqs', 'compare', 'related') as $section)
        update_post_meta($post_id, '_renewplus_service_show_' . $section, isset($_POST['_renewplus_service_show_' . $section]) ? '1' : '0');
}
add_action('save_post_page', 'renewplus_save_service_page_meta', 10, 2);
