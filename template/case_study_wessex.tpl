<link rel="stylesheet" type="text/css" href="{$PORG_ROOT_URL}{'css/pages/cases.css'|porg_versioned}">
<link rel="stylesheet" type="text/css" href="{$PORG_ROOT_URL}{'css/pages/release16.css'|porg_versioned}">

<section class="container cases-header">
  <div class="row justify-content-center">
    <div class="col-md-3"></div>
    <div class="col-md-5 col-8 text-center mb-5">
      <img src="https://ressources.piwigo.com/i?/uploads/c/v/7/cv7jpz6hf8//2026/07/09/20260709154431-03be5e31-me.webp" alt="Logo ect" class="img-fluid w-100">
    </div>
    <div class="col-md-3"></div>
    <div class="col-md-10 text-center">
      <h1 class="text-center">{'porg_cases_wessex_title'|translate}</h1>
    </div>
  </div>
</section>

<section class="client-full-width-banner-wessex"></section>

<a href="#release_menu" class="btn-back-to-menu d-md-none" title="go to menu"><i class="icon-down-open"></i></a>

<section class="container mb-5">
  <div class="row version-16-content pt-5">
    <div class="col-md-4 pe-md-5">
      <div class="sidebar-sticky">
        <div class="version-16-nav-card" id="release_menu">

          <h2 class="country-testimonial nav-card-title">{'On this page'|translate}</h2>

          <nav class="nav flex-column mt-3 version-16-nav-list" aria-label="On this page">
            <a class="nav-link minimenus-item icon-flash-1"
              href="#challenge">{'The challenge'|translate}</a>
            <a class="nav-link minimenus-item icon-pwg"
              href="#choice">{'The choice of Piwigo'|translate}</a>
            <a class="nav-link minimenus-item icon-monk"
              href="#deploy">{'porg_cases_wessex_deploy_title'|translate}</a>
            <a class="nav-link minimenus-item icon-star-1"
              href="#benefits">{'Benefits'|translate}</a>
          </nav>

        </div>

        <div class="trial-card text-center d-none d-md-block">

          <h3 class="h3-mobile text-center mb-1">{'porg_cases_start_title'|translate}</h3>
          <p class="text-center mb-5">{'porg_cases_start_description'|translate}</p>
          {include file='template/include/buttons/button.tpl' variant='cta_primary' label={'Start your free trial'|translate} href="{$PORG_ROOT}{$URL.signup}"}

        </div>
      </div>
    </div>
    <div class="col-md-8">

      <p class="mb-5">{'porg_cases_wessex_description'|translate}</p>

      <div class="section-part justify-content-center text-center" id="challenge">
        <h2 class="mb-4">{'porg_cases_wessex_challenge_title'|translate}</h2>

        <p class="mb-5">{'porg_cases_wessex_challenge_description'|translate}</p>

        <div class="testi-card mt-5">
          <i class="icon-quote main-green-text"></i>
          <p class="p-testimonial testi-text mb-0">{'porg_cases_wessex_challenge_text'|translate}</p>
          <div class="testi-footer">

            <p class="name-testimonial mb-0">Tom Chippendale <span class="p-testimonial testi-role mb-0">{'porg_cases_wessex_benefits_person'|translate}</span></p>
            
            <a href="https://www.wessexwater.co.uk" target="_blank" rel="noopener noreferrer" class="testi-author-link sector-testimonial pink-text">{'porg_cases_wessex_benefits_structure'|translate}<i class="icon-ext1 secondary-pink-text ms-1"></i><i class="icon-ext2 secondary-pink-text ms-1"></i></a>

          </div>
        </div>

      </div>

      <div class="section-framed-container" id="choice">
        <h2 class="mb-4">{'The choice of Piwigo'|translate}</h2>

        <p class="mb-5">{'porg_cases_wessex_choice_description'|translate}</p>

        <div class="testi-card mt-5 mb-4">
          <i class="icon-quote main-green-text"></i>
          <p class="p-testimonial testi-text mb-0">{'porg_cases_wessex_choice_text'|translate}</p>
          <div class="testi-footer">

            <p class="name-testimonial mb-0">Tom Chippendale</p>
            {* <p class="p-testimonial testi-role mb-0">{'porg_cases_wessex_benefits_person'|translate}</p>
            <a href="https://www.wessexwater.co.uk" target="_blank" rel="noopener noreferrer" class="testi-author-link sector-testimonial pink-text">{'porg_cases_wessex_benefits_structure'|translate}<i class="icon-ext1 secondary-pink-text ms-1"></i><i class="icon-ext2 secondary-pink-text ms-1"></i></a>

            <p class="sector-testimonial mb-0 mt-1 dark-text"><i class="icon-cloud-oneplace pink-text me-1"></i>Piwigo {'Cloud'|translate}</p> *}
          </div>
        </div>

      </div>

      <div class="section-framed-container" id="deploy">
        <h2 class="mb-4">{'porg_cases_wessex_deploy_title'|translate}</h2>

        <p class="mb-5">{'porg_cases_wessex_deploy_description'|translate}</p>

        <div class="testi-card mt-5 mb-4">
          <i class="icon-quote main-green-text"></i>
          <p class="p-testimonial testi-text mb-0">{'porg_cases_wessex_deploy_text'|translate}</p>
          <div class="testi-footer">

            <p class="name-testimonial mb-0">Tom Chippendale</p>
            {* <p class="p-testimonial testi-role mb-0">{'porg_cases_wessex_benefits_person'|translate}</p>
            <a href="https://www.wessexwater.co.uk" target="_blank" rel="noopener noreferrer" class="testi-author-link sector-testimonial pink-text">{'porg_cases_wessex_benefits_structure'|translate}<i class="icon-ext1 secondary-pink-text ms-1"></i><i class="icon-ext2 secondary-pink-text ms-1"></i></a>

            <p class="sector-testimonial mb-0 mt-1 dark-text"><i class="icon-cloud-oneplace pink-text me-1"></i>Piwigo {'Cloud'|translate}</p> *}
          </div>
        </div>

        <img src="https://ressources.piwigo.com/i?/uploads/c/v/7/cv7jpz6hf8//2026/07/09/20260709154431-a2fb2b3f-la.webp" class="mb-0 w-100 object-fit-cover rounded">

      </div>

      <div id="benefits" class="section-part technical-features">
        <h2 class="mb-4">{'Benefits'|translate}</h2>

        <p class="mb-5">{'porg_cases_wessex_benefits_description'|translate}</p>

        <div class="testi-card">
          <i class="icon-quote main-green-text"></i>
          <p class="p-testimonial testi-text mb-0">{'porg_cases_wessex_benefits_text'|translate}</p>
          <div class="testi-footer">

            <p class="name-testimonial mb-0">Tom Chippendale</p>
            {* <p class="p-testimonial testi-role mb-0">{'porg_cases_wessex_benefits_person'|translate}</p>
            <a href="https://www.wessexwater.co.uk" target="_blank" rel="noopener noreferrer" class="testi-author-link sector-testimonial pink-text">{'porg_cases_wessex_benefits_structure'|translate}<i class="icon-ext1 secondary-pink-text ms-1"></i><i class="icon-ext2 secondary-pink-text ms-1"></i></a>

            <p class="sector-testimonial mb-0 mt-1 dark-text"><i class="icon-cloud-oneplace pink-text me-1"></i>Piwigo {'Cloud'|translate}</p> *}
          </div>

        <div class="trial-card text-center d-md-none mt-4">

          <h3 class="h3-mobile text-center mb-1">{'porg_cases_start_title'|translate}</h3>
          <p class="text-center mb-5">{'porg_cases_start_description'|translate}</p>
          {include file='template/include/buttons/button.tpl' variant='cta_primary' label={'Start your free trial'|translate}
          href="{$PORG_ROOT}{$URL.signup}"}

        </div>
      </div>

    </div>
  </div>
</section>

<section class="container bottom-section">
  <div class="row justify-content-center align-items-stretch">
    <h3 class="mb-4">{'More case studies'|translate}</h3>
    <div class="row px-0">

      <div class="col-lg-3 col-md-6 mb-4 d-flex">
        <div class="case-card h-100 d-flex flex-column">
          <img src="https://ressources.piwigo.com/i?/uploads/c/v/7/cv7jpz6hf8//2022/05/11/20220511105711-334521c6-me.png" class="card-img-top">
          <div class="card-body d-flex flex-column">
            <h3 class="card-title main-menu-item-title my-4">{'porg_cases2_title'|translate}</h3>
            <div class="mt-auto pt-2">
              {include file='template/include/buttons/button.tpl' variant='menu_btn_blue' label={'Read customer story'|translate} href="{$PORG_ROOT}{$URL.case_study_indre}" class="card-btn w-100"}
            </div>
          </div>
        </div>
      </div>
      <div class="col-lg-3 col-md-6 mb-4 d-flex">
        <div class="case-card h-100 d-flex flex-column">
          <img src="https://ressources.piwigo.com/i?/uploads/c/v/7/cv7jpz6hf8//2022/05/11/20220511105653-ba73b387-me.png" class="card-img-top">
          <div class="card-body d-flex flex-column">
            <h3 class="card-title main-menu-item-title my-4">{'porg_cases4_title'|translate}</h3>
            <div class="mt-auto pt-2">
              {include file='template/include/buttons/button.tpl' variant='menu_btn_blue' label={'Read customer story'|translate} href="{$PORG_ROOT}{$URL.case_study_ect}" class="card-btn w-100"}
            </div>
          </div>
        </div>
      </div>
      <div class="col-lg-3 col-md-6 mb-4 d-flex">
        <div class="case-card h-100 d-flex flex-column">
          <img src="https://ressources.piwigo.com/i?/uploads/c/v/7/cv7jpz6hf8//2022/05/11/20220511105738-69c84770-me.png" class="card-img-top">
          <div class="card-body d-flex flex-column">
            <h3 class="card-title main-menu-item-title my-4">{'porg_cases5_title'|translate}</h3>
            <div class="mt-auto pt-2">
              {include file='template/include/buttons/button.tpl' variant='menu_btn_blue' label={'Read customer story'|translate} href="{$PORG_ROOT}{$URL.case_study_cotentin}" class="card-btn w-100"}
            </div>
          </div>
        </div>
      </div>
      <div class="col-lg-3 col-md-6 mb-4 d-flex">
        <div class="case-card h-100 d-flex flex-column">
          <img src="https://ressources.piwigo.com/i?/uploads/c/v/7/cv7jpz6hf8//2026/07/09/20260709111938-507d82ee-me.webp" class="card-img-top">
          <div class="card-body d-flex flex-column">
            <h3 class="card-title main-menu-item-title my-4">{'porg_cases3_title'|translate}</h3>
            <div class="mt-auto pt-2">
              {include file='template/include/buttons/button.tpl' variant='menu_btn_blue' label={'Read customer story'|translate} href="{$PORG_ROOT}{$URL.case_study_icam}" class="card-btn w-100"}
            </div>
          </div>
        </div>
      </div>
    </div>
  </div>
</section>

<script src="{$PORG_ROOT_URL_PLUGINS}{'js/cases.js'|porg_versioned}"></script>