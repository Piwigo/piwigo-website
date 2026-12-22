<section class="container-fluid release11-header">
  <div class="row text-center">
    <img class="piwigo12-img px-0" src="{$PORG_ROOT_URL}/images/changelogs/12/piwigo12-features-matrix.webp">
  </div>
</section>

{include file="template/release_top_sections.tpl"}

<div id="releaseNotesMain" class="major-release">


<section class="container release-notes-intro">
  <div class="row">
    <div class="text-center">
      <p class="intro-text text-center mb-2" id="intro-title">{'porg_v12_intro1'|translate}</p>
      <p class="intro-text intro-text2_10 text-center mb-2" id="intro-main-text">{'porg_v12_intro2'|translate}</p>
      <p class="intro-text text-center">{'porg_v12_intro3'|translate}</p>
    </div>
  </div>
</section>


<section id="release_menu" class="container release-menu">
  <div class="release-menu-title-line"><div class="release-menu-title">{'The menu'|translate}</div></div>
  <div class="release-menu-content-container">
    <div class="row release-menu-content">
      <div class="col-md-4">
        <ul>
          <li><a href="#user_manager" class="icon-arrows-cw">{'porg_v12_user_manager_title'|translate}</a></li>
          <li><a href="#plugin_manager" class="icon-arrows-cw">{'porg_v12_plugin_manager_title'|translate}</a></li>
          <li class="badge badge-quote"><a href="#interview_enora"><img src="{$PORG_ROOT_URL}images/changelogs/quotes.svg" class="quotes me-1">{'Interview %s'|translate:'Enora'}</a></li>
          <li><a href="#download_details" class="icon-download">{'Older versions'|translate}</a></li>
        </ul>
      </div>
      <div class="col-md-4">
        <ul>
          <li><a href="#activites" class="icon-star-1">{'porg_v12_activities_title'|translate}</a></li>
          <li><a href="#album_sort" class="icon-star-1">{'porg_v12_album_sort_title'|translate}</a></li>
          <li><a href="#maintenance"  class="icon-brush">{'porg_v12_maintenance_title'|translate}</a></li>
        </ul>
      </div>
      <div class="col-md-4">
        <ul>
          <li class="badge badge-quote"><a href="#interview_louis"><img src="{$PORG_ROOT_URL}images/changelogs/quotes.svg" class="quotes  me-1">{'Interview %s'|translate:'Louis'}</a></li>
          <li><a href="#alternate_views" class="icon-star-1">{'porg_v12_alternate_views_title'|translate}</a></li>
          <li><a href="#technical_features" class="icon-tools">{'Technical features'|translate}</a></li>
        </ul>

      </div>
    </div>
  </div>
</section>

<a href="#release_menu" class="btn-back-to-menu" title="go to menu"><i class="icon-down-open"></i></a>

<section class="container">

<div class="section-part">
  <h3 id="user_manager">{'porg_v12_user_manager_title'|translate}<span class="badge badge-redesign icon-arrows-cw">{'porg_v12_badge_redesign'|translate}</span></h3>
  <div class="row">
    <div class="col-sm-2 col-md-3"></div>
    <p class="col-sm-8 col-md-6 descriptive-text">{'porg_v12_user_manager_text'|translate}</p>
    <div class="col-sm-2 col-md-3"></div>
  </div>

  <div class="row first-image-and-caption">
    <div class="col-sm-12 col-md-8 ">
      <img class="img-fluid corner1" src="{$PORG_ROOT_URL}/images/changelogs/corner-image1.svg">
      <img src="https://piwigo.org/screenshots/piwigo-12-user-manager.png" class="screenshot">
      <img class="img-fluid corner2" src="{$PORG_ROOT_URL}/images/changelogs/corner-image2.svg">
    </div>
    <div class="col-sm-12 col-md-4">
      <p class="screenshot-caption">{'porg_v12_user_manager_image1_label'|translate}</p>
    </div>
  </div>

  <div class="row second-image-and-caption">
    <div class="col-sm-12 col-md-4">
      <p class="screenshot-caption">{'porg_v12_user_manager_image2_label'|translate}</p>
    </div>
    <div class="col-sm-12 col-md-8  right-image-screenshot">
      <img class="img-fluid corner3" src="{$PORG_ROOT_URL}/images/changelogs/corner-image1.svg">
      <img src="https://piwigo.org/blog/wp-content/uploads/2021/07/usre-edit.gif" class="screenshot">
      <img class="img-fluid corner4" src="{$PORG_ROOT_URL}/images/changelogs/corner-image2.svg">
    </div>
  </div>

  <div class="row first-image-and-caption">
    <div class="col-sm-12 col-md-8 ">
      <img class="img-fluid corner1" src="{$PORG_ROOT_URL}/images/changelogs/corner-image1.svg">
      <img src="https://piwigo.org/blog/wp-content/uploads/2021/07/user-edit.png" class="screenshot">
      <img class="img-fluid corner2" src="{$PORG_ROOT_URL}/images/changelogs/corner-image2.svg">
    </div>
    <div class="col-sm-12 col-md-4">
      <p class="screenshot-caption">{'porg_v12_user_manager_image3_label'|translate}</p>
    </div>
  </div>
</div>

<div class="section-part">
  <h3 id="plugin_manager">{'porg_v12_plugin_manager_title'|translate}<span class="badge badge-redesign icon-arrows-cw">{'porg_v12_badge_redesign'|translate}</span></h3>

  <div class="row">
    <div class="col-sm-2 col-md-2"></div>
    <p class="col-sm-8 col-md-8 descriptive-text">{'porg_v12_plugin_manager_text'|translate}</p>
    <div class="col-sm-2 col-md-2"></div>
  </div>

  <div class="row second-image-and-caption">
    <div class="col-sm-12 col-md-4">
      <p class="screenshot-caption">{'porg_v12_plugin_manager_image1_label'|translate}</p>
    </div>
    <div class="col-sm-12 col-md-8  right-image-screenshot">
      <img class="img-fluid corner3" src="{$PORG_ROOT_URL}/images/changelogs/corner-image1.svg">
      <img src="https://piwigo.org/screenshots/piwigo-12-plugin-activation.gif" class="screenshot">
      <img class="img-fluid corner4" src="{$PORG_ROOT_URL}/images/changelogs/corner-image2.svg">
    </div>
  </div>
</div>

<div id="interview_enora" class="interview-container">
  <div class="interview interview1">
    <img src="{$PORG_ROOT_URL}images/changelogs/quotes.svg" class="quotes">
    <img class="photo" src="{$PORG_ROOT_URL}/images/changelogs/12/enora.webp">
    <p class="first">{'porg_v12_enora_text1'|translate}</p>
    <p>{'porg_v12_enora_text2'|translate}
    <div class="interview-signature"><a href="https://www.linkedin.com/in/enora-delavigne-891275195/">Enora</a></div>
  </div>
</div>

<div class="section-part">
  <h3 id="activities">{'porg_v12_activities_title'|translate}<span class="badge badge-new icon-star-1">{'porg_v12_badge_new'|translate}</span></h3>

  <div class="row">
    <div class="col-sm-2 col-md-2"></div>
    <p class="col-sm-8 col-md-8 descriptive-text">{'porg_v12_activities_text'|translate}</p>
    <div class="col-sm-2 col-md-2"></div>
  </div>

  <div class="row first-image-and-caption">
    <div class="col-sm-12 col-md-8 ">
      <img class="img-fluid corner1" src="{$PORG_ROOT_URL}/images/changelogs/corner-image1.svg">
      <img src="https://piwigo.org/screenshots/piwigo-12-activity-logs.png" class="screenshot">
      <img class="img-fluid corner2" src="{$PORG_ROOT_URL}/images/changelogs/corner-image2.svg">
    </div>
    <div class="col-sm-12 col-md-4">
      <p class="screenshot-caption">{'porg_v12_activities_image1_label'|translate}</p>
    </div>
  </div>
</div>

<div class="section-part">
  <h3 id="album_sort">{'porg_v12_album_sort_title'|translate}<span class="badge badge-new icon-star-1">{'porg_v12_badge_new'|translate}</span></h3>

  <div class="row second-image-and-caption">
    <div class="col-sm-12 col-md-4">
      <p class="screenshot-caption">{'porg_v12_album_sort_image1_label'|translate}</p>
    </div>
    <div class="col-sm-12 col-md-8  right-image-screenshot">
      <img class="img-fluid corner3" src="{$PORG_ROOT_URL}/images/changelogs/corner-image1.svg">
      <img src="https://piwigo.org/screenshots/piwigo-12-move-album.gif" class="screenshot">
      <img class="img-fluid corner4" src="{$PORG_ROOT_URL}/images/changelogs/corner-image2.svg">
    </div>
  </div>
</div>

<div class="section-part">
  <h3 id="maintenance">{'porg_v12_maintenance_title'|translate}<span class="badge badge-refresh icon-brush">{'porg_v12_badge_refresh'|translate}</span></h3>

  <div class="row first-image-and-caption">
    <div class="col-sm-12 col-md-8 ">
      <img class="img-fluid corner1" src="{$PORG_ROOT_URL}/images/changelogs/corner-image1.svg">
      <img src="https://piwigo.org/screenshots/piwigo-12-cache-size.png" class="screenshot">
      <img class="img-fluid corner2" src="{$PORG_ROOT_URL}/images/changelogs/corner-image2.svg">
    </div>
    <div class="col-sm-12 col-md-4">
      <p class="screenshot-caption">{'porg_v12_maintenance_image1_label'|translate}</p>
    </div>
  </div>

  <div class="row second-image-and-caption ">
    <div class="col-sm-12 col-md-4">
    <p class="screenshot-caption">{'porg_v12_maintenance_image2_label'|translate}</p>
    </div>
    <div class="col-sm-12 col-md-8  right-image-screenshot">
      <img class="img-fluid corner3" src="{$PORG_ROOT_URL}/images/changelogs/corner-image1.svg">
      <img src="https://piwigo.org/screenshots/piwigo-12-maintenance-plugin-list.png" class="screenshot">
      <img class="img-fluid corner4" src="{$PORG_ROOT_URL}/images/changelogs/corner-image2.svg">
    </div>
  </div>
</div>

<div id="interview_louis" class="interview-container">
  <div class="interview interview1">
    <img src="{$PORG_ROOT_URL}images/changelogs/quotes.svg" class="quotes">
    <img class="photo" src="{$PORG_ROOT_URL}/images/changelogs/12/louis.webp">
    <p class="first">{'porg_v12_louis_text1'|translate}</p>
    <p>{'porg_v12_louis_text2'|translate}
    <div class="interview-signature"><a href="https://www.linkedin.com/in/louis-auzuret/">Louis</a></div>
  </div>
</div>

<div class="section-part">
  <h3 id="alternate_views">{'porg_v12_alternate_views_title'|translate}<span class="badge badge-new icon-star-1">{'porg_v12_badge_new'|translate}</span></h3>

  <div class="row first-image-and-caption">
    <div class="col-sm-12 col-md-8 ">
      <img class="img-fluid corner1" src="{$PORG_ROOT_URL}/images/changelogs/corner-image1.svg">
      <img src="https://piwigo.org/screenshots/piwigo-11.4.0-album-views.gif" class="screenshot">
      <img class="img-fluid corner2" src="{$PORG_ROOT_URL}/images/changelogs/corner-image2.svg">
    </div>
    <div class="col-sm-12 col-md-4">
      <p class="screenshot-caption">{'porg_v12_alternate_views_image1_label'|translate}</p>
    </div>
  </div>

</div>

<div id="technical_features" class="section-part technical-features">

<div class="row">

  <h3>{'Technical features'|translate}</h3>
  <p class=" descriptive-text col-sm-12 extra-side-padding" id="technical-first-paragraph">{'porg_v12_technical_features1'|translate} <a href="https://github.com/Piwigo/Piwigo/wiki/Technical-changes-in-Piwigo-12" class="icon-info-circled">{'porg_v12_technical_features2'|translate}</a>. {'porg_v12_technical_features3'|translate}</p>

  <div class="col-sm-12 col-md-6">
    <h4 class="col-sm-12">{'porg_v12_technical_features6'|translate}</h4>
    <p class=" descriptive-text col-sm-12">{'porg_v12_technical_features7'|translate}</p>
  </div>

  <div class="col-sm-12 col-md-6">
    <h4 class="col-sm-12">{'porg_v12_technical_features4'|translate}</h4>
    <p class=" descriptive-text col-sm-12">{'porg_v12_technical_features5'|translate}</p>
  </div>

  <div class="col-sm-12 col-md-6">
    <h4 class="col-sm-12" id="activity">{'porg_v12_technical_features13'|translate}</h4>
    <p class=" descriptive-text col-sm-12">{'porg_v12_technical_features14'|translate}</p>
  </div>

  <div class="col-sm-12 col-md-6">
    <h4 class="col-sm-12">{'porg_v12_technical_features15'|translate}</h4>
    <ul class="api-methods col-sm-12">
      <li><span class="badge new">{'new'|translate}</span><code>pwg.activity.downloadLog</code></li>
      <li><span class="badge new">{'new'|translate}</span><code>pwg.activity.getList</code></li>
      <li><span class="badge new">{'new'|translate}</span><code>pwg.categories.calculateOrphans</code></li>
      <li><span class="badge new">{'new'|translate}</span><code>pwg.getCacheSize</code></li>
      <li><span class="badge new">{'new'|translate}</span><code>pwg.images.emptyLounge</code></li>
      <li><span class="badge new">{'new'|translate}</span><code>pwg.images.uploadCompleted</code></li>
    </ul>
  </div>
</div> {* .row *}
</div> {* .section-part.technical-features *}
</section>
</div>

<script src="{$PORG_ROOT_URL_PLUGINS}{'js/release-major.js'|porg_versioned}"></script>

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
              <td class="text-version">12.0.0</td>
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