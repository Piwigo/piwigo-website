<link rel="stylesheet" type="text/css" href="{$PORG_ROOT_URL}{'css/pages/pricing.css'|porg_versioned}">
<link rel="stylesheet" type="text/css" href="{$PORG_ROOT_URL}{'css/buttons/pricing_switch.css'|porg_versioned}">
<link rel="stylesheet" type="text/css" href="{$PORG_ROOT_URL}{'css/card/pricing_option.css'|porg_versioned}">
<link rel="stylesheet" type="text/css" href="{$PORG_ROOT_URL}{'css/card/compare_plan_table.css'|porg_versioned}">
<link rel="stylesheet" type="text/css" href="{$PORG_ROOT_URL}{'css/card/faq_item.css'|porg_versioned}">
<link rel="stylesheet" type="text/css" href="{$PORG_ROOT_URL}{'css/card/global_text_image.css'|porg_versioned}">

<section class="pricing-header-main container-fluid  pb-0">
	<div class="row align-items-center text-center">
		<div class="col-12 pricing-header-text">
			<h1 class="pricing-title">
				{'pricing main title part 1'|translate}
				<span class="highlight-wrap highlight-pending">
					<img class="highlight-circle" src="{$PORG_ROOT_URL}images/pricing/greencircle.svg" alt="">
					<span class="highlight">{'pricing main title part 2'|translate}</span>
				</span>
			</h1>
			<script>
				(function () {
					const highlightWrap = document.querySelector(".highlight-pending");
					const highlight = highlightWrap.querySelector(".highlight");

					highlightWrap.classList.remove("highlight-pending");
					if (highlight.textContent.trim().length >= 10) {
						highlightWrap.classList.add("highlight-long");
					}
				})();
			</script>
			<p class="pricing-subtitle">
				{'pcom_pricing_page_subtitle'|translate}
			</p>
		</div>
	</div>
</section>

<div class="col-12 pricing-toggle-container text-center py-3" style="position: sticky; top: 0; background: white; z-index: 10;">
	{include file="template/include/buttons/pricing_switch.tpl"}
</div>

<section class="pricing-header-main container-fluid pt-0">
	<div class="row align-items-center text-center">
		<div class="col-12 pricing-toggle-description">
			<p id="desc-cloud" class="toggle-desc">
				{'pcom_pricing_page_cloud_subtitle'|translate}
			</p>
			<p id="desc-selfhosted" class="toggle-desc d-none">
				{'pcom_pricing_page_on_premise_subtitle'|translate}
			</p>
		</div>
	</div>
</section>

<div id="card-selfhosted" class="selfhosted-card-container d-none-card">
	{include
		file="template/include/card/global_text_image.tpl"
		title={'pcom_pricing_page_intro_title'|translate} desc={'pricing selfhosted description card'|translate} image="{$PORG_ROOT_URL}images/pricing/selfhosted_deploy.webp" 
	}
</div>

<div id="pricing-content-cloud" class="pricing-content">
	{include file="template/include/card/pricing_opt_display.tpl"}
	<div id="cloud-storage" class="pricing-storage-content d-none-card">
		{include file="template/pricing/cloud.tpl" }
	</div>
</div>

<div id="pricing-content-selfhosted" class="pricing-content">
	{include file="template/pricing/self_hosted.tpl"}
</div>


<section class="faq_pricing_container container">
	<div class="faq_pricing_header">
		<h3 class="faq_pricing_title text-center">{'pcom_pricing_page_faq_title'|translate}</h2>
	</div>
	<div class="accordion accordion-flush" id="faqPiwigo">
		<div class="row faq_pricing_grid g-0">
			{foreach from=$faqs item=faq}
				{include
					file="template/include/card/faq_item.tpl"
					faq_id=$faq.id
					faq_question=$faq.question
					faq_answer=$faq.answer
				}
			{/foreach}
		</div>
	</div>
</section>

<script src="{$PORG_ROOT_URL}{'js/pricing_switch.js'|porg_versioned}"></script>
<script src="{$PORG_ROOT_URL}{'js/compare_toggle.js'|porg_versioned}"></script>
