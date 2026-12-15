<?php

global $template, $lang_info;

// 1) number of years
$template->assign('NB_YEARS', porg_get_nb_years());

// 2) installations
$template->assign('NB_INSTALLATIONS', "100,000+");

// 3) downloads
$template->assign('NB_DOWNLOADS', "4,7");

// 4) extensions
$template->assign('NB_EXTENSIONS', "600+");

// 5) translations
$template->assign('NB_TRANSLATIONS', "70+");


$inde_image ='bloc-eu.webp';

if (isset($user['language']) && $user['language'] === 'fr_FR') {
	$inde_image ='bloc-fr.webp';
}

$template->assign('INDE_IMAGE', $inde_image);

$circle_image ='circle-eu.webp';

if (isset($user['language']) && $user['language'] === 'fr_FR') {
	$circle_image ='circle-fr.webp';
}

$template->assign('CIRCLE_IMAGE', $circle_image);
?>