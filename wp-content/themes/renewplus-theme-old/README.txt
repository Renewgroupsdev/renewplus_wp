RENEW PLUS WORDPRESS THEME
=========================

Theme folder: renewplus-theme
Companion plugin: Renew Plus Core (required for clinic/treatment/result/testimonial/slide content types and enquiry handling).

INSTALLATION
1. In WordPress Admin go to Plugins > Add New Plugin > Upload Plugin and upload renewplus-core.zip. Activate it.
2. Go to Appearance > Themes > Add New Theme > Upload Theme and upload renewplus-theme.zip. Activate it.
3. Go to Settings > Permalinks and click Save Changes once.
4. Go to Appearance > Customize > Renew Plus Homepage to edit the available presentation settings.
5. Use Appearance > Menus to assign Header Navigation and footer menus.
6. Use Renew Plus Core in the dashboard to add Clinics, Treatments, Patient Transformations, Patient Testimonials and Homepage Sliders.
7. Set the WordPress Site Icon under Appearance > Customize > Site Identity for favicon support.
8. Create pages and choose the “Renew Plus About” template for the About page. Set the homepage under Settings > Reading if not automatically assigned.

SHORTCODES
[renewplus_clinics columns="4" limit="4"]
[renewplus_treatments category="hair" columns="4" limit="8"]
[renewplus_results category="skin" limit="8"]
[renewplus_testimonials limit="3"]
[renewplus_slider id="123"]
[renewplus_contact_form id="patient-enquiry"]
[renewplus_contact_form id="partner-enquiry"]

NOTES / SCOPE
- The theme ports the supplied homepage2.html body and associated CSS, JavaScript and assets to WordPress, and includes basic page, blog, search, archive, 404 and About templates.
- Customizer controls include hero copy, key section headings, phone, header strip text, footer description, copyright and global colors/content width. The source prompt lists additional repeater-style controls and more extensive slider, SMTP, email template, form-builder and enquiry workflow requirements that are not all implemented in this starter deliverable.
- The companion plugin provides custom content types, metadata fields, shortcode renderers and a secure nonce-checked basic enquiry form. It is not a complete configurable form builder or SMTP management system. Configure SMTP through a reputable SMTP plugin and test delivery.
- The supplied HTML files are used as visual/source reference. The homepage content itself is preserved from homepage2.html; other source HTML pages are not all automatically converted into dedicated editable WordPress templates in this package.
- Review all content, links, contact details, image permissions and email settings before going live. Take a backup and test in staging.
