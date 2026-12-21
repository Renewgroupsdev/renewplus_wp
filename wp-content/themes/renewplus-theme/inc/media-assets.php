<?php
if (!defined('ABSPATH')) { exit; }

/* Theme images live in the Media Library. Every page loads them through renewplus_asset_url(),
   which falls back to the bundled theme file until an image has been imported. */

function renewplus_asset_files() {
    $dir = get_template_directory() . '/assets';
    $files = array();
    $iterator = new RecursiveIteratorIterator(new RecursiveDirectoryIterator($dir, FilesystemIterator::SKIP_DOTS));
    foreach ($iterator as $file) {
        if (!$file->isFile() || !in_array(strtolower($file->getExtension()), array('png', 'jpg', 'jpeg', 'gif', 'webp', 'svg', 'ico'), true)) continue;
        $files[] = str_replace('\\', '/', substr($file->getPathname(), strlen($dir) + 1));
    }
    sort($files);
    return $files;
}

function renewplus_asset_map() {
    $map = get_option('renewplus_asset_map', array());
    return is_array($map) ? $map : array();
}

function renewplus_asset_id($rel) {
    $map = renewplus_asset_map();
    return !empty($map[$rel]) ? (int) $map[$rel] : 0;
}

function renewplus_asset_url($rel) {
    static $cache = array();
    $rel = ltrim((string) $rel, '/');
    if (strpos($rel, 'assets/') === 0) $rel = substr($rel, 7);
    if (isset($cache[$rel])) return $cache[$rel];
    $url = ($id = renewplus_asset_id($rel)) ? wp_get_attachment_url($id) : false;
    return $cache[$rel] = $url ?: get_template_directory_uri() . '/assets/' . $rel;
}

function renewplus_import_asset($rel) {
    $map = renewplus_asset_map();
    if (!empty($map[$rel]) && get_post($map[$rel])) return (int) $map[$rel];
    $found = get_posts(array('post_type' => 'attachment', 'post_status' => 'inherit', 'meta_key' => '_renewplus_asset', 'meta_value' => $rel, 'fields' => 'ids', 'numberposts' => 1));
    if (!$found) {
        $src = get_template_directory() . '/assets/' . $rel;
        if (!is_readable($src)) return 0;
        require_once ABSPATH . 'wp-admin/includes/file.php';
        require_once ABSPATH . 'wp-admin/includes/image.php';
        require_once ABSPATH . 'wp-admin/includes/media.php';
        $tmp = wp_tempnam($rel);
        if (!$tmp || !copy($src, $tmp)) return 0;
        $svg = strtolower(pathinfo($rel, PATHINFO_EXTENSION)) === 'svg';
        $allow_svg = function ($mimes) { $mimes['svg'] = 'image/svg+xml'; return $mimes; };
        $force_svg = function ($data, $file, $filename) use ($svg) { return $svg ? array('ext' => 'svg', 'type' => 'image/svg+xml', 'proper_filename' => false) : $data; };
        add_filter('upload_mimes', $allow_svg); add_filter('wp_check_filetype_and_ext', $force_svg, 10, 3);
        $name = sanitize_file_name(str_replace('/', '-', $rel));
        $file = array('name' => $name, 'tmp_name' => $tmp); $upload = wp_handle_sideload($file, array('test_form' => false));
        remove_filter('upload_mimes', $allow_svg); remove_filter('wp_check_filetype_and_ext', $force_svg, 10);
        if (!empty($upload['error'])) { @unlink($tmp); return 0; }
        $title = ucwords(trim(preg_replace('/[-_+\s]+/', ' ', pathinfo($rel, PATHINFO_FILENAME))));
        $id = wp_insert_attachment(array('post_mime_type' => $upload['type'], 'post_title' => $title, 'post_status' => 'inherit'), $upload['file']);
        if (!$id || is_wp_error($id)) return 0;
        update_post_meta($id, '_renewplus_asset', $rel);
        update_post_meta($id, '_wp_attachment_image_alt', $title);
        if (!$svg) wp_update_attachment_metadata($id, wp_generate_attachment_metadata($id, $upload['file']));
    } else {
        $id = (int) $found[0];
    }
    $map[$rel] = $id;
    update_option('renewplus_asset_map', $map);
    return $id;
}

function renewplus_import_assets($seconds = 20) {
    $start = time();
    $files = renewplus_asset_files();
    foreach ($files as $rel) {
        if (renewplus_asset_id($rel) && get_post(renewplus_asset_id($rel))) continue;
        if (time() - $start >= $seconds) return false;
        renewplus_import_asset($rel);
    }
    $map = renewplus_asset_map();
    foreach ($files as $rel) if (empty($map[$rel])) return false;
    update_option('renewplus_assets_done', '1');
    return true;
}

function renewplus_maybe_import_assets() {
    if (!current_user_can('upload_files') || (defined('DOING_AJAX') && DOING_AJAX)) return;
    $version = (string) filemtime(get_template_directory() . '/inc/media-assets.php') . count(renewplus_asset_files());
    if (get_option('renewplus_assets_version') === $version && get_option('renewplus_assets_done') === '1') return;
    if (get_option('renewplus_assets_version') !== $version) { update_option('renewplus_assets_done', ''); update_option('renewplus_assets_version', $version); }
    renewplus_import_assets(15);
}
add_action('admin_init', 'renewplus_maybe_import_assets');
add_action('after_switch_theme', function () { update_option('renewplus_assets_done', ''); });

/* Minify CSS: drop comments and collapse whitespace, leaving quoted strings untouched. */
function renewplus_minify_css($css) {
    $css = preg_replace_callback('~("(?:[^"\\\\]|\\\\.)*"|\'(?:[^\'\\\\]|\\\\.)*\')|/\*.*?\*/|\s+~s', function ($m) {
        if (isset($m[1]) && $m[1] !== '') return $m[1];
        return $m[0][0] === '/' ? '' : ' ';
    }, $css);
    $css = preg_replace_callback('~("(?:[^"\\\\]|\\\\.)*"|\'(?:[^\'\\\\]|\\\\.)*\')|\s*([{};,])\s*|(:)\s+~', function ($m) {
        return $m[1] !== '' ? $m[1] : $m[2] . ($m[3] ?? '');
    }, $css);
    return trim(str_replace(';}', '}', $css));
}

/* Theme CSS refers to images with ../assets/ paths. Serve a minified copy whose image URLs point at the Media Library
   (or at the theme folder until the Media Library import has finished). */
function renewplus_css_url($file) {
    $src = get_template_directory() . '/css/' . $file;
    $plain = get_template_directory_uri() . '/css/' . $file . (file_exists($src) ? '?v=' . filemtime($src) : '');
    if (!file_exists($src)) return $plain;
    $upload = wp_upload_dir();
    if (!empty($upload['error'])) return $plain;
    $imported = get_option('renewplus_assets_done') === '1';
    $target = $upload['basedir'] . '/renewplus-css/' . $file;
    $stamp = filemtime($src) . '-' . md5(serialize($imported ? renewplus_asset_map() : array()) . 'rel-fonts-min2');
    $stamps = get_option('renewplus_css_stamps', array());
    if (!file_exists($target) || ($stamps[$file] ?? '') !== $stamp) {
        $css = preg_replace_callback('~url\((["\']?)\.\./assets/([^"\')]+)\1\)~', function ($m) use ($imported) {
            $rel = rawurldecode($m[2]);
            /* Fonts use a host-relative path so they stay same-origin whatever host (localhost, LAN IP) serves the page; cross-origin fonts need CORS. */
            if (!preg_match('~\.(png|jpe?g|gif|webp|svg|ico)$~i', $rel)) return 'url("' . wp_parse_url(get_template_directory_uri(), PHP_URL_PATH) . '/assets/' . $m[2] . '")';
            return 'url("' . ($imported ? renewplus_asset_url($rel) : get_template_directory_uri() . '/assets/' . $m[2]) . '")';
        }, file_get_contents($src));
        $css = renewplus_minify_css($css);
        if (!wp_mkdir_p(dirname($target)) || file_put_contents($target, $css) === false) return $plain;
        $stamps[$file] = $stamp;
        update_option('renewplus_css_stamps', $stamps);
    }
    return $upload['baseurl'] . '/renewplus-css/' . $file . '?v=' . $stamp;
}


/**
 * Decorative theme-asset image (e.g. a leaf): lazy-loaded, async-decoded, with width/height (avoids layout shift).
 * Empty $alt marks it as decorative. Dimensions come from the local file; the Media Library copy is used for the URL.
 */
function renewplus_asset_img($rel, $class = '', $alt = '')
{
    static $sizes = array();
    $rel = ltrim((string) $rel, '/');
    if (!isset($sizes[$rel])) {
        $file = get_template_directory() . '/assets/' . $rel;
        $info = file_exists($file) ? @getimagesize($file) : false;
        $sizes[$rel] = $info ? ' width="' . (int) $info[0] . '" height="' . (int) $info[1] . '"' : '';
    }
    return '<img' . ($class !== '' ? ' class="' . esc_attr($class) . '"' : '')
        . ' src="' . esc_url(renewplus_asset_url($rel)) . '" alt="' . esc_attr($alt) . '"'
        . $sizes[$rel] . ' loading="lazy" decoding="async">';
}

/**
 * Safe JS minifier (no renaming): strips comments and indentation, drops blank lines. Strings, template literals and
 * regex literals are copied untouched and line breaks stay, so automatic semicolon insertion keeps working.
 */
function renewplus_minify_js($js)
{
    $out = '';
    $n = strlen($js);
    $last = '';   // last significant (non-space) character written
    $word = '';   // last identifier written, to tell "return /re/" from "a / b"
    for ($i = 0; $i < $n; $i++) {
        $c = $js[$i];
        $d = $i + 1 < $n ? $js[$i + 1] : '';
        if ($c === '"' || $c === "'" || $c === '`') {
            $j = $i + 1;
            while ($j < $n && $js[$j] !== $c) $j += ($js[$j] === '\\') ? 2 : 1;
            $out .= substr($js, $i, $j - $i + 1);
            $i = $j; $last = $c; $word = '';
            continue;
        }
        if ($c === '/' && $d === '/') {
            while ($i < $n && $js[$i] !== "\n") $i++;
            $i--;
            continue;
        }
        if ($c === '/' && $d === '*') {
            $e = strpos($js, '*/', $i + 2);
            $e = $e === false ? $n : $e + 2;
            if ($js[$i + 2] === '!') $out .= substr($js, $i, $e - $i);
            $i = $e - 1;
            continue;
        }
        if ($c === '/' && ($last === '' || strpos('(,=:[!&|?{};+-*%<>~^', $last) !== false || in_array($word, array('return', 'typeof', 'case', 'in', 'of', 'delete', 'void', 'throw', 'else', 'do'), true))) {
            $j = $i + 1; $class = false;
            while ($j < $n && ($js[$j] !== '/' || $class) && $js[$j] !== "\n") {
                if ($js[$j] === '\\') $j++;
                elseif ($js[$j] === '[') $class = true;
                elseif ($js[$j] === ']') $class = false;
                $j++;
            }
            $out .= substr($js, $i, $j - $i + 1);
            $i = $j; $last = '/'; $word = '';
            continue;
        }
        if ($c === "\n" || $c === "\r") {
            $out = rtrim($out, " \t");
            if ($out !== '' && substr($out, -1) !== "\n") $out .= "\n";
            continue;
        }
        if ($c === ' ' || $c === "\t") {
            if ($out !== '' && substr($out, -1) !== "\n" && substr($out, -1) !== ' ') $out .= ' ';
            continue;
        }
        $out .= $c;
        $last = $c;
        if (ctype_alnum($c) || $c === '_' || $c === '$') $word = (ctype_alnum($js[$i - 1] ?? '') || ($js[$i - 1] ?? '') === '_' ? $word : '') . $c; else $word = '';
    }
    return trim($out) . "\n";
}

/* Serve a minified copy of a theme script from uploads/renewplus-js (rebuilt when the source changes). */
function renewplus_js_url($file)
{
    $src = get_template_directory() . '/js/' . $file;
    if (!file_exists($src)) return false;
    $plain = get_template_directory_uri() . '/js/' . $file;
    $upload = wp_upload_dir();
    if (!empty($upload['error'])) return $plain;
    $target = $upload['basedir'] . '/renewplus-js/' . $file;
    $stamp = filemtime($src) . '-min1';
    $stamps = get_option('renewplus_js_stamps', array());
    if (!file_exists($target) || ($stamps[$file] ?? '') !== $stamp) {
        if (!wp_mkdir_p(dirname($target)) || file_put_contents($target, renewplus_minify_js(file_get_contents($src))) === false) return $plain;
        $stamps[$file] = $stamp;
        update_option('renewplus_js_stamps', $stamps);
    }
    return $upload['baseurl'] . '/renewplus-js/' . $file;
}

/* Generate the resized copies WordPress makes of uploads (thumbnail, medium, large…) as WebP: a 1024px PNG photo is ~800 KB, as WebP ~60 KB. Originals stay untouched. */
add_filter('image_editor_output_format', function ($formats, $filename, $mime) {
    if (in_array($mime, array('image/png', 'image/jpeg'), true)) $formats[$mime] = 'image/webp';
    return $formats;
}, 10, 3);
add_filter('wp_editor_set_quality', function ($quality, $mime) {
    return $mime === 'image/webp' ? 80 : $quality;
}, 10, 2);
