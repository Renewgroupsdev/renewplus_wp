<?php
if (!defined('ABSPATH')) { exit; }
/* Site footer and booking dialog, shared by every page (printed once). */
global $renewplus_footer_done;
if (!empty($renewplus_footer_done)) return;
$renewplus_footer_done = true;
$renewplus_booking_treatments = array(
  'Hair Treatment' => rp_lines('rp_bk_hair_treatments'),
  'Skin Treatment' => rp_lines('rp_bk_skin_treatments'),
);
?>
<footer class="footer">
  <div class="footer-grid">
    <div class="footer-contact"><a class="footer-logo" href="<?php echo esc_url( home_url('/') ); ?>" aria-label="Renew Plus home"><img src="<?php echo rp_img( 'rp_logo' ); ?>" alt="Renew Plus Hair and Skin Care logo"></a>
<?php if ( rp_val( 'rp_ft_email' ) ) : ?>      <a class="fc-line" href="mailto:<?php echo esc_attr( rp_val( 'rp_ft_email' ) ); ?>"><svg viewBox="0 0 24 24" aria-hidden="true"><rect x="3" y="5" width="18" height="14" rx="2.5"/><path d="m4 7.5 8 6 8-6"/></svg><?php echo rp_h( 'rp_ft_email' ); ?></a>
<?php endif; if ( rp_val( 'rp_ft_phone' ) ) : ?>      <a class="fc-line" href="<?php echo esc_attr( rp_tel( 'rp_ft_phone' ) ); ?>"><svg viewBox="0 0 24 24" aria-hidden="true"><path d="M5 4h4l2 5-2.5 1.5a11 11 0 0 0 5 5L15 13l5 2v4a2 2 0 0 1-2 2A16 16 0 0 1 3 6a2 2 0 0 1 2-2Z"/></svg><?php echo rp_h( 'rp_ft_phone' ); ?></a>
<?php endif; if ( rp_val( 'rp_ft_facebook' ) || rp_val( 'rp_ft_instagram' ) || rp_val( 'rp_ft_whatsapp' ) ) : ?>      <div class="footer-social" aria-label="Follow Renew Plus"><?php if ( rp_val( 'rp_ft_facebook' ) ) : ?><a href="<?php echo rp_url( 'rp_ft_facebook' ); ?>" target="_blank" rel="noopener" aria-label="Facebook" title="Facebook"><svg viewBox="0 0 24 24" fill="currentColor" stroke="none"><path d="M13.5 21v-7.5H16l.5-3h-3V8.8c0-.9.3-1.5 1.6-1.5h1.5V4.6c-.3 0-1.2-.1-2.2-.1-2.3 0-3.9 1.4-3.9 4v2H8v3h2.5V21h3Z"/></svg></a><?php endif; if ( rp_val( 'rp_ft_instagram' ) ) : ?><a href="<?php echo rp_url( 'rp_ft_instagram' ); ?>" target="_blank" rel="noopener" aria-label="Instagram" title="Instagram"><svg viewBox="0 0 24 24"><rect x="3.5" y="3.5" width="17" height="17" rx="5"/><circle cx="12" cy="12" r="4"/><circle cx="17.2" cy="6.8" r=".9" fill="currentColor" stroke="none"/></svg></a><?php endif; if ( rp_val( 'rp_ft_whatsapp' ) ) : ?><a href="<?php echo rp_url( 'rp_ft_whatsapp' ); ?>" target="_blank" rel="noopener" aria-label="WhatsApp" title="WhatsApp"><svg viewBox="0 0 24 24"><path d="M3.5 20.5 5 16A8.5 8.5 0 1 1 8 19l-4.5 1.5Z"/><path d="M9.2 8.6c.2 2.4 2.8 5 5.2 5.2l1.2-1.2-1.9-.9-.8.7a4.4 4.4 0 0 1-2.1-2.1l.7-.8-.9-1.9-1.4 1Z" fill="currentColor" stroke="none"/></svg></a><?php endif; ?></div>
<?php endif; ?>
    </div>
    <div><h4><?php echo rp_h( 'rp_ft_h1' ); ?></h4>
<?php if ( has_nav_menu( 'footer_hair' ) ) : renewplus_render_footer_links( 'footer_hair' ); else : ?>
      <?php foreach ( renewplus_treatment_list( 'hair' ) as $t ) : ?><a href="<?php echo esc_url( $t['url'] ); ?>"><?php echo esc_html( $t['title'] ); ?></a><?php endforeach; ?>
<?php endif; ?>
    </div>
    <div><h4><?php echo rp_h( 'rp_ft_h2' ); ?></h4>
<?php if ( has_nav_menu( 'footer_skin' ) ) : renewplus_render_footer_links( 'footer_skin' ); else : ?>
      <?php foreach ( renewplus_treatment_list( 'skin' ) as $t ) : ?><a href="<?php echo esc_url( $t['url'] ); ?>"><?php echo esc_html( $t['title'] ); ?></a><?php endforeach; ?>
<?php endif; ?>
    </div>
    <div><h4><?php echo rp_h( 'rp_ft_h3' ); ?></h4>
<?php if ( has_nav_menu( 'footer_quick' ) ) : renewplus_render_footer_links( 'footer_quick' ); else : ?>
      <a href="<?php echo esc_url( home_url('/about/') ); ?>">About</a><a href="<?php echo esc_url( home_url('/about/').'#consultation' ); ?>">Franchise</a><a href="<?php echo esc_url( home_url('/blogs/') ); ?>">Blogs</a><a href="<?php echo esc_url( home_url('/clinics/') ); ?>">Clinics</a><a href="<?php echo esc_url( home_url('/privacy-policy/') ); ?>">Privacy Policy</a><a href="<?php echo esc_url( home_url('/terms-and-conditions/') ); ?>">Terms &amp; Conditions</a><a href="<?php echo esc_url( home_url('/gallery/') ); ?>">Gallery</a><a href="<?php echo esc_url( home_url('/awards/') ); ?>">Awards</a>
<?php endif; ?>
    </div>
  </div>
  <div class="footer-bottom">
    <div class="copyright">&copy; <span id="year"></span> <?php echo rp_h( 'renewplus_copyright_text' ); ?></div>
    <div class="footer-tagline"><?php echo rp_h( 'rp_ft_tagline' ); ?></div>
<?php if ( rp_val( 'rp_ft_credit' ) ) : ?>    <div class="footer-credit"><?php if ( rp_val( 'rp_ft_credit_url' ) ) : ?><a href="<?php echo rp_url( 'rp_ft_credit_url' ); ?>" target="_blank" rel="noopener noreferrer"><?php echo rp_h( 'rp_ft_credit' ); ?></a><?php else : echo rp_h( 'rp_ft_credit' ); endif; ?></div>
<?php endif; ?>
  </div>
</footer>

<?php $renewplus_enquiry_result = isset( $_GET['enquiry'] ) ? sanitize_key( wp_unslash( $_GET['enquiry'] ) ) : ''; if ( $renewplus_enquiry_result ) : ?>
  <div class="renewplus-enquiry-notice" role="status">
    <?php echo esc_html( $renewplus_enquiry_result === 'success' ? 'Thank you — your enquiry has been submitted.' : ( $renewplus_enquiry_result === 'saved' ? 'Your enquiry was saved. Our team will contact you shortly.' : 'Please complete the required fields and try again.' ) ); ?>
  </div>
<?php endif; ?>

<dialog class="booking" id="bookingModal" aria-labelledby="bookingTitle">
  <button class="bk-close" type="button" data-close-booking aria-label="Close booking form">&times;</button>
  <aside class="bk-side">
    <div class="bk-side-img" aria-hidden="true"></div>
    <div class="bk-side-copy">
      <h3><?php echo rp_h( 'rp_bk_side_title' ); ?></h3>
      <ul>
<?php foreach ( rp_lines( 'rp_bk_side_list' ) as $li ) : ?>
        <li><?php echo esc_html( $li ); ?></li>
<?php endforeach; ?>
      </ul>
    </div>
  </aside>
  <div class="bk-main">
    <form id="bookingForm" method="post" action="<?php echo esc_url( admin_url( 'admin-post.php' ) ); ?>" data-endpoint="<?php echo esc_url( admin_url( 'admin-ajax.php' ) ); ?>" data-ajax="1">
      <input type="hidden" name="action" value="renewplus_submit_enquiry">
      <input type="hidden" name="form_id" value="treatment-enquiry">
      <?php wp_nonce_field( 'renewplus_submit_enquiry', 'renewplus_form_nonce' ); ?>
      <p class="eyebrow"><?php echo rp_h( 'rp_bk_eyebrow' ); ?></p>
      <h2 id="bookingTitle"><?php echo rp_h( 'rp_bk_title' ); ?></h2>
      <p class="bk-sub"><?php echo rp_h( 'rp_bk_sub' ); ?></p>
      <div class="bk-grid">
        <label class="bk-field"><span>Full name *</span><input type="text" name="name" autocomplete="name" required placeholder="Your name"></label>
        <label class="bk-field"><span>Phone *</span><input type="tel" name="phone" autocomplete="tel" required pattern="[0-9+()\-\s]{8,16}" placeholder="+91 90800 86365"></label>
        <label class="bk-field"><span>Email *</span><input type="email" name="email" autocomplete="email" required placeholder="you@example.com"></label>
        <label class="bk-field"><span>Enquire for *</span><select name="enquiry_for" required><option value="Hair Treatment">Hair Treatment</option><option value="Skin Treatment">Skin Treatment</option></select></label>
        <label class="bk-field"><span>Preferred clinic *</span>
          <select name="clinic" required><option value="">Select a clinic</option><?php foreach ( rp_lines( 'rp_bk_clinics' ) as $o ) echo '<option>' . esc_html( $o ) . '</option>'; ?></select></label>
        <label class="bk-field"><span>Treatment of interest</span>
          <select name="treatment" data-treatment-choices="<?php echo esc_attr(wp_json_encode($renewplus_booking_treatments)); ?>"><option value="">Not sure yet</option><?php foreach ($renewplus_booking_treatments['Hair Treatment'] as $o) echo '<option>' . esc_html($o) . '</option>'; ?></select></label>
        <label class="bk-field"><span>Preferred date</span><input type="date" name="date" id="bkDate"></label>
        <label class="bk-field bk-wide"><span>Message</span><textarea name="message" rows="3" placeholder="Tell us about your concern (optional)"></textarea></label>
      </div>
      <label class="bk-check"><input type="checkbox" name="consent" required><span>I agree to be contacted by Renew Plus about my enquiry.</span></label>
      <p class="bk-error" id="bkError" role="alert" hidden></p>
      <button class="btn btn-primary bk-submit" type="submit"><?php echo rp_h( 'rp_bk_submit' ); ?> <span>&rarr;</span></button>
    </form>
    <div class="bk-success" id="bkSuccess" hidden>
      <div class="bk-tick">&#10003;</div>
      <h2>Thank you<span id="bkName"></span>!</h2>
      <p><?php echo rp_h( 'rp_bk_success' ); ?></p>
      <button class="btn btn-primary" type="button" data-close-booking>Done</button>
    </div>
  </div>
</dialog>

<dialog class="booking" id="partnerModal" aria-labelledby="partnerTitle">
  <button class="bk-close" type="button" data-close-partner aria-label="Close partner enquiry form">&times;</button>
  <aside class="bk-side"><div class="bk-side-img" aria-hidden="true"></div><div class="bk-side-copy"><h3>Grow with Renew Plus</h3><ul><li>Trusted, growing brand</li><li>Advanced technology</li><li>Clinical &amp; staff training</li><li>Ongoing business support</li></ul></div></aside>
  <div class="bk-main">
    <form id="partnerForm" method="post" action="<?php echo esc_url( admin_url( 'admin-post.php' ) ); ?>" data-endpoint="<?php echo esc_url( admin_url( 'admin-ajax.php' ) ); ?>" data-ajax="1">
      <input type="hidden" name="action" value="renewplus_submit_enquiry"><input type="hidden" name="form_id" value="partner-enquiry"><input type="hidden" name="enquiry_for" value="Partner">
      <?php wp_nonce_field( 'renewplus_submit_enquiry', 'renewplus_form_nonce' ); ?>
      <p class="eyebrow">FRANCHISE ENQUIRY</p><h2 id="partnerTitle">Partner with us</h2><p class="bk-sub">Tell us about yourself and our franchise team will get in touch.</p>
      <div class="bk-grid"><label class="bk-field"><span>Full name *</span><input required type="text" name="name" autocomplete="name" placeholder="Your name"></label><label class="bk-field"><span>Phone *</span><input required type="tel" name="phone" autocomplete="tel" pattern="[0-9+()\-\s]{8,16}" placeholder="+91 98765 43210"></label><label class="bk-field"><span>Email *</span><input required type="email" name="email" autocomplete="email" placeholder="you@example.com"></label><label class="bk-field"><span>Proposed city *</span><input required type="text" name="city" placeholder="City / location"></label><label class="bk-field"><span>Investment capacity</span><select name="investment"><option value="">Select a range</option><option>Below ₹25 lakh</option><option>₹25 – 50 lakh</option><option>₹50 lakh – 1 crore</option><option>Above ₹1 crore</option></select></label><label class="bk-field"><span>Background</span><select name="background"><option value="">Select one</option><option>Doctor / medical professional</option><option>Existing clinic / salon owner</option><option>Business owner / investor</option><option>Other</option></select></label><label class="bk-field bk-wide"><span>Message</span><textarea name="message" rows="3" placeholder="Anything you would like us to know (optional)"></textarea></label></div>
      <label class="bk-check"><input type="checkbox" name="consent" required><span>I agree to be contacted by Renew Plus about my enquiry.</span></label><p class="bk-error" id="partnerError" role="alert" hidden></p><button class="btn btn-primary bk-submit" type="submit">Send Enquiry <span>&rarr;</span></button>
    </form>
    <div class="bk-success" id="partnerSuccess" hidden><div class="bk-tick">&#10003;</div><h2>Thank you<span id="partnerName"></span>!</h2><p>We have received your enquiry. Our franchise team will contact you shortly.</p><button class="btn btn-primary" type="button" data-close-partner>Done</button></div>
  </div>
</dialog>
