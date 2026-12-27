{* Piwigo 17 reuses the layout of the Piwigo 16 release page (css/pages/release16.css + js/release16.js) *}
<link rel="stylesheet" type="text/css" href="{$PORG_ROOT_URL}{'css/pages/release16.css'|porg_versioned}">
<script src="{$PORG_ROOT_URL_PLUGINS}{'js/release16.js'|porg_versioned}"></script>

{* until a 17.x maintenance release exists, $download_versions is empty: download 17.0.0 itself *}
{if !empty($download_versions)}
  {assign var=latest_download_version value=$download_versions[0].version}
{else}
  {assign var=latest_download_version value=$version}
{/if}

<section class="container release-notes-intro release-top">
  <div class="row align-items-center">
    <div class="col-12 col-md-6 release-top-left">
      <h1 class="orange-text mb-3">Piwigo 17</h1>
      <p class="h1-subtitle release-title mb-4">{'pwg_org_release17_title'|translate}</p>

{if $is_preview}
      <div class="release-preview">
        <p class="mb-1"><strong>{'pwg_org_release17_preview'|translate}</strong></p>
        <p class="mb-0">{'pwg_org_release17_preview_date'|translate:$released_on}</p>
      </div>
{else}
      <div class="mb-2">
        {include file='template/include/buttons/button.tpl' variant='menu_btn_green' label={'Download Piwigo %s'|translate:$latest_download_version}
        href="//piwigo.org/download/dlcounter.php?code={$latest_download_version}"}
      </div>

      <p class="release-date mb-3"><i class="icon-pwg"></i> {'Released on %s'|translate:$released_on}</p>

      <a href="#download_details"
        class="release-date threec-text underlined-text">{'Download details and older versions'|translate}</a>
{/if}

    </div>
    <div class="col-sm-12 col-md-6 text-center">
      <p class="intro-text intro-text2_10" id="intro-main-text">{'pwg_org_release17_intro_desc'|translate}</p>
      <p class="intro-text intro-text2_10 mb-0">{'pwg_org_release17_intro_short_text'|translate}</p>
    </div>
  </div>
</section>

<section class="container-fluid mb-5 banner">
  <div class="row text-center">
    <img class="piwigo-realease-banner px-0" src="https://ressources.piwigo.com/uploads/c/v/7/cv7jpz6hf8//2026/12/22/20261222135325-4c2591bd.webp">
  </div>
</section>

<a href="#release_menu" class="btn-back-to-menu" title="go to menu"><i class="icon-down-open"></i></a>


<section class="container mb-5">
  <div class="row version-16-content pt-5">
    <div class="col-md-4 pe-md-5">
      <div class="version-16-nav-card" id="release_menu">

        <p class="country-testimonial nav-card-title h2">{'On this page'|translate}</p>

        <nav class="nav flex-column mt-3 version-16-nav-list v16" aria-label="On this page">
          <a class="nav-link minimenus-item icon-star-1"
            href="#macadamia">{'pwg_org_release17_menu_macadamia'|translate}</a>
          <a class="nav-link minimenus-item icon-star-1"
            href="#people">{'pwg_org_release17_menu_people'|translate}</a>
          <a class="nav-link minimenus-item icon-star-1"
            href="#piwigo_ai">{'pwg_org_release17_menu_piwigo_ai'|translate}</a>
          <a class="nav-link minimenus-item icon-star-1"
            href="#global_search">{'pwg_org_release17_menu_global_search'|translate}</a>
          <div class="interview-nav-item">
            <a class="interview-nav-link nav-link minimenus-item icon-icon28"
              href="#interview_martin">{'Interview %s'|translate:'Martin'}</a>
          </div>
          <a class="nav-link minimenus-item icon-star-1"
            href="#mosaic_view">{'pwg_org_release17_menu_mosaic_view'|translate}</a>
          <a class="nav-link minimenus-item icon-paint"
            href="#batch_manager">{'pwg_org_release17_menu_batch_manager'|translate}</a>
          <a class="nav-link minimenus-item icon-arrows-cw"
            href="#installer">{'pwg_org_release17_menu_installer'|translate}</a>
          <a class="nav-link minimenus-item icon-paint"
            href="#admin_messages">{'pwg_org_release17_menu_admin_messages'|translate}</a>
          <a class="nav-link minimenus-item icon-wrench"
            href="#api">{'pwg_org_release17_menu_api'|translate}</a>
          <a class="nav-link minimenus-item icon-wrench"
            href="#technical_features">{'pwg_org_release17_menu_technical_features'|translate}</a>
{if !$is_preview}
          <a class="nav-link minimenus-item icon-download"
            href="#download_details">{'pwg_org_release16_menu_download_details'|translate}</a>
{/if}
        </nav>

      </div>
    </div>
    <div class="col-md-8">
      {* version content *}
      <div class="accordion accordion-flush release-version-accordion" id="releaseVersionAccordion">
        {foreach $download_versions as $download_version}
          <div class="accordion-item mb-3 border-0">
            <button class="accordion-button collapsed release-version-button" type="button" data-bs-toggle="collapse"
              data-bs-target="#collapse-{$download_version.version|replace:'.':'-'}" aria-expanded="false"
              aria-controls="collapse-{$download_version.version|replace:'.':'-'}" id="button-{$download_version.version|replace:'.':'-'}">
              <h2 class="release-version-title mb-0 h4">Piwigo {$download_version.version}:
                {$download_version.features|join:', '} • <span
                  class="release-version-date">{$download_version.released_on}</span></h2>
              <i class="icon-down-open release-version-toggle-icon" aria-hidden="true"></i>
            </button>
            <div id="collapse-{$download_version.version|replace:'.':'-'}" class="accordion-collapse collapse"
              aria-labelledby="heading-{$download_version.version|replace:'.':'-'}"
              data-bs-parent="#releaseVersionAccordion">
              <div class="accordion-body">
                {include file='template/release_content_partial.tpl' bugs=$download_version.bugs known_issues=$download_version.known_issues news_languages=$download_version.news_languages updated_languages=$download_version.updated_languages features=$download_version.features_items branch=$branch upgrade_from=$upgrade_from version=$download_version.version upgrade_code=$upgrade_code URL=$URL}
              </div>
            </div>
          </div>
        {/foreach}

        <script>
          document.addEventListener('DOMContentLoaded', function() {
            var accordion = document.getElementById('releaseVersionAccordion');

            accordion.addEventListener('show.bs.collapse', function(event) {
              var button = document.getElementById(event.target.id.replace('collapse-', 'button-'));
              if (button) {
                var h4 = button.querySelector('.release-version-title');
                if (h4) {
                  h4.classList.add('dark-text');
                }
              }
            });

            accordion.addEventListener('hide.bs.collapse', function(event) {
              var button = document.getElementById(event.target.id.replace('collapse-', 'button-'));
              var h4 = button.querySelector('.release-version-title');
              h4.classList.remove('dark-text');
            });
          });
        </script>
      </div>

      {* Macadamia theme (17.0.0beta1, section A) *}
      <div class="section-part justify-content-center text-center">
        <h2 class="h3" id="macadamia">{'pwg_org_release17_title_macadamia'|translate}<span
            class="badge badge-new icon-star-1">{'pwg_org_release17_new_badge'|translate}</span></h2>

        <p class="col-sm-10 col-md-8 descriptive-text">{'pwg_org_release17_macadamia_desc'|translate}</p>

        <img src="https://ressources.piwigo.com/i?/uploads/c/v/7/cv7jpz6hf8//2026/11/27/20261127224502-c6ea97cb-la.png"
          class="screenshot">

        <p class="sub-h3">{'pwg_org_release17_macadamia_desc2'|translate}</p>

        <img src="https://ressources.piwigo.com/i?/uploads/c/v/7/cv7jpz6hf8//2026/11/27/20261127225114-81543d38-la.png"
          class="screenshot">

        <p class="sub-h3">{'pwg_org_release17_macadamia_desc3'|translate}</p>

        <img src="https://ressources.piwigo.com/i?/uploads/c/v/7/cv7jpz6hf8//2026/11/27/20261127224503-d7991ee8-la.png"
          class="screenshot">

        <p class="sub-h3">{'pwg_org_release17_macadamia_desc4'|translate}</p>

        <img src="https://ressources.piwigo.com/i?/uploads/c/v/7/cv7jpz6hf8//2026/11/27/20261127224503-dda186f4-la.png"
          class="screenshot">

        <p class="sub-h3">{'pwg_org_release17_macadamia_desc5'|translate}</p>
      </div>

      {* People (17.0.0beta1 section B + 17.0.0beta2 section A) *}
      <div class="section-part">
        <h2 class="h3" id="people">{'pwg_org_release17_title_people'|translate}<span
            class="badge badge-new icon-star-1">{'pwg_org_release17_new_badge'|translate}</span></h2>

        <p class="col-sm-10 col-md-8 descriptive-text">{'pwg_org_release17_people_desc'|translate}</p>

        <img src="https://ressources.piwigo.com/i?/uploads/c/v/7/cv7jpz6hf8//2026/11/27/20261127231324-5a05524c-la.png"
          class="screenshot">

        <p class="sub-h3">{'pwg_org_release17_people_desc2'|translate}</p>

        <img src="https://ressources.piwigo.com/i?/uploads/c/v/7/cv7jpz6hf8//2026/12/04/20261204174227-dbd9f5ed-la.png"
          class="screenshot">

        <p class="sub-h3">{'pwg_org_release17_people_desc3'|translate}</p>

        <img src="https://ressources.piwigo.com/i?/uploads/c/v/7/cv7jpz6hf8//2026/12/04/20261204174227-0069a6e6-xx.png"
          class="screenshot">

        <p class="sub-h3">{'pwg_org_release17_people_desc4'|translate}</p>

        <img src="https://ressources.piwigo.com/i?/uploads/c/v/7/cv7jpz6hf8//2026/12/05/20261205124803-c9db8c51-la.png"
          class="screenshot">

        <p class="sub-h3">{'pwg_org_release17_people_desc5'|translate}</p>
      </div>

      {* Piwigo AI (17.0.0beta2 section B + 17.0.0beta3 section D) *}
      <div class="section-part">
        <h2 class="h3" id="piwigo_ai">{'pwg_org_release17_title_piwigo_ai'|translate}<span
            class="badge badge-new icon-star-1">{'pwg_org_release17_new_badge'|translate}</span></h2>

        <p class="col-sm-10 col-md-8 descriptive-text">{'pwg_org_release17_piwigo_ai_desc'|translate}</p>

        <img src="https://ressources.piwigo.com/i?/uploads/c/v/7/cv7jpz6hf8//2026/12/05/20261205123749-713b4e40-la.png"
          class="screenshot">

        <p class="sub-h3">{'pwg_org_release17_piwigo_ai_desc2'|translate}</p>

        <img src="https://ressources.piwigo.com/i?/uploads/c/v/7/cv7jpz6hf8//2026/12/05/20261205123750-240cd09b-la.png"
          class="screenshot">

        {* TODO check the open beta conditions (100 photos per day) are still valid on release day *}
        <p class="sub-h3">{'pwg_org_release17_piwigo_ai_desc3'|translate}</p>
      </div>

      {* Global search in administration (17.0.0beta1 section C) *}
      <div class="section-part">
        <h2 class="h3" id="global_search">{'pwg_org_release17_title_global_search'|translate}<span
            class="badge badge-new icon-star-1">{'pwg_org_release17_new_badge'|translate}</span></h2>

        <p class="col-sm-10 col-md-8 descriptive-text">{'pwg_org_release17_global_search_desc'|translate}</p>

        <img src="https://ressources.piwigo.com/i?/uploads/c/v/7/cv7jpz6hf8//2026/11/27/20261127231532-d244d8fb-la.png"
          class="screenshot">

        <p class="sub-h3">{'pwg_org_release17_global_search_desc2'|translate}</p>
      </div>

      <div id="interview_martin" class="interview-container">
        <div class="interview interview-photo-left">
          <i class="icon-icon28"></i>
          <img class="photo"
            src="https://ressources.piwigo.com/i?/uploads/c/v/7/cv7jpz6hf8//2026/12/22/20261222143613-fc265125-me.webp">
          <div class="interview-text">
            <p class="first">{'pwg_org_release17_interview_martin'|translate}</p>
            <p>{'pwg_org_release17_interview_martin_part2'|translate}</p>
            <div class="interview-signature text-end name-testimonial"><a href="https://github.com/MartinCozic">Martin</a></div>
          </div>
        </div>
      </div>

      {* Album manager, mosaic view (17.0.0beta3 section A) *}
      <div class="section-part">
        <h2 class="h3" id="mosaic_view">{'pwg_org_release17_title_mosaic_view'|translate}<span
            class="badge badge-new icon-star-1">{'pwg_org_release17_new_badge'|translate}</span></h2>

        <p class="col-sm-10 col-md-8 descriptive-text">{'pwg_org_release17_mosaic_view_desc'|translate}</p>

        <img src="https://ressources.piwigo.com/i?/uploads/c/v/7/cv7jpz6hf8//2026/12/12/20261212220513-c286a1a9-la.png"
          class="screenshot">

        <p class="sub-h3">{'pwg_org_release17_mosaic_view_desc2'|translate}</p>

        <img src="https://ressources.piwigo.com/i?/uploads/c/v/7/cv7jpz6hf8//2026/12/12/20261212220621-fd9435d0-la.png"
          class="screenshot">

        <p class="sub-h3">{'pwg_org_release17_mosaic_view_desc3'|translate}</p>
      </div>

      {* Emojis (17.0.0beta3 section C) *}
      <div class="section-framed-container" id="emojis">
        <div class="section-part section-framed position-relative">
          <i class="icon-idea"></i>
          <h2 class="h3">{'pwg_org_release17_title_emojis'|translate}</h2>
          <p>{'pwg_org_release17_emojis_desc'|translate}</p>
        </div>
      </div>

      {* Batch manager (17.0.0beta1 sections D and E) *}
      <div class="section-part">
        <h2 class="h3" id="batch_manager">{'pwg_org_release17_title_batch_manager'|translate}<span
            class="badge badge-refresh icon-paint">{'pwg_org_release17_badge_refresh'|translate}</span></h2>

        <p class="col-sm-10 col-md-8 descriptive-text">{'pwg_org_release17_batch_manager_desc'|translate}</p>

        <img src="https://ressources.piwigo.com/i?/uploads/c/v/7/cv7jpz6hf8//2026/11/27/20261127232647-21e4dce7-la.png"
          class="screenshot">

        <p class="sub-h3">{'pwg_org_release17_batch_manager_desc2'|translate}</p>

        <img src="https://ressources.piwigo.com/i?/uploads/c/v/7/cv7jpz6hf8//2026/11/27/20261127233012-1cd3a57c-sm.png"
          class="screenshot">

        <p class="sub-h3">{'pwg_org_release17_batch_manager_desc3'|translate}</p>
      </div>

      {* Installation (17.0.0beta1 section F) *}
      <div class="section-part">
        <h2 class="h3" id="installer">{'pwg_org_release17_title_installer'|translate}<span
            class="badge badge-redesign icon-arrows-cw">{'pwg_org_release17_badge_redesign'|translate}</span></h2>

        <p class="col-sm-10 col-md-8 descriptive-text">{'pwg_org_release17_installer_desc'|translate}</p>

        <img src="https://ressources.piwigo.com/i?/uploads/c/v/7/cv7jpz6hf8//2026/11/27/20261127234229-cff88dd6-la.png"
          class="screenshot">

        <p class="sub-h3">{'pwg_org_release17_installer_desc2'|translate}</p>

        <img src="https://ressources.piwigo.com/i?/uploads/c/v/7/cv7jpz6hf8//2026/11/27/20261127234229-268dc144-xl.png"
          class="screenshot">

        <p class="sub-h3">{'pwg_org_release17_installer_desc3'|translate}</p>
      </div>

      {* Admin messages (17.0.0beta1 section G) *}
      <div class="section-part">
        <h2 class="h3" id="admin_messages">{'pwg_org_release17_title_admin_messages'|translate}<span
            class="badge badge-refresh icon-paint">{'pwg_org_release17_badge_refresh'|translate}</span></h2>

        <p class="col-sm-10 col-md-8 descriptive-text">{'pwg_org_release17_admin_messages_desc'|translate}</p>

        <img src="https://ressources.piwigo.com/i?/uploads/c/v/7/cv7jpz6hf8//2026/11/27/20261127234829-c99957f0-sm.png"
          class="screenshot">
      </div>

      <div id="technical_features" class="section-part technical-features">
        <div class="row justify-content-center">
          <h2 class="h3">{'Technical features'|translate}</h2>

          <div class="col-md-8">
            <p class="text-center" id="technical-first-paragraph">
              {'pwg_org_release17_end_notes'|translate} <a
                href="https://github.com/Piwigo/Piwigo/wiki/Technical-changes-in-Piwigo-17"
                class="icon-info-circled">{'pwg_org_release17_end_notes2'|translate}</a>.
              {'pwg_org_release17_end_notes3'|translate}</p>
          </div>

          {* minimum versions from include/constants.php and include/dblayer/functions_mysqli.inc.php (17.0.0RC1) *}
          <h3 class="h4">{'pwg_org_release17_compatibility'|translate}</h3>
          <p class="descriptive-text">{'pwg_org_release17_compatibility_desc'|translate}</p>

          <h3 class="h4">{'pwg_org_release17_tech_features_innodb'|translate}</h3>
          <p class="descriptive-text">{'pwg_org_release17_tech_features_innodb_desc'|translate}
            <br><br>
            {'pwg_org_release17_tech_features_innodb_desc2'|translate}
          </p>

          {* tag search: issues #2646, #2650. Album deletion: issue #2418 *}
          <h3 class="h4">{'pwg_org_release17_tech_features_performance'|translate}</h3>
          <p class="descriptive-text">{'pwg_org_release17_tech_features_performance_desc'|translate}
            <br><br>
            {'pwg_org_release17_tech_features_performance_desc2'|translate}
          </p>

          {* API: issues #981, #2626, #2628, #2629, #2638, #2642 *}
          <h3 class="h4" id="api">{'pwg_org_release17_tech_features_api'|translate}</h3>
          <p class="descriptive-text">{'pwg_org_release17_tech_features_api_desc'|translate}
            <br><br>
            {'pwg_org_release17_tech_features_api_desc2'|translate}
            <br><br>
            {'pwg_org_release17_tech_features_api_desc3'|translate}
            <br><br>
            {'pwg_org_release17_tech_features_api_desc4'|translate}
          </p>

          {* upload: issues #2550, #2625 *}
          <h3 class="h4">{'pwg_org_release17_tech_features_mime'|translate}</h3>
          <p class="descriptive-text">{'pwg_org_release17_tech_features_mime_desc'|translate}
            <br><br>
            {'pwg_org_release17_tech_features_mime_desc2'|translate}
          </p>
        </div>
      </div>

    </div>
</section>

{if !$is_preview}
<section class="container" id="download_details">
  <div class="row justify-content-center">
    <div class="col-11 col-md-10 dowload-other-versions">
      <div class="row justify-content-center">
        <div class="col-12 col-md-7 text-center">
          <h2 class="mb-5 text-center">{'Download details and older versions'|translate}</h2>
        </div>
      </div>

      <div class="table-responsive">
        <table class="table align-middle download-versions-table mb-0">
          <thead>
            <tr>
              <th scope="col">{'Version'|translate}</th>
              <th scope="col">{'Checksum'|translate}</th>
              <th scope="col">{'Release date'|translate}</th>
            </tr>
          </thead>
          <tbody>
            {foreach $download_versions as $download_version}
              <tr>
                <td class="text-version">{$download_version.version} {if $download_version@first}<span
                    class="btn-menu badge-latest">{'Latest'|translate}</span>{/if}</td>
                <td class="text-checksum">{$download_version.md5sum}</td>
                <td class="release-date">{$download_version.released_on}</td>
                <td class="text-end">
                  <a href="{$download_version.download_url}" class="orange-text release-date">
                    <i class="icon-download pe-1"></i>{'Download'|translate}
                  </a>
                </td>
                <td class="text-end">
                  <a href="{$releases_url}-{$download_version.version}" class="dark-text release-date">
                    <i class="icon-info-circled-1 pe-1"></i><span class="d-none d-md-inline">{'Details'|translate}</span>
                  </a>
                </td>
              </tr>
            {/foreach}
            <tr>
              <td class="text-version">{$version} {if empty($download_versions)}<span
                  class="btn-menu badge-latest">{'Latest'|translate}</span>{/if}</td>
              <td class="text-checksum">{$md5sum}</td>
              <td class="release-date">{$released_on}</td>
              <td class="text-end">
                <a href="//piwigo.org/download/dlcounter.php?code={$version}" class="orange-text release-date">
                  <i class="icon-download pe-1"></i>{'Download'|translate}
                </a>
              </td>
              <td class="text-end">
                <a href="{$releases_url}-{$version}" class="dark-text release-date">
                  <i class="icon-info-circled-1 pe-1"></i><span class="d-none d-md-inline">{'Details'|translate}</span>
                </a>
              </td>
            </tr>
          </tbody>
        </table>
      </div>
    </div>
  </div>
</section>
{/if}
