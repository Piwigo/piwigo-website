<?php
/**
 * list of <page ids> => <language key for page title>. They are the default "porg=xxx" in URLs. We use "-" and not "_".
 */
function porg_get_pages()
{
  global $lang;

  return array(
    'home' => 'Piwigo - Manage your photo collection',
    'features' => 'Features',
    'contact' => 'Contact',
    'about-us' => 'About us',
    'get-involved' => 'Get Involved',
    'get-piwigo' => 'Get Piwigo',
    'news' => 'News',
    'newsletters' => 'Newsletters',
    'release' => null, // will be filled by include/release.inc.php
    'users' => 'Who uses Piwigo ?',
    'mobile-apps-privacy-policy' => 'Privacy Policy for Mobile Apps',
    'demo' => 'Demo',
    'pricing' => 'Pricing',
    'signup' => 'Signup',
    'use-case-travel-tourism' => 'Use cases - Travel & Tourism',
    'use-case-public-sector' => 'Use cases - Public Sector',
    'use-case-companies' => 'Use cases - Companies',
    'use-case-education-research' => 'Use cases - Education & Research',
    'use-case-nonprofits' => 'Use cases - Nonprofits',
    'use-case-photographers-individuals' => 'Use cases - Photographers & Individuals',
    'mobile-applications' => 'Mobile applications',
    'product_update' => 'Product Updates',
    'signin' => 'Signin',
    'plugins-by-plan' => 'Plugins by plan',
    'cases' => 'Cases studies',
    'case-study-cotentin' => 'Case Study: Cotentin',
    'case-study-ect' => 'Case Study: ECT',
    'case-study-icam' => 'Case Study: Icam',
    'case-study-indre' => 'Case Study: Indre',
    'case-study-wessex' => 'Case Study: Wessex',
    'pro-support' => 'Professional Support',
    'missing-account' => 'Missing account',
    'book-a-meeting' => 'Book a meeting',

    // redirections for legacy pages
    'basics' => 'porg_redirect_to:home',
    'basics/' => 'porg_redirect_to:home',
    'basics/features' => 'porg_redirect_to:features',
    'basics/requirements' => 'porg_redirect_to:get-piwigo',
    'basics/installation' => 'porg_redirect_to:'.$lang['porg_ext_urls']['installation_guide'],
    'basics/installation_netinstall' => 'porg_redirect_to:'.$lang['porg_ext_urls']['manual_installation'],
    'basics/installation_manual' => 'porg_redirect_to:'.$lang['porg_ext_urls']['manual_installation'],
    'basics/upgrade' => 'porg_redirect_to:'.$lang['porg_ext_urls']['automatic_update'],
    'basics/upgrade_automatic' => 'porg_redirect_to:'.$lang['porg_ext_urls']['automatic_update'],
    'basics/upgrade_manual' => 'porg_redirect_to:'.$lang['porg_ext_urls']['manual_update'],
    'basics/downloads' => 'porg_redirect_to:get-piwigo',
    'basics/archive' => 'porg_redirect_to:product_update',
    'basics/newsletter' => 'porg_redirect_to:newsletters',
    'basics/license' => 'porg_redirect_to:home',
    'basics/contribute' => 'porg_redirect_to:get-involved',
    'news/' => 'porg_redirect_to:news',
    'hosting' => 'porg_redirect_to:get-piwigo',
    'hosting/' => 'porg_redirect_to:get-piwigo',
    'donate' => 'porg_redirect_to:get-involved',
    'what-is-piwigo' => 'porg_redirect_to:home',
    'changelogs' => 'porg_redirect_to:product_update',
    'get-started' => 'porg_redirect_to:get-piwigo',
    'get-help' => 'porg_redirect_to:contact',
    'coding-activity' => 'porg_redirect_to:product_update',
    'testimonials' => 'porg_redirect_to:users',
    'guides' => 'porg_redirect_to:'.$lang['porg_ext_urls']['installation_guide'],
    'requirements' => 'porg_redirect_to:'.$lang['porg_ext_urls']['prerequisites'],
    'netinstall' => 'porg_redirect_to:'.$lang['porg_ext_urls']['manual_installation'],
    'manual_installation' => 'porg_redirect_to:'.$lang['porg_ext_urls']['manual_installation'],
    'docker_installation' => 'porg_redirect_to:'.$lang['porg_ext_urls']['docker'],
    'automatic_update' => 'porg_redirect_to:'.$lang['porg_ext_urls']['automatic_update'],
    'manual_update' => 'porg_redirect_to:'.$lang['porg_ext_urls']['manual_update'],
    'docker_update' => 'porg_redirect_to:'.$lang['porg_ext_urls']['docker_update'],
    'guide-update-docker' => 'porg_redirect_to:'.$lang['porg_ext_urls']['docker_update'],
    'terms-of-service' => 'porg_redirect_to:'.$lang['porg_ext_urls']['terms_of_service'],
    'privacy' => 'porg_redirect_to:'.$lang['porg_ext_urls']['privacy'],
    'dpa' => 'porg_redirect_to:'.$lang['porg_ext_urls']['dpa'],
  );
}

/**
 * transforms a page id into a localized label. In French, "features" becomes "fonctionnalites" in the URL
 */
function porg_get_page_label($page)
{
  global $lang;

  if (isset($lang['porg_urls'][$page])) {
    return $lang['porg_urls'][$page];
  }

  return $page;
}

/**
 * returns the relative URL for a page id. The pattern can be changed with configuration param $conf['porg_url_rewrite']
 */
function porg_get_page_url($page)
{
  global $conf;

  if ('home' == $page) {
    return get_gallery_home_url();
  }

  $label = porg_get_page_label($page);

  if (isset($conf['porg_url_rewrite']) and $conf['porg_url_rewrite']) {
    $url_prefix = '';

    // when we are on a page such as piwigo.org/guides/install/requirements, the relative URL must be prefixed with ../../
    if (isset($_GET['porg'])) {
      if (preg_match('/\/+/', $_GET['porg'])) {
        $url_prefix = str_repeat('../', substr_count(preg_replace('/\/+/', '/', $_GET['porg']), '/'));
      }
    }

    return $url_prefix . $label;
  }

  return 'index.php?porg=' . $label;
}

/**
 * converts a page id into the file name. We use "_" instead of "-" in files (include/xxx.inc.php or template/xxx.tpl)
 */
function porg_page_to_file($porg_page)
{
  return str_replace('-', '_', $porg_page);
}

/**
 * list of all urls, used in header/footer (and in the middle of some pages).
 *
 * return associative array 'file id' => 'relative url to page', like 'what_is_piwigo' => 'piwigo-cest-quoi' (FR)
 */
function porg_get_page_urls()
{
  $porg_pages = array_keys(porg_get_pages());

  $porg_page_urls = array();
  foreach ($porg_pages as $porg_page) {
    $porg_page_urls[porg_page_to_file($porg_page)] = porg_get_page_url($porg_page);
  }

  return $porg_page_urls;
}

/**
 * list of all page labels
 *
 * erturn associative array 'page id' => 'page label'
 */
function porg_get_page_labels()
{
  $porg_pages = array_keys(porg_get_pages());

  $porg_page_labels = array();
  foreach ($porg_pages as $porg_page) {
    $porg_page_labels[$porg_page] = porg_get_page_label($porg_page);
  }

  return $porg_page_labels;
}

/**
 * returns the page id, based on a label. Returns false if nothing found.
 */
function porg_label_to_page($label)
{
  // specific for release-x.y.z : split to label+version
  $release_label = porg_get_page_label('release');
  if (preg_match('/^' . $release_label . '\-(\d+\.\d+\.\d+)$/', $label, $matches)) {
    $label = $release_label;
    $_GET['version'] = $matches[1];
  }

  $newsletters_label = porg_get_page_label('newsletters');
  if (preg_match('/^' . $newsletters_label . '-(\d{8})$/', $label, $matches)) {
    $label = $newsletters_label;
    $_GET['newsletter_id'] = $matches[1];
  }

  $porg_pages = porg_get_pages();
  $porg_page_labels = porg_get_page_labels();
  $flip = array_flip($porg_page_labels);

  if (preg_match('/^releases\/(\d+\.\d+\.\d+)$/', $_GET['porg'], $matches)) {
    global $lang;
    redirect_http(get_absolute_root_url().porg_get_page_url($lang['porg_urls']['release'].'-'.$matches[1]));
  }

  if (isset($flip[$label])) {
    // manage redirection from legacy pages
    if (isset($porg_pages[ $flip[$label] ]) and preg_match('/^porg_redirect_to:(.*)$/', $porg_pages[ $flip[$label] ], $matches))
    {
      set_status_header(301);

      // legacy pages (like get-help or guides) that must be redirected
      if (preg_match('/^http/', $matches[1]))
      {
        redirect_http($matches[1]);
      }

      if ('home' == $matches[1])
      {
        redirect_http(get_absolute_root_url());
      }

      redirect_http(get_absolute_root_url() . porg_get_page_url($matches[1]));
    }
    else
    {
      return $flip[$label];
    }
  }

  if (isset($porg_pages[$label])) {
    // we are certainly on a page redirected by piwigo.com which doesn't know
    // the label but only the page_id, so we need to redirect to the page label
    //
    // fr.piwigo.com/produit
    //   => fr.piwigo.org/features
    //     => fr.piwigo.org/fonctionnalites
    //
    // fr.piwigo.com/clients/phototheque-office-tourisme-cotentin
    //   => fr.piwigo.org/case-study-cotentin
    //     => fr.piwigo.org/etude-cas/phototheque-office-tourisme-cotentin
    set_status_header(301);
    redirect_http(get_absolute_root_url() . porg_get_page_url($label));
  }

  return false;
}

function porg_get_page_title($page)
{
  global $lang;

  if (isset($lang['page_meta_title'])) {
    return $lang['page_meta_title'];
  }

  $porg_pages = porg_get_pages();

  $title = l10n($porg_pages[$page]);
  if ('home' != $page) {
    $title .= ' | Piwigo';
  }

  return $title;
}

/**
 * in case a release has a special release notes (like 2.9.0), we do not use the generic release.tpl template
 */
function porg_get_release_tpl($version)
{
  global $user;

  $candidate = PORG_PATH . 'language/' . $user['language'] . '/template/release-' . $version . '.tpl';
  if (file_exists($candidate)) {
    return $candidate;
  }

  $candidate = PORG_PATH . 'template/release-' . $version . '.tpl';
  if (file_exists($candidate)) {
    return $candidate;
  }

  return PORG_PATH . 'template/release.tpl';
}

/**
 * in case you add a tpl in a language folder
 */
function get_custom_pcom_tpl($page_id)
{
  global $user;

  $filename = str_replace('-', '_', $page_id) . '.tpl';
  $lang_tpl = PORG_PATH . 'language/' . $user['language'] . '/template/' . $filename;

  if (file_exists($lang_tpl)) {
    return $lang_tpl;
  }
  return PORG_PATH . 'template/' . $filename;
}

function porg_get_latest_version()
{
  global $conf;

  $cache_path = PHPWG_ROOT_PATH . $conf['data_location'] . '/' . PORG_ID . '/porg_latest_version.cache.php';

  if (!is_file($cache_path) or filemtime($cache_path) < filemtime(PORG_PATH . '/data/release.data.php')) {
    $latest_version = porg_get_latest_version_nocache();
    if (mkgetdir(dirname($cache_path))) {
      file_put_contents($cache_path, serialize($latest_version));
    }

  }

  return unserialize(file_get_contents($cache_path));
}

function porg_get_latest_version_nocache()
{
  // echo '['.__FUNCTION__.'] called<br>';
  include(PORG_PATH . '/data/release.data.php');

  $latest_version = null;

  foreach ($porg_releases as $version => $version_content) {
    if (isset($version_content['show_in_changelogs']) and !$version_content['show_in_changelogs']) {
      continue;
    }
    $latest_version = $version_content;
    $latest_version['version'] = $version;
    break;
  }

  // echo '<pre>'; print_r($latest_version); echo '</pre>';
  return $latest_version;
}

function porg_get_news($start, $count)
{
  global $lang_info, $conf, $page, $user;

  $flarum_news = porg_get_flarum_news($start, $count);
  if (null !== $flarum_news)
  {
  return $flarum_news;
  }

  // legacy news
  $topics = null;

  // only en, fr and de have dedicated news: the other languages read the English news
  $news_lang = in_array($lang_info['code'], array('en', 'fr', 'de')) ? $lang_info['code'] : 'en';

  $cache_path = PHPWG_ROOT_PATH . $conf['data_location'] . '/' . PORG_ID . '/porg_news-' . $news_lang . '.cache.php';

  if ('refresh_ressources_cache' == script_basename()) {
    if (!in_array($page['porg_domain_prefix'], array('', 'de.', 'fr.'))) {
      return $topics;
    }

    $function_start_time = get_moment();

    $forum_url = 'https://' . $page['porg_domain_prefix'] . 'piwigo.org/forum';
    $url = $forum_url . '/news.php?format=json';

    if (conf_get_param('porg_fetch_news_check_ssl', true)) {
      $content = file_get_contents($url);
    } else {
      $arrContextOptions = array(
        "ssl" => array(
          "verify_peer" => false,
          "verify_peer_name" => false,
        ),
      );

      $content = file_get_contents($url, false, stream_context_create($arrContextOptions));
    }

    if ($content !== false) {
      $topics = json_decode($content, true);

      if (is_null($topics)) {
        $topics = array();
      }

      $doc = new DOMDocument();
      $i = 0;

      foreach ($topics as $idx => $topic) {
        // looking for the image in the message
        @$doc->loadHTML($topic['message']);

        $imgs = $doc->getElementsByTagName('img');

        foreach ($imgs as $img) {
          $topics[$idx]['img_src'] = str_replace('http://', 'https://', $img->getAttribute('src'));
          break;
        }

        $message = $topic['message'];
        $message = str_replace('<br />', ' ', $message);
        $message = strip_tags($message);

        $topics[$idx]['is_cut'] = false;
        $max_length = 200;
        if (strlen($message) > $max_length) {
          $delimiter = '~#~';
          $lines = explode($delimiter, wordwrap(trim($message), $max_length, $delimiter));
          $message = array_shift($lines);

          $topics[$idx]['is_cut'] = true;
        }

        $topics[$idx]['message'] = $message;
        $topics[$idx]['id'] = $topic['topic_id'];
        $topics[$idx]['posted'] = format_date($topic['posted_on'], ['day', 'month', 'year']);
        $topics[$idx]['url'] = $forum_url . '/viewtopic.php?id=' . $topic['topic_id'];

        $topics[$idx]['state'] = 'right';
        if ($i++ % 2 == 0) {
          $topics[$idx]['state'] = 'left';
        }

      }
      if (mkgetdir(dirname($cache_path))) {
        file_put_contents($cache_path, serialize($topics));
      }
    }

    global $logger;
    $logger->info(__FUNCTION__ . ' executed in ' . get_elapsed_time($function_start_time, get_moment()));

    return;
  }

  if (is_null($topics) and file_exists($cache_path)) {
    $topics = unserialize(file_get_contents($cache_path));
  }

  if (is_null($topics)) {
    $topics = array();
  }

  $topics_slice = array_slice($topics, $start, $count);

  end($topics_slice);
  $last_idx = key($topics_slice);
  $topics_slice[$last_idx]['last'] = true;

  return array(
    'total_count' => count($topics),
    'topics' => $topics_slice,
  );
}

function porg_get_latest_news()
{
  global $page, $lang_info, $user;

  $latest_article = porg_get_latest_flarum_news();
  if (null !== $latest_article)
  {
    return $latest_article;
  }

  // legacy lastest news
  $latest_articles = porg_get_news(0, 1);

  if ($latest_articles['total_count'] > 0 and $latest_articles['topics'][0]['posted_on'] > time() - conf_get_param('porg_news_maximum_freshness', 180) * 24 * 60 * 60) {
    $latest_article = $latest_articles['topics'][0];
  } else {
    $current_lang = $lang_info['code'];
    $current_domain_prefix = $page['porg_domain_prefix'];

    $lang_info['code'] = 'en';
    $page['porg_domain_prefix'] = '';

    $latest_articles = porg_get_news(0, 1);
    $latest_article = $latest_articles['topics'][0];
    $latest_article['lang'] = $lang_info['code'];

    $lang_info['code'] = $current_lang;
    $page['porg_domain_prefix'] = $current_domain_prefix;
  }

  return $latest_article;
}

function porg_get_flarum_news($start, $count)
{
  global $lang_info, $conf, $page;

  if (!conf_get_param('porg_flarum_news', false))
  {
    return null;
  }

  // only en, fr and de have a forum: the other languages read the English news
  $forum_langs = array('en', 'fr', 'de');
  $lang = in_array($lang_info['code'], $forum_langs) ? $lang_info['code'] : 'en';

  $cache_path = PHPWG_ROOT_PATH . $conf['data_location'] . '/' . PORG_ID . '/porg_flarum_news-' . $lang . '.cache.php';

  if ('refresh_ressources_cache' == script_basename())
  {
    if (!in_array($page['porg_domain_prefix'], array('', 'de.', 'fr.')))
    {
      return array('total_count' => 0, 'topics' => array());
    }

    $function_start_time = get_moment();

    $topics = porg_fetch_flarum_news('https://' . $page['porg_domain_prefix'] . 'piwigo.org/forum');

    global $logger;

    if (null === $topics)
    {
      $logger->warn(__FUNCTION__ . ' (lang=' . $lang . ') Flarum API call failed, previous cache kept');
    }
    elseif (mkgetdir(dirname($cache_path)))
    {
      file_put_contents($cache_path, serialize($topics));
    }

    $logger->info(__FUNCTION__ . ' executed in ' . get_elapsed_time($function_start_time, get_moment()));

    return array('total_count' => 0, 'topics' => array());
  }

  if (!file_exists($cache_path))
  {
    return null;
  }

  $topics = unserialize(file_get_contents($cache_path));

  $topics_slice = array_slice($topics, $start, $count);

  if (count($topics_slice) > 0)
  {
    end($topics_slice);
    $topics_slice[key($topics_slice)]['last'] = true;
  }

  return array(
    'total_count' => count($topics),
    'topics' => $topics_slice,
  );
}

function porg_get_latest_flarum_news()
{
  global $page, $lang_info;

  if (!conf_get_param('porg_flarum_news', false))
  {
    return null;
  }

  $freshness_limit = time() - conf_get_param('porg_news_maximum_freshness', 180) * 24 * 60 * 60;

  $news = porg_get_flarum_news(0, 1);
  if (null !== $news and $news['total_count'] > 0 and $news['topics'][0]['posted_on'] > $freshness_limit)
  {
    return $news['topics'][0];
  }

  if ('' == $page['porg_domain_prefix'])
  {
    // nothing fresher to fall back on: the legacy code returned the stale
    // English article flagged as English, the home page expects an article
    if (null === $news or 0 == $news['total_count'])
    {
      return null;
    }

    $latest_article = $news['topics'][0];
    $latest_article['lang'] = 'en';

    return $latest_article;
  }

  $current_lang = $lang_info['code'];
  $current_domain_prefix = $page['porg_domain_prefix'];

  $lang_info['code'] = 'en';
  $page['porg_domain_prefix'] = '';

  $news = porg_get_flarum_news(0, 1);

  $lang_info['code'] = $current_lang;
  $page['porg_domain_prefix'] = $current_domain_prefix;

  if (null === $news or 0 == $news['total_count'])
  {
    return null;
  }

  $latest_article = $news['topics'][0];
  $latest_article['lang'] = 'en';

  return $latest_article;
}

function porg_fetch_flarum_news($forum_url)
{
  global $lang_info;

  $tags = array('en' => 'announcements', 'fr' => 'annonces', 'de' => 'ankundigung');
  $tag = isset($tags[$lang_info['code']]) ? $tags[$lang_info['code']] : 'announcements';

  $url = $forum_url . '/api/discussions?' . http_build_query(array(
    'filter' => array('tag' => $tag),
    'include' => 'firstPost,user',
    'sort' => '-createdAt',
    'page' => array('limit' => conf_get_param('porg_flarum_news_limit', 50)),
  ));

  if (conf_get_param('porg_fetch_news_check_ssl', true))
  {
    $content = file_get_contents($url);
  }
  else
  {
    $content = file_get_contents($url, false, stream_context_create(array(
      'ssl' => array(
        'verify_peer' => false,
        'verify_peer_name' => false,
      ),
    )));
  }

  if (false === $content)
  {
    return null;
  }

  $api = json_decode($content, true);
  if (!is_array($api) or !isset($api['data']))
  {
    return null;
  }

  $included = array();
  foreach ($api['included'] ?? array() as $item)
  {
    $included[$item['type']][$item['id']] = $item['attributes'];
  }

  $doc = new DOMDocument();
  $topics = array();
  $i = 0;

  foreach ($api['data'] as $discussion)
  {
    $attributes = $discussion['attributes'];
    $first_post_id = $discussion['relationships']['firstPost']['data']['id'] ?? null;
    $user_id = $discussion['relationships']['user']['data']['id'] ?? null;
    $first_post = $included['posts'][$first_post_id] ?? array();
    $user = $included['users'][$user_id] ?? array();

    $html = $first_post['contentHtml'] ?? '';
    $replies = max(0, ($attributes['commentCount'] ?? 1) - 1);

    $topic = array(
      'topic_id' => (int) $discussion['id'],
      'id' => (int) $discussion['id'],
      'topic_url' => $forum_url . '/d/' . $discussion['id'],
      'url' => $forum_url . '/d/' . $discussion['id'],
      'subject' => $attributes['title'],
      'posted_on' => strtotime($attributes['createdAt']),
      'poster' => $user['displayName'] ?? '',
      'comments_string' => $replies . ' comments',
      'posted_string' => '',
      'is_cut' => false,
    );

    // first image of the message becomes the card illustration
    if ('' != $html)
    {
      @$doc->loadHTML($html);
      foreach ($doc->getElementsByTagName('img') as $img)
      {
        $topic['img_src'] = str_replace('http://', 'https://', $img->getAttribute('src'));
        break;
      }
    }

    // Flarum renders paragraphs and <br>, not <br />: keep a space between
    // blocks or the excerpt glues the last word of a line to the next one
    $message = strip_tags(preg_replace('#<br ?/?>|</p>|</li>|</h[1-6]>#i', ' ', $html));
    $message = trim(preg_replace('/\s+/', ' ', $message));
    $max_length = 200;
    if (strlen($message) > $max_length)
    {
      $delimiter = '~#~';
      $lines = explode($delimiter, wordwrap(trim($message), $max_length, $delimiter));
      $message = array_shift($lines);
      $topic['is_cut'] = true;
    }
    $topic['message'] = $message;

    $topic['posted'] = format_date($topic['posted_on'], ['day', 'month', 'year']);
    $topic['state'] = ($i++ % 2 == 0) ? 'left' : 'right';

    $topics[] = $topic;
  }

  return $topics;
}

function porg_get_newsletters($lang_code)
{
  include(PORG_PATH . "data/newsletters.data.php");

  if (isset($newsletters[$lang_code])) {
    $newsletters = $newsletters[$lang_code];

    foreach ($newsletters as $idx => $newsletter) {
      $newsletters[$idx]['id'] = $lang_code . '-' . $idx;
      $newsletters[$idx]['image'] = preg_replace('{http://([a-z]{2,3}\.)?piwigo.org/}', '//${1}piwigo.org/', $newsletters[$idx]['image']);
      $newsletters[$idx]['date_label'] = format_date($idx, ['day', 'month', 'year']);
      $newsletters[$idx]['url'] = porg_get_page_url('newsletters') . '-' . str_replace('-', '', $idx);
    }

    return $newsletters;
  }

  return null;
}

function porg_display_newsletter($newsletter_id)
{
  global $user;

  $lang_code = explode('_', $user['language'])[0];

  $newsletter_file = PORG_PATH . 'data/newsletters/' . $newsletter_id . '_' . $lang_code . '.html';
  if (file_exists($newsletter_file)) {
    $content_lines = file($newsletter_file);

    $output_started = false;
    foreach ($content_lines as $line) {
      if ($output_started or preg_match('/^<!DOCTYPE/', $line)) {
        echo str_replace('%tracker%', 'abcd', $line);
        $output_started = true;
      }
    }
  }

  exit();
}

function porg_get_nb_years()
{
  $d1 = new DateTime('2002-04-15');
  $d2 = new DateTime();
  $diff = $d2->diff($d1);
  return $diff->y;
}

function porg_get_coding_activity()
{
  global $conf;
  $cache_path = PHPWG_ROOT_PATH . $conf['data_location'] . '/' . PORG_ID . '/porg_coding_activity.cache.php';
  $coding_activity = null;

  if ('refresh_ressources_cache' == script_basename()) {
    $function_start_time = get_moment();

    $url = "https://piwigo.org/activity/api/commits.get.php";

    if (conf_get_param('porg_fetch_news_check_ssl', true)) {
      $content = file_get_contents($url);
    } else {
      $arrContextOptions = array(
        "ssl" => array(
          "verify_peer" => false,
          "verify_peer_name" => false,
        ),
      );

      $content = file_get_contents($url, false, stream_context_create($arrContextOptions));
    }

    if ($content !== false) {
      $coding_activity = json_decode($content, true);
      if (mkgetdir(dirname($cache_path))) {
        file_put_contents($cache_path, serialize($coding_activity));
      }
    }

    global $logger;
    $logger->info(__FUNCTION__ . ' executed in ' . get_elapsed_time($function_start_time, get_moment()));

    return;
  }

  if (is_null($coding_activity)) {
    $coding_activity = unserialize(file_get_contents($cache_path));
  }

  return $coding_activity;
}

function ressources_api_request($method, $data = array(), $get_data = array())
{
  global $logger;

  $logger->info(__FUNCTION__ . ' called on method=' . $method);

  $url = 'https://ressources.piwigo.com/ws.php?method=' . $method . '&format=json';
  if (!empty($get_data)) {
    $url .= '&' . http_build_query($get_data);
  }
  $logger->info(__FUNCTION__ . ' url=' . $url);
  $headers = [];

  $ch = curl_init();

  curl_setopt($ch, CURLOPT_URL, $url);
  curl_setopt($ch, CURLOPT_USERAGENT, 'Piwigo-Ressources/1.0');
  curl_setopt($ch, CURLOPT_RETURNTRANSFER, true);
  curl_setopt($ch, CURLOPT_POST, true);
  curl_setopt($ch, CURLOPT_POSTFIELDS, http_build_query($data));
  curl_setopt($ch, CURLOPT_HTTPHEADER, $headers);

  $result = curl_exec($ch);

  curl_close($ch);

  return $result;
}

function get_tags_of($img_id)
{
  global $conf;

  $cache_path = PHPWG_ROOT_PATH . $conf['data_location'] . PORG_ID . '/porg_tags_of.cache.php';

  if ('refresh_ressources_cache' == script_basename()) {
    $function_start_time = get_moment();

    $tag_name_of = [];
    $result = json_decode(ressources_api_request('pwg.tags.getList'), true);

    foreach ($result['result']['tags'] as $tag) {
      $tag_name_of[$tag['id']] = $tag['name'];
    }

    $tags_of_image = array();

    // $conf['ws_max_images_per_page'] was increased to 10000 on ressources.piwigo.com
    $result = ressources_api_request('pwg.tags.getImages', ['tag_id' => array_keys($tag_name_of), 'per_page' => 10000, 'tag_mode_and' => 'false']);
    $result = json_decode($result, true);

    foreach ($result['result']['images'] as $image) {
      $tags_of_image[$image['id']] = [];

      $img_tags = $image['tags'];
      foreach ($img_tags as $tag) {
        $tag = explode(':', $tag_name_of[$tag['id']], 2);
        switch ($tag[0]) {
          case 'country':
            $tags_of_image[$image['id']]['country'] = $tag[1];
            break;
          case 'hosting':
            $tags_of_image[$image['id']]['hosting'] = $tag[1];
            break;
          case 'organization':
            $tags_of_image[$image['id']]['organization'] = $tag[1];
            break;
          case 'use-case':
            $tags_of_image[$image['id']]['useCase'] = $tag[1];
            break;
          case 'url':
            $tags_of_image[$image['id']]['url'] = $tag[1];
            break;
        }
      }
    }

    if (mkgetdir(dirname($cache_path))) {
      file_put_contents($cache_path, serialize($tags_of_image));
    }

    global $logger;
    $logger->info(__FUNCTION__ . ' executed in ' . get_elapsed_time($function_start_time, get_moment()));

    return;
  }

  $tags_of_image = unserialize(file_get_contents($cache_path));

  return $tags_of_image[$img_id] ?? [];
}

function get_ressources($ressources_type, $get_types = false)
{
  global $conf;

  $ressources_types = array(
    'home_logos' => array(
      'cache_filename' => 'porg_home_logos.cache.php',
      'album_id' => conf_get_param('home_logos_cat_id', 3)
    ),
    'home_examples' => array(
      'cache_filename' => 'porg_home_examples.cache.php',
      'album_id' => conf_get_param('home_examples_cat_id', 39)
    ),
    'logos' => array(
      'cache_filename' => 'porg_users_logos.cache.php',
      'album_id' => conf_get_param('user_logos_cat_id', 18)
    ),
    'examples' => array(
      'cache_filename' => 'porg_users_examples.cache.php',
      'album_id' => conf_get_param('user_examples_cat_id', 7)
    ),
    'testimonials' => array(
      'cache_filename' => 'porg_users_testimonials.cache.php',
      'album_id' => conf_get_param('user_testimonials_cat_id', 33)
    ),
    'pcomlogos' => array(
      'cache_filename' => 'pcom_users_logos.cache.php',
      'album_id' => conf_get_param('pcom_logos_cat_id', 10)
    ),
    'pro_support_testimonials' => array(
      'cache_filename' => 'porg_users_pro_support_testimonials.cache.php',
      'album_id' => conf_get_param('user_pro_support_testimonials_cat_id', 227)
    ),
    'use_case_tourism_testimonials' => array(
      'cache_filename' => 'porg_users_use_case_tourism_testimonials.cache.php',
      'album_id' => conf_get_param('user_use_case_tourism_testimonials_cat_id', 229)
    ),
    'use_case_public_testimonials' => array(
      'cache_filename' => 'porg_users_use_case_public_testimonials.cache.php',
      'album_id' => conf_get_param('user_use_case_public_testimonials_cat_id', 230)
    ),
    'use_case_companies_testimonials' => array(
      'cache_filename' => 'porg_users_use_case_companies_testimonials.cache.php',
      'album_id' => conf_get_param('user_use_case_companies_testimonials_cat_id', 231)
    ),
    'use_case_education_testimonials' => array(
      'cache_filename' => 'porg_users_use_case_education_testimonials.cache.php',
      'album_id' => conf_get_param('user_use_case_education_testimonials_cat_id', 232)
    ),
    'use_case_nonprofits_testimonials' => array(
      'cache_filename' => 'porg_users_use_case_nonprofits_testimonials.cache.php',
      'album_id' => conf_get_param('user_use_case_nonprofits_testimonials_cat_id', 233)
    ),
    'use_case_photographers_testimonials' => array(
      'cache_filename' => 'porg_users_use_case_photographers_testimonials.cache.php',
      'album_id' => conf_get_param('user_use_case_photographers_testimonials_cat_id', 236)
    ),
    'use_case_photographers_examples' => array(
      'cache_filename' => 'porg_users_use_case_photographers_examples.cache.php',
      'album_id' => conf_get_param('user_use_case_photographers_examples_cat_id', 235)
    ),
  );

  if ($get_types) {
    return array_keys($ressources_types);
  }

  $cache_path = PHPWG_ROOT_PATH . $conf['data_location'] . PORG_ID . '/' . $ressources_types[$ressources_type]['cache_filename'];
  $album_id = $ressources_types[$ressources_type]['album_id'];

  if ('refresh_ressources_cache' == script_basename()) {
    $function_start_time = get_moment();

    $result = ressources_api_request('pwg.categories.getImages', [], ['cat_id' => $album_id, 'per_page' => 1000]);

    if ($result !== false) {
      $ressources = json_decode($result, true);

      if (mkgetdir(dirname($cache_path))) {
        file_put_contents($cache_path, serialize($ressources));
      }
    }

    global $logger;
    $logger->info(__FUNCTION__ . ' (type=' . $ressources_type . ') executed in ' . get_elapsed_time($function_start_time, get_moment()));

    return;
  }

  $result = unserialize(file_get_contents($cache_path));

  $items = $result['result']['images'];

  return $items;
}

/**
 * Returns the path of a file of the plugin, followed by its modification
 * date ("css/common.css?20261222154210"): the URL changes when the file
 * changes, so browsers don't keep an old version in their cache.
 *
 * Used in templates with the modifier porg_versioned.
 */
function porg_versioned_path($path)
{
  static $versions = array();

  if (!isset($versions[$path]))
  {
    $filemtime = @filemtime(PORG_PATH . $path);
    $versions[$path] = (false === $filemtime) ? $path : $path . '?' . date('YmdHis', $filemtime);
  }

  return $versions[$path];
}

?>