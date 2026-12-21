<?php

/**
 * About and Awards pages: defaults, getters, meta boxes and save handlers.
 */
if (!defined('ABSPATH')) {
    exit;
}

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
    return array('slug' => $d[0], 'name' => $name !== '' ? $name : $d[1], 'state' => $state !== '' ? $state : $d[2], 'image_id' => $image ? $image_id : 0, 'image' => $image ?: renewplus_asset_url('cities/' . $d[0] . '.webp'));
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
        $list[] = array('slug' => sanitize_title($e['name']), 'name' => $e['name'], 'state' => $e['state'] ?? '', 'image_id' => $url ? $id : 0, 'image' => $url ?: renewplus_asset_url('cities/your-city.webp'));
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
        return renewplus_about_value($post->ID, $key, $defaults);
    };
    $enabled = function ($key) use ($post) {
        return renewplus_about_enabled($post->ID, $key);
    };
    wp_nonce_field('renewplus_save_about_page', 'renewplus_about_page_nonce');
    $field = function ($key, $label, $textarea = false, $help = '') use ($value) {
        $name = '_renewplus_about_' . $key;
        echo '<p><label for="' . esc_attr($name) . '"><strong>' . esc_html($label) . '</strong></label>' . ($textarea ? '<textarea class="large-text" rows="4" id="' . esc_attr($name) . '" name="' . esc_attr($name) . '">' . esc_textarea($value($key)) . '</textarea>' : '<input class="large-text" type="text" id="' . esc_attr($name) . '" name="' . esc_attr($name) . '" value="' . esc_attr($value($key)) . '">') . ($help ? '<span class="description">' . esc_html($help) . '</span>' : '') . '</p>';
    };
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
        echo '<tr data-default="' . esc_url(renewplus_asset_url('cities/' . $d[0] . '.webp')) . '"><td>' . ($i + 1) . '</td><td><img src="' . esc_url($b['image']) . '" alt="" style="width:56px;height:56px;object-fit:contain;display:block;margin-bottom:4px">';
        echo '<input type="hidden" name="' . $p . '_image" value="' . esc_attr($b['image_id'] ?: '') . '"><button type="button" class="button button-small rp-branch-pick">Select</button> <button type="button" class="button button-small rp-branch-clear">Reset</button></td>';
        echo '<td><input type="text" class="regular-text" name="' . $p . '_name" value="' . esc_attr($b['name']) . '"></td><td><input type="text" class="regular-text" name="' . $p . '_state" value="' . esc_attr($b['state']) . '"></td></tr>';
    }
    $extra = get_post_meta($page_id, '_renewplus_about_extra_branches', true);
    $extra = is_array($extra) ? array_values($extra) : array();
    $row = function ($n, $e) {
        $id = absint($e['image'] ?? 0);
        $img = $id ? wp_get_attachment_url($id) : renewplus_asset_url('cities/your-city.webp');
        $p = '_renewplus_about_extra[' . $n . ']';
        return '<tr class="rp-extra"><td>+</td><td><img src="' . esc_url($img) . '" data-default="' . esc_url(renewplus_asset_url('cities/your-city.webp')) . '" alt="" style="width:56px;height:56px;object-fit:contain;display:block;margin-bottom:4px"><input type="hidden" name="' . $p . '[image]" value="' . esc_attr($id ?: '') . '"><button type="button" class="button button-small rp-branch-pick">Select</button> <button type="button" class="button button-small rp-branch-clear">Reset</button></td><td><input type="text" class="regular-text" name="' . $p . '[name]" value="' . esc_attr($e['name'] ?? '') . '" placeholder="New branch name"></td><td><input type="text" class="regular-text" name="' . $p . '[state]" value="' . esc_attr($e['state'] ?? '') . '" placeholder="State"> <button type="button" class="button button-small rp-branch-remove">Remove</button></td></tr>';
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
