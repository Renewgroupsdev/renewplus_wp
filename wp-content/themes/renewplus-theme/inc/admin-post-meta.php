<?php

/**
 * Blog post meta boxes: external article URL and FAQs.
 */
if (!defined('ABSPATH')) {
    exit;
}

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
    if (!isset($_POST['renewplus_blog_url_nonce']) || !wp_verify_nonce(sanitize_text_field(wp_unslash($_POST['renewplus_blog_url_nonce'])), 'renewplus_save_blog_url') || (defined('DOING_AUTOSAVE') && DOING_AUTOSAVE) || wp_is_post_revision($post_id) || !current_user_can('edit_post', $post_id))
        return;
    $url = isset($_POST['_renewplus_blog_url']) ? esc_url_raw(wp_unslash($_POST['_renewplus_blog_url'])) : '';
    if ($url)
        update_post_meta($post_id, '_renewplus_blog_url', $url);
    else
        delete_post_meta($post_id, '_renewplus_blog_url');
});

/* Blog posts: optional FAQs shown under the article. One per line: Question | Answer. */
function renewplus_post_faq_meta_box()
{
    add_meta_box('renewplus_post_faqs', 'Post FAQs', function ($post) {
        wp_nonce_field('renewplus_save_post_faqs', 'renewplus_post_faqs_nonce');
        echo '<p><label for="_renewplus_post_faq_eyebrow"><strong>Eyebrow (empty = "QUESTIONS")</strong></label><input class="large-text" type="text" id="_renewplus_post_faq_eyebrow" name="_renewplus_post_faq_eyebrow" value="' . esc_attr(get_post_meta($post->ID, '_renewplus_post_faq_eyebrow', true)) . '"></p>';
        echo '<p><label for="_renewplus_post_faqs"><strong>Frequently asked questions</strong></label><textarea class="large-text" rows="8" id="_renewplus_post_faqs" name="_renewplus_post_faqs">' . esc_textarea(get_post_meta($post->ID, '_renewplus_post_faqs', true)) . '</textarea></p><p class="description">Use + Add for each FAQ. Leave empty to hide the section.</p>';
        echo <<<'JS'
<style>.rp-rep{margin:6px 0}.rp-rep-row{display:flex;gap:6px;margin-bottom:6px;align-items:flex-start}.rp-rep-row input,.rp-rep-row textarea{flex:1}.rp-rep-row textarea{min-height:40px}</style>
<script>jQuery(function($){
var ta=$('#_renewplus_post_faqs');if(!ta.length)return;
var box=$('<div class="rp-rep"></div>').insertAfter(ta);ta.hide();
function sync(){var out=[];box.find('.rp-rep-row').each(function(){var v=$(this).find('.a').map(function(){return $(this).val().replace(/\|/g,'/').replace(/\s*\n\s*/g,' ').trim()}).get();if(v[0])out.push(v[0]+' | '+(v[1]||''))});ta.val(out.join('\n'))}
function add(a,b){var r=$('<div class="rp-rep-row"></div>');r.append($('<input type="text" class="a" placeholder="Question">').val(a||''));r.append($('<textarea class="a" placeholder="Answer"></textarea>').val(b||''));
r.append($('<button type="button" class="button">Remove</button>').on('click',function(){r.remove();sync()}));box.append(r)}
ta.val().split(/\r?\n/).forEach(function(l){l=l.trim();if(!l)return;var i=l.indexOf('|');add(i<0?l:l.slice(0,i).trim(),i<0?'':l.slice(i+1).trim())});
box.on('input','.a',sync);
$('<button type="button" class="button">+ Add</button>').insertAfter(box).on('click',function(){add()});
});</script>
JS;
    }, 'post', 'normal', 'default');
}
add_action('add_meta_boxes_post', 'renewplus_post_faq_meta_box');
add_action('save_post_post', function ($post_id) {
    if (!isset($_POST['renewplus_post_faqs_nonce']) || !wp_verify_nonce(sanitize_text_field(wp_unslash($_POST['renewplus_post_faqs_nonce'])), 'renewplus_save_post_faqs') || (defined('DOING_AUTOSAVE') && DOING_AUTOSAVE) || wp_is_post_revision($post_id) || !current_user_can('edit_post', $post_id))
        return;
    update_post_meta($post_id, '_renewplus_post_faqs', sanitize_textarea_field(wp_unslash($_POST['_renewplus_post_faqs'] ?? '')));
    update_post_meta($post_id, '_renewplus_post_faq_eyebrow', sanitize_text_field(wp_unslash($_POST['_renewplus_post_faq_eyebrow'] ?? '')));
});
