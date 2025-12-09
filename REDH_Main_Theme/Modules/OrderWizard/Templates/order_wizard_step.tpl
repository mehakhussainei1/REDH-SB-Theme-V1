<div data-action="skip-login-message" class="order-wizard-step-guest-message"></div>

{{#if showTitle}}
<header class="order-wizard-step-header">
	<h1 data-type="wizard-step-name-container" class="order-wizard-step-title">Review Billing Address and Payment Type</h1>
	<!-- <h1 data-type="wizard-step-name-container" class="order-wizard-step-title">{{title}}</h1> -->
	<!-- <h2 data-type="wizard-step-name-container" class="order-wizard-step-title">Enter Billing Information</h2> -->
</header>
{{/if}}

<div data-type="alert-placeholder-step"></div>

<div class="order-wizard-step-review-wrapper">

	<section class="order-wizard-step-review-main">
		<div id="wizard-step-review-left"></div>
	</section>

	<section id="wizard-step-review-right" class="order-wizard-step-review-secondary">
	</section>

</div>
<div data-cms-area="order_wizard_cms_area_1" data-cms-area-filters="page_type"></div>
<div class="order-wizard-step-content-wrapper">

	<div class="order-wizard-step-content-main">
		<div data-cms-area="order_wizard_cms_area_2" data-cms-area-filters="page_type"></div>
		<section id="wizard-step-content"></section>
		<div data-cms-area="order_wizard_cms_area_3" data-cms-area-filters="page_type"></div>
		<!-- Changes -->
		<!-- Authorization Section -->
		<div class="custom-signature-section order-wizard-address-module-show-addresses-container">
			<h1>Authorization</h1>
			
			<!-- Button to Open Modal -->
			<p style="font-weight: 600; line-height: 1.5; margin-bottom: 10px;"><u>
				Plan Year Maximum Sharing Allowable	
			</u></p>		
			
			<p style="font-family: 'Montserrat', sans-serif; line-height: 1.5;">
				The following Plan Year maximums apply to each Member. The following benefits are per Member per Plan Year. All benefits are subject to the pre-negotiated amount not to exceed Usual, Customary and Reasonable (UCR) which will be considered to be a Maximum Allowable Charge of 140% of Medicare.				
				<a>
					<button id="open-authorization-pdf" class="read-authorization-btn">Read More</button>
				</a>
			</p>
			<p id="warning-message" style="color: red; font-size: 14px; margin-top: 5px;">(Please read the whole authorization text before checking this box.)</p>	

			<!-- Checkbox -->
			<div class="custom-radio-section">
				<input id="custom-checkbox" type="checkbox" disabled>
				<label for="custom-checkbox"> By checking the box, I acknowledge that (1) I understand and agree to the authorization, (2) All payments are set up as 'Auto-Pay' and will be processed on the 15th of the month for the following months premium due. (Please note, your first payment will be deducted at the time of enrollment.)</label>
			</div>
			<div style="display: none;">
				<input id="signature-checkbox" type="checkbox">		
			</div>
		</div>

		<!-- <div class="custom-signature-section order-wizard-address-module-show-addresses-container">
			<div data-view="MemberEnrollment.ei1.CheckoutSignature.View"></div>
		</div> -->
		<!-- Agent for Reef -->
		<div class="custom-agent-field-section">
			<div class="agent-field-box" id="agent-field-box">
			<label for="agent">Agent</label>
 			 <input type="text" id="agent" name="agent"><br>
			</div>
		</div>
	</div>

	<div class="order-wizard-step-content-secondary">
		<div data-cms-area="order_wizard_cms_area_4" data-cms-area-filters="page_type"></div>
		<section id="wizard-step-content-right"></section>

		<div class="order-wizard-step-button-container">
			{{#if showContinueButton}}
			<div class="tooltip-wrapper" data-tooltip="Please check the authorization box and sign below to proceed">
				<button class="order-wizard-step-button-continue enroll-now-custom" id="order-wizard-step-button-continue" data-action="submit-step" disabled>
					{{continueButtonLabel}}
				</button>
			</div>
			{{/if}}
			<a href="/plan-options" rel="noopener noreferrer" class="order-wizard-step-button-back-anchor">
				<button class="order-wizard-step-button-back">
				{{translate 'Back'}}
				</button>
			 </a>
		</div>
	</div>


	<div class="order-wizard-step-actions">

		{{#if showBottomMessage}}
		<small class="order-wizard-step-message {{bottomMessageClass}}">
			{{bottomMessage}}
		</small>
		{{/if}}
	</div>
</div>

<script>
	var cart = SC.Application.getComponent("Cart");
	cart.getLines().then(function(cartLines) {
		if (cartLines && cartLines.length) {
			var authorizationDoc = cartLines[0]?.item?.extras?.custitem_ei1_authorization_document;

			$(".read-authorization-btn").on("click", function () {
				if (authorizationDoc) {
					window.open(authorizationDoc, "_blank"); 
				} else {
					alert("No authorization document available.");
				}
			});
		}
	}).catch(function(error) {
		console.error("Error fetching cart lines:", error);
	});

    $(document).ready(function () {
		// Hide button on checkout page
		var currentFragment = Backbone.history.fragment;

		if (currentFragment == 'opc') {
			$(".order-wizard-submitbutton-module-button").hide(); 
		} else if (currentFragment == 'review') {
			$(".order-wizard-submitbutton-module-button").show();
		}

        $('#custom-checkbox').prop('disabled', true);
        
        // Add a visual effect to make it look disabled
        $('#custom-checkbox').css({ "opacity": "0.5", "cursor": "not-allowed" });

        // Enable checkbox and remove warning message when 'Read More' is clicked
        $('#open-authorization-pdf').on('click', function () {
            $('#custom-checkbox').prop('disabled', false);
            $('#custom-checkbox').css({ "opacity": "1", "cursor": "pointer" });
            $('#warning-message').fadeOut(); // Hide the warning message
        });

		// Continue button disable
		$('.order-wizard-step-button-continue').prop('disabled', true);


		function validateContinueButton() {
			let isChecked = $("#custom-checkbox").is(":checked");
			// let isSigned = $("#signature-checkbox").is(":checked");

			if (isChecked) {
                $(".order-wizard-step-button-continue").prop("disabled", false);
				$(".tooltip-wrapper").removeAttr("data-tooltip");
            } else {
                $(".order-wizard-step-button-continue").prop("disabled", true);
				$(".tooltip-wrapper").attr("data-tooltip", "Please check the authorization box and sign below to proceed");
            }
    	}

		$("#custom-checkbox").change(validateContinueButton);
		$("#signature-checkbox").change(validateContinueButton);

        if ($('.order-wizard-paymentmethod-selector-module').length > 0) {
            $('.custom-signature-section').css('display', 'block');
			$('.custom-agent-field-section').css('display','block');
            $('.order-wizard-step-button-container').css('display', 'block');
            $('.order-wizard-cart-summary-container').css('display', 'block');
        } else if ($('.order-wizard-showpayments-module-details').length > 0) {
            $('.custom-signature-section').css('display', 'none');
			$('.custom-agent-field-section').css('display','none');
            $('.order-wizard-step-button-container').css('display', 'none');
        } else if ($('.order-wizard-confirmation-module').length > 0) {
            $('.order-wizard-cart-summary-container').css('display', 'none');
            $('.custom-signature-section').css('display', 'none');
			$('.custom-agent-field-section').css('display','none');
			$('.order-wizard-step-button-back-anchor').css('display', 'none');
        }else{
			$('.custom-signature-section').css('display', 'none');
			$('.custom-agent-field-section').css('display','none');
			$('.order-wizard-step-button-back-anchor').css('display', 'none');
		}

        if ($('.order-wizard-confirmation-module').length > 0) {
            $('.order-wizard-step-content-main').css('width', '100%');
        }
    });
</script>

{{!----
Use the following context variables when customizing this template:

showTitle (Boolean)
title (String)
showContinueButton (Boolean)
continueButtonLabel (String)
showSecondContinueButtonOnPhone (Boolean)
showBackButton (Boolean)
showBottomMessage (Boolean)
bottomMessage (String)
bottomMessageClass (String)

----}}