<link rel="stylesheet" type="text/css" href="{$PORG_ROOT_URL}{'css/menu/horizontal_menu.css'|porg_versioned}">
<link rel="stylesheet" type="text/css" href="{$PORG_ROOT_URL}{'css/pages/features.css'|porg_versioned}">
<link rel="stylesheet" type="text/css" href="{$PORG_ROOT_URL_PLUGINS}{'css/card/global_text_image.css'|porg_versioned}">
<link rel="stylesheet" type="text/css" href="{$PORG_ROOT_URL_PLUGINS}{'css/card/triple_true.css'|porg_versioned}">
<link rel="stylesheet" type="text/css" href="{$PORG_ROOT_URL_PLUGINS}{'css/card/get_started.css'|porg_versioned}">
<script src="{$PORG_ROOT_URL_PLUGINS}{'js/horizontal_menu.js'|porg_versioned}"></script>
<script src="{$PORG_ROOT_URL_PLUGINS}{'js/features_menu_content.js'|porg_versioned}"></script>


<section class="features-header container-fluid">
  <div class="row align-items-center">
    <div class="col-md-6 features-header-text">
      <h1 class="d-none d-md-block features-title"><span class="features-title-main">{'main title'|translate}</span>
      </h1>
      <h2 class="h1-mobile d-block d-md-none features-title"><span
          class="features-title-main">{'main title'|translate}</span></h2>
      <p>
        {'main description'|translate}
      </p>
    </div>
    <div class="col-md-6 text-center features-header-image">
      <img id="features-main-image" src="{$PORG_ROOT_URL}images/features/platform.webp"
        alt="Piwigo features illustration" class="img-fluid">
    </div>
  </div>
</section>


<div id="features-menu-anchor"></div>

<div class="horizontal-menu-sticky-wrapper">
  <nav
    class="horizontal-menu-container horizontal-menu-container--features d-flex align-items-center justify-content-start">
    <div class="horizontal-menu-track d-flex align-items-center justify-content-start">
      {include file='template/include/sub_menu/horizontal_menu_button.tpl' is_selected=true  label={'Import & Centralize'|translate} feature_key='upload'}
      {include file='template/include/sub_menu/horizontal_menu_button.tpl' is_selected=false label={'Organize your media'|translate} feature_key='organize'}
      {include file='template/include/sub_menu/horizontal_menu_button.tpl' is_selected=false label={'Search & Find'|translate} feature_key='search'}
      {include file='template/include/sub_menu/horizontal_menu_button.tpl' is_selected=false label={'Share & Collaborate'|translate} feature_key='share'}
      {include file='template/include/sub_menu/horizontal_menu_button.tpl' is_selected=false label={'Customize & Extend'|translate} feature_key='customize'}
      {include file='template/include/sub_menu/horizontal_menu_button.tpl' is_selected=false label={'Measure & Monitor'|translate} feature_key='measure'}
      {include file='template/include/sub_menu/horizontal_menu_button.tpl' is_selected=false label={'Security & Privacy'|translate} feature_key='security'}
    </div>
  </nav>
</div>

<div id="features-menu-content" class="features-menu-content">
  <div class="feature-section is-active" data-feature-section="upload">
    {include file='template/features/upload.tpl'}
  </div>
  <div class="feature-section" data-feature-section="organize">
    {include file='template/features/organize.tpl'}
  </div>
  <div class="feature-section" data-feature-section="search">
    {include file='template/features/search.tpl'}
  </div>
  <div class="feature-section" data-feature-section="share">
    {include file='template/features/share.tpl'}
  </div>
  <div class="feature-section" data-feature-section="customize">
    {include file='template/features/customize.tpl'}
  </div>
  <div class="feature-section" data-feature-section="measure">
    {include file='template/features/measure.tpl'}
  </div>
  <div class="feature-section" data-feature-section="security">
    {include file='template/features/security.tpl' security_sub1_image=$SECURITY_SUB1_IMAGE}
  </div>
</div>

<div class="mb-5">
  {include file="template/include/card/short_get_started_cta.tpl" }
</div>
