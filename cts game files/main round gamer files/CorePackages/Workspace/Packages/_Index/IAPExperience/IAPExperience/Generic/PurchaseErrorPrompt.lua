-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.IAPExperience.IAPExperience.Generic.PurchaseErrorPrompt
-- Decompile time: 7.57 ms

local Parent_3 = script.Parent
local Parent = Parent_3.Parent
local Parent_2 = Parent.Parent
local Roact = require(Parent_2.Roact)
local UIBlox = require(Parent_2.UIBlox)
local InteractiveAlert = UIBlox.App.Dialog.Alert.InteractiveAlert
local ButtonType = UIBlox.App.Button.Enum.ButtonType
local Images = UIBlox.App.ImageSet.Images
local LocalizationService = game:GetService("LocalizationService")
local Localization = require(Parent_2.AppLocales).Localization
local LocalizationProvider = require(Parent_2.Localization).LocalizationProvider
local withLocalization = require(Parent_2.Localization).withLocalization
local PurchaseErrorType = require(Parent.Enums.PurchaseErrorType)
local EconomicRestrictionsViolationType = require(Parent.Enums.EconomicRestrictionsViolationType)
local PurchaseFlowType = require(Parent_3.PurchaseFlowType)
local default = require(Parent_2.LoggingProtocol).default
local logger = require(Parent.Utility.logger)
local getAppContext = require(Parent.Utility.getAppContext)
local v1 = Roact.Component:extend(script.Name)
local PurchaseErrorPromptCounter = require(Parent.Generic.Events.PurchaseErrorPromptCounter)
local PurchaseErrorPromptShownCounter = PurchaseErrorPromptCounter.PurchaseErrorPromptShownCounter
local EconomicRestrictionsPromptShownCounter = PurchaseErrorPromptCounter.EconomicRestrictionsPromptShownCounter
v1.defaultProps = {anchorPoint = Vector2.new(0.5, 0.5), position = UDim2.new(0.5, 0, 0.5, 0)}

function v1.getErrorTitle(a1, a2, a3, a4)
    -- Line: 49
    -- upvalues: PurchaseErrorType (val), PurchaseFlowType (val)
    -- types: a1: table, a2: table
    if a3 == PurchaseErrorType.FailedRobuxPurchase then
        return a2.robuxFailedPurchaseTitle
    end

    if a3 == PurchaseErrorType.AlreadySubscribed then
        return a2.alreadySubscribedTitle
    end

    if a4 == PurchaseFlowType.Subscription then
        return a2.cantSubscribeTitle
    end

    return a2.titleText
end

function v1.getErrorMessage(a1, a2, a3, a4)
    -- Line: 61
    -- upvalues: PurchaseErrorType (val)
    -- types: a1: table, a2: table, a4: table
    if a3 == PurchaseErrorType.AlreadyOwn then
        return a2.alreadyOwnText
    end

    if a3 == PurchaseErrorType.FailedGrant then
        return a2.failedGrantText
    end

    if a3 == PurchaseErrorType.FailedGrantUnknown then
        return a2.failedGrantUnknownText
    end

    if a3 == PurchaseErrorType.Limited then
        return a2.limitedText
    end

    if a3 == PurchaseErrorType.NotEnoughRobux then
        return a2.notEnoughRobuxText
    end

    if a3 == PurchaseErrorType.NotForSale then
        return a2.notForSaleText
    end

    if a3 == PurchaseErrorType.NotForSaleExperience then
        return a2.notForSaleExperienceText
    end

    if a3 == PurchaseErrorType.PremiumOnly then
        return a2.premiumOnlyText
    end

    if a3 == PurchaseErrorType.ThirdPartyDisabled then
        return a2.thirdPartyDisabledText
    end

    if a3 == PurchaseErrorType.Under13 then
        return a2.under13Text
    end

    if a3 == PurchaseErrorType.PremiumPlatformUnavailable then
        return a2.premiumPlatformUnavailable
    end

    if a3 == PurchaseErrorType.AlreadyPremium then
        return a2.alreadyPremium
    end

    if a3 == PurchaseErrorType.PurchaseLimit then
        return a2.purchaseLimitText
    end

    if a3 == PurchaseErrorType.ParentalLimit then
        return a2.parentalLimitText
    end

    if a3 == PurchaseErrorType.FailedRobuxPurchase then
        return a2.robuxFailedPurchaseText
    end

    if a3 == PurchaseErrorType.AlreadySubscribed then
        return a2.alreadySubscribedText
    end

    if a3 == PurchaseErrorType.SubscriptionNotForSale then
        return a2.subscriptionNotForSaleText
    end

    if a3 == PurchaseErrorType.SubscriptionExceededUserSpendLimit then
        return a2.parentalRestrictionSubscriptionText
    end

    if a3 == PurchaseErrorType.SubscriptionUnsupportedLocale then
        return a2.subscriptionUnsupportedLocaleText
    end

    if a3 == PurchaseErrorType.RestrictedUser then
        return a2.restrictedUserText
    end

    if a3 ~= PurchaseErrorType.SubscriptionPurchasePlatformNotSupported
        and a3 ~= PurchaseErrorType.SubscriptionInvalidSaleLocation then
        if a3 == PurchaseErrorType.VpcRequired then
            return a2.vpcRequiredText
        end

        if a3 == PurchaseErrorType.ExceedParentalSpendLimit then
            return a2.exceedParentalSpendLimitText
        end

        if a3 == PurchaseErrorType.EconomicRestriction then
            return formatEconomicRestrictionText(a2, a4)
        end

        return a2.unknownText
    end

    return a2.subscriptionUnsupportedPlatformText
end

function formatEconomicRestrictionText(a1, a2)
    -- Line: 123
    -- upvalues: default (val), EconomicRestrictionsPromptShownCounter (val), getAppContext (val), logger (val)
    -- types: a1: table, a2: table
    local timeoutMinutes = a2.timeoutMinutes
    local violationType = a2.violationType

    default:logRobloxTelemetryCounter(
        EconomicRestrictionsPromptShownCounter,
        1,
        {violationType = tostring(violationType), appContext = getAppContext()}
    )

    if timeoutMinutes and violationType then
        local v1 = getEconomicRestrictionViolationLabel(a1, violationType)
        local v2 = math.ceil(timeoutMinutes / 60)

        if v2 >= 24 then
            return (a1.economicRestrictionBaseTextDays:gsub("{day}", (tostring((math.ceil(v2 / 24)))))):gsub("{violation}", v1)
        end

        return (a1.economicRestrictionBaseTextHours:gsub("{hour}", (tostring(v2)))):gsub("{violation}", v1)
    end

    logger.error({
        error = "Timeout and violationType is required for economic restriction text. Showing unknown error.",
        timeoutMinutes = timeoutMinutes,
        violationType = violationType,
    })

    return a1.unknownText
end

function getEconomicRestrictionViolationLabel(a1, a2)
    -- Line: 154
    -- upvalues: EconomicRestrictionsViolationType (val), logger (val)
    -- types: a1: table
    if a2 == EconomicRestrictionsViolationType.Chargeback then
        return a1.chargebackViolationLabel
    end

    if a2 == EconomicRestrictionsViolationType.AbuseOfAffiliateSystem then
        return a1.fraudAbuseOfAffiliateSystemViolationLabel
    end

    if a2 == EconomicRestrictionsViolationType.AttemptedUnauthorizedPaymentMethodUse then
        return a1.fraudAttemptedUnauthorizedPaymentMethodUseViolationLabel
    end

    if a2 == EconomicRestrictionsViolationType.PaymentAuthorizationAttempt then
        return a1.fraudPaymentAbuseViolationLabel
    end

    if a2 == EconomicRestrictionsViolationType.RepeatedRefundRequests then
        return a1.fraudRepeatedRefundRequestsViolationLabel
    end

    if a2 == EconomicRestrictionsViolationType.SuspiciousAccountPatterns then
        return a1.fraudSuspiciousAccountPatternsViolationLabel
    end

    if a2 == EconomicRestrictionsViolationType.SuspiciousRefundRequests then
        return a1.fraudSuspiciousRefundRequestsViolationLabel
    end

    if a2 == EconomicRestrictionsViolationType.UnauthorizedPurchase then
        return a1.fraudUnauthorizedPurchaseViolationLabel
    end

    if a2 == EconomicRestrictionsViolationType.UseOfUnauthorizedOffPlatformTransactions then
        return a1.fraudUseOfUnauthorizedOffPlatformTransactionsViolationLabel
    end

    if a2 == EconomicRestrictionsViolationType.VirtualEconomyAbuse then
        return a1.fraudVirtualEconomyAbuseViolationLabel
    end

    logger.error({message = "Invalid violation type", violationType = a2})

    return ""
end

function getIsAlreadyOwnedError(a1) -- Line: 185; upvalues: PurchaseErrorType (val)
    local v1 = true

    if a1 ~= PurchaseErrorType.AlreadyOwn then
        v1 = true

        if a1 ~= PurchaseErrorType.AlreadyPremium then
            v1 = a1 == PurchaseErrorType.AlreadySubscribed
        end
    end

    return v1
end

function getErrorTitleIcon(a1) -- Line: 191; upvalues: Images (val)
    if getIsAlreadyOwnedError(a1) then
        return Images["icons/status/success_large"]
    end

    return Images["icons/status/error_large"]
end

function v1.renderNewAlertWithLocalization(a1) -- Line: 198; upvalues: withLocalization (val)
    return withLocalization({
        titleText = "IAPExperience.PurchaseError.Title.Error",
        robuxFailedPurchaseTitle = "IAPExperience.PurchaseError.Title.RobuxPurchaseFailed",
        robuxFailedPurchaseText = "IAPExperience.PurchaseError.Text.FailedRobuxPurchase",
        unknownText = "IAPExperience.PurchaseError.Text.UnknownError",
        okText = "IAPExperience.PurchaseError.Text.Ok",
        alreadyOwnText = "IAPExperience.PurchaseError.Text.AlreadyOwn",
        failedGrantText = "IAPExperience.PurchaseError.Text.FailedGrant",
        failedGrantUnknownText = "IAPExperience.PurchaseError.Text.FailedGrantUnknown",
        limitedText = "IAPExperience.PurchaseError.Text.Limited",
        notEnoughRobuxText = "IAPExperience.PurchaseError.Text.NotEnoughRobux",
        notForSaleText = "IAPExperience.PurchaseError.Text.NotForSale",
        notForSaleExperienceText = "IAPExperience.PurchaseError.Text.NotForSaleExperience",
        premiumOnlyText = "IAPExperience.PurchaseError.Text.PremiumOnly",
        thirdPartyDisabledText = "IAPExperience.PurchaseError.Text.ThirdPartyDisabled",
        under13Text = "IAPExperience.PurchaseError.Text.Under13",
        premiumPlatformUnavailable = "IAPExperience.PurchaseError.Text.PremiumPlatformUnavailable",
        alreadyPremium = "IAPExperience.PurchaseError.AlreadyPremium",
        purchaseLimitText = "IAPExperience.PurchaseError.Text.PurchaseLimit",
        parentalLimitText = "IAPExperience.PurchaseError.Text.ParentalLimit",
        alreadySubscribedTitle = "IAPExperience.PurchaseError.Title.AlreadySubscribed",
        cantSubscribeTitle = "IAPExperience.PurchaseError.Title.CantSubscribe",
        alreadySubscribedText = "IAPExperience.PurchaseError.Text.AlreadySubscribed",
        subscriptionNotForSaleText = "IAPExperience.PurchaseError.Text.SubscriptionNotForSale",
        parentalRestrictionSubscriptionText = "IAPExperience.PurchaseError.Text.ParentalRestrictionSubscription",
        subscriptionUnsupportedLocaleText = "IAPExperience.PurchaseError.Text.SubscriptionUnsupportedLocale",
        restrictedUserText = "IAPExperience.PurchaseError.Text.RestrictedUser",
        subscriptionUnsupportedPlatformText = "IAPExperience.PurchaseError.Text.SubscriptionUnsupportedPlatform",
        vpcRequiredText = "IAPExperience.PurchaseError.Text.VpcRequired",
        exceedParentalSpendLimitText = "Feature.Subscription.Message.MonthlySpendRestrictionsMonthlyLimitExceed",
        chargebackViolationLabel = "Feature.NotApproved.Label.AbuseType.Chargeback",
        fraudAbuseOfAffiliateSystemViolationLabel = "Feature.NotApproved.Label.Sublabel.FraudAbuseOfTheAffiliateSystem",
        fraudAttemptedUnauthorizedPaymentMethodUseViolationLabel = "Feature.NotApproved.Label.Sublabel.FraudAttemptedUnauthorizedPaymentMethodUse",
        fraudPaymentAbuseViolationLabel = "Feature.NotApproved.Label.Sublabel.FraudPaymentAbuse",
        fraudRepeatedRefundRequestsViolationLabel = "Feature.NotApproved.Label.Sublabel.FraudRepeatedRefundRequests",
        fraudSuspiciousAccountPatternsViolationLabel = "Feature.NotApproved.Label.Sublabel.FraudSuspiciousAccountPatterns",
        fraudSuspiciousRefundRequestsViolationLabel = "Feature.NotApproved.Label.Sublabel.FraudSuspiciousRefundRequests",
        fraudUnauthorizedPurchaseViolationLabel = "Feature.NotApproved.Label.Sublabel.FraudUnauthorizedPurchase",
        fraudUseOfUnauthorizedOffPlatformTransactionsViolationLabel = "Feature.NotApproved.Label.Sublabel.FraudUseOfUnauthorizedOffPlatformTransactions",
        fraudVirtualEconomyAbuseViolationLabel = "Feature.NotApproved.Label.Sublabel.FraudVirtualEconomyAbuse",
        economicRestrictionBaseTextHours = "IAPExperience.PurchaseError.Text.EconomicRestrictionsHours",
        economicRestrictionBaseTextDays = "IAPExperience.PurchaseError.Text.EconomicRestrictionsDays",
    })(function(a1_2) -- Line: 241; upvalues: a1 (val)
        return a1:renderAlert(a1_2)
    end)
end

function v1.render(a1)
    -- Line: 246
    -- upvalues: Roact (val), LocalizationProvider (val), Localization (val), LocalizationService (val)
    return Roact.createElement(
        LocalizationProvider,
        {localization = Localization.new(LocalizationService.RobloxLocaleId)},
        {Alert = a1:renderNewAlertWithLocalization()}
    )
end

function v1:renderAlert(a2)
    -- Line: 254
    -- upvalues: PurchaseErrorType (val), logger (val), getAppContext (val), default (val)
    -- upvalues: PurchaseErrorPromptShownCounter (val), Roact (val), InteractiveAlert (val), ButtonType (val)
    -- types: self: table, a2: table
    local props = self.props
    local v1 = props.errorType and PurchaseErrorType.toRawValue(props.errorType)
        or tostring(props.errorType)

    logger.debug({
        message = "Purchase Error Prompt Shown",
        errorType = tostring(props.errorType),
        errorLabel = v1,
        flowType = tostring(props.flowType),
        screenHeight = props.screenSize.Y,
        screenWidth = props.screenSize.X,
        portrait = props.screenSize.X < props.screenSize.Y,
        appContext = getAppContext(),
    })

    default:logRobloxTelemetryCounter(
        PurchaseErrorPromptShownCounter,
        1,
        {
            errorType = tostring(props.errorType),
            errorLabel = v1,
            flowType = tostring(props.flowType),
            screenHeight = props.screenSize.Y,
            screenWidth = props.screenSize.X,
            portrait = props.screenSize.X < props.screenSize.Y,
            appContext = getAppContext(),
        }
    )

    return Roact.createElement(
        InteractiveAlert,
        {
            anchorPoint = props.anchorPoint,
            position = props.position,
            screenSize = props.screenSize,
            title = self:getErrorTitle(a2, props.errorType, props.flowType),
            titleIcon = getErrorTitleIcon(props.errorType),
            bodyText = self:getErrorMessage(a2, props.errorType, props.economicRestrictionError),
            buttonStackInfo = {
                buttons = {
                    {
                        buttonType = ButtonType.PrimarySystem,
                        props = {
                            onActivated = props.doneActivated,
                            text = a2.okText,
                            inputIcon = props.doneControllerIcon,
                        },
                    },
                },
            },
        }
    )
end

return v1