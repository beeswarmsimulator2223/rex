-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Ads.CreateAdCampaignSheet.useCreateAdCampaignSheetViewModel
-- Decompile time: 45.56 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local HttpService = game:GetService("HttpService")
local LocalizationService = game:GetService("LocalizationService")
local CreatorCredit = require(Parent.DataHydration.CreatorCredit)
local CreatorAgentChat = require(Parent.DataHydration.CreatorAgentChat)
local DataHydration = require(Parent.DataHydration)
local FocusNavigationUtils = require(Parent.FocusNavigationUtils)
local Foundation = require(Parent.Foundation)
local InputHandlers = require(Parent.InputHandlers)
local NumberLocalization = require(Parent.Localization).NumberLocalization
local React = require(Parent.React)
local ReactFocusNavigation = require(Parent.ReactFocusNavigation)
local Responsive = require(Parent.Responsive)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local useOpenWebView = require(Parent.WebViewUtils).useOpenWebView
local FFlagEnablePaidAds = require(BuildExperience.Flags.FFlagEnablePaidAds)
local FFlagBuildAdsManagerUniverseUrl = require(BuildExperience.Flags.FFlagBuildAdsManagerUniverseUrl)
local FFlagBuildAdsFundedNotCreatedError = require(Parent.SharedFlags).FFlagBuildAdsFundedNotCreatedError
local FFlagBuildExperienceAdsAndRobuxTelemetry = require(BuildExperience.Flags.FFlagBuildExperienceAdsAndRobuxTelemetry)
local getAdsManagerUrl = require(script.Parent.Parent.getAdsManagerUrl)
local adCampaignEligibilityUtils = require(script.Parent.Parent.adCampaignEligibilityUtils)
local adCampaignScheduleUtils = require(script.Parent.Parent.adCampaignScheduleUtils)
local CreateAdCampaignSheetConfig = require(script.Parent.CreateAdCampaignSheetConfig)

require(script.Parent.CreateAdCampaignSheetView)

local LocalizationStrings = require(BuildExperience.LocalizationStrings)
local useOpenBuyRobuxWebView = require(BuildExperience.Components.CreatorCreditSheet.useOpenBuyRobuxWebView)
local useOpenWebViewWithResumeRefresh = require(BuildExperience.utils.useOpenWebViewWithResumeRefresh)
local sendBuildExperienceEvent = require(BuildExperience.Telemetry.sendBuildExperienceEvent)
local DataStatus = DataHydration.DataStatus
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum
local FocusNavigationEventNameEnum = FocusNavigationUtils.FocusNavigationEventNameEnum
local IconName = Foundation.Enums.IconName
local campaignEndMs = adCampaignScheduleUtils.campaignEndMs
local useDefaultFocusBehavior = ReactFocusNavigation.useDefaultFocusBehavior
local useFocusRoot = FocusNavigationUtils.useFocusRoot
local u135 = Signals.createSignal({status = "succeeded"})
local u136 = {isDismissed = false, isRetryPending = false, isSheetHiddenAfterRetry = false}

function u136.markRetrying() -- Line: 120
end

function u136.markDismissed() -- Line: 121
end

local u139 = {}
u139[Enum.KeyCode.ButtonB] = FocusNavigationEventNameEnum.NavigateBack
u139[Enum.KeyCode.Escape] = FocusNavigationEventNameEnum.NavigateBack

local function formatNumber(a1)
    -- Line: 129
    -- upvalues: NumberLocalization (val), LocalizationService (val)
    -- types: a1: number
    return NumberLocalization.localize(string.format("%.0f", (math.floor(a1))), LocalizationService.RobloxLocaleId)
end

local function requireCampaignValue(a1, a2) -- Line: 133; types: a1: number?, a2: string
    if a1 == nil then
        error((("%* is required for the two-option ad campaign sheet"):format(a2)))
    end

    return a1
end

local function requireCampaignOffers(a1) -- Line: 140
    if a1 == nil or a1.feedback == nil and a1.plays == nil then
        error("campaignOffers is required for the two-option ad campaign sheet")
    end

    return a1
end

local function getCampaignOffer(a1, a2) -- Line: 147; types: a2: string?
    if a2 == "feedback" then
        return a1.feedback
    end

    if a2 == "plays" then
        return a1.plays
    end

    return nil
end

local function toCampaignOption(a1, a2, a3, a4, a5)
    -- Line: 153
    -- upvalues: NumberLocalization (val), LocalizationService (val)
    -- types: a2: string, a3: string, a4: string, a5: string
    local v1 = a1.fundingType == "free"
    return {
        value = a1.campaignOption,
        title = a2,
        runDates = a3,
        description = a4,
        priceText = if not v1 then
            NumberLocalization.localize(string.format("%.0f", (math.floor(a1.priceRobux))), LocalizationService.RobloxLocaleId)
        else
            a5,
        originalPriceText = if not v1 then
            nil
        else
            NumberLocalization.localize(string.format("%.0f", (math.floor(a1.priceRobux))), LocalizationService.RobloxLocaleId),
    }
end

local function useTwoOptionsControls(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15)
    -- Line: 171
    -- upvalues: Responsive (val), CreatorAgentChat (val), adCampaignEligibilityUtils (val), React (val)
    -- upvalues: SignalsReact (val), u135 (val), FocusNavigationEventNameEnum (val), InputHandlers (val)
    -- upvalues: FFlagBuildAdsFundedNotCreatedError (val), useFocusRoot (val), FocusNavigableSurfaceIdentifierEnum (val)
    -- upvalues: u139 (val), useDefaultFocusBehavior (val), useOpenBuyRobuxWebView (val)
    -- upvalues: FFlagBuildAdsManagerUniverseUrl (val), getAdsManagerUrl (val), useOpenWebViewWithResumeRefresh (val)
    -- upvalues: FFlagBuildExperienceAdsAndRobuxTelemetry (val), sendBuildExperienceEvent (val), HttpService (val)
    -- types: a1: boolean, a2: function, a3: function, a5: boolean, a6: boolean, a7: function, a9: string, a10: number?
    -- types: a11: boolean, a12: boolean, a13: boolean, a14: boolean, a15: number?
    local u397, u411, v1, v2, v3, v4
    local v5 = Responsive.usePreferredInput()
    local adCampaignCheckFunds = CreatorAgentChat.getCreatorAgentChatStore(false).adCampaignCheckFunds
    local v6 = adCampaignEligibilityUtils.getDefaultOffer(a4)
    local campaignOption = if a8 == nil then v6.campaignOption else a8.campaignOption
    local u33, u34 = React.useState(campaignOption)
    local u38 = React.useRef(nil)
    local u42, u43 = React.useState(nil)
    local v7 = SignalsReact.useSignalState(if u42 == nil then u135 else u42.state)
    local v8 = {adCampaignCheckFunds}
    local u59 = React.useCallback(
        function(a1) -- Line: 200; upvalues: u43 (val), adCampaignCheckFunds (val)
            if a1 ~= nil and a1.fundingType == "paid" then
                u43(
                    adCampaignCheckFunds({campaignOption = a1.campaignOption})
                )
                return
            end

            u43(nil)
        end,
        v8
    )
    local v9 = {u42 or false}

    React.useEffect(
        function() -- Line: 209; upvalues: u42 (val)
            if u42 == nil then
                return
            end

            return function() -- Line: 213; upvalues: u42 (upval)
                u42.dispose()
            end
        end,
        v9
    )

    v9 = {a1, a5, a6, campaignOption, a4}
    React.useEffect(
        function()
            -- Line: 218
            -- upvalues: a1 (val), a6 (val), u34 (val), campaignOption (val), u43 (val), a5 (val), a4 (val)
            if a1 then
                u34(function(a1) -- Line: 226; upvalues: a5 (upval), a6 (upval), a4 (upval), campaignOption (upval)
                    if not a5 and not a6 then
                        return campaignOption
                    end

                    local v1 = a4

                    if (if a1 ~= "feedback" then
                        if a1 ~= "plays" then nil else v1.plays
                    else
                        v1.feedback)
                        ~= nil then
                        return a1
                    end

                    return campaignOption
                end)
                return
            end

            if not a6 then
                u34(campaignOption)
            end

            u43(nil)
        end,
        v9
    )

    local feedback = if u33 ~= "feedback" then
        if u33 ~= "plays" then nil else a4.plays
    else
        a4.feedback
    local u100 = a6

    if u100 then
        u100 = true

        if u38.current ~= nil then
            u100 = u38.current == u33
        end
    end

    local v10 = {a1, a5, u100, feedback, u59}
    React.useEffect(
        function() -- Line: 239; upvalues: a1 (val), u100 (val), a5 (val), u59 (val), feedback (val)
            if a1 and not u100 and not a5 then
                u59(feedback)
            end
        end,
        v10
    )

    v10 = {a2}
    v9 = React.useMemo(
        function() -- Line: 245; upvalues: FocusNavigationEventNameEnum (upval), InputHandlers (upval), a2 (val)
            local v1 = {}
            v1[FocusNavigationEventNameEnum.NavigateBack] = {
                handler = InputHandlers.onRelease(function(a1) -- Line: 248; upvalues: a2 (upval)
                    a2()
                    a1:cancel()
                end),
            }

            return v1
        end,
        v10
    )
    local v11 = FFlagBuildAdsFundedNotCreatedError and a1 and (a11 and u100 or a12)
    v10 = FFlagBuildAdsFundedNotCreatedError and (v11 or a13)
    local v12, v13 = useDefaultFocusBehavior(
        (useFocusRoot({
            isAutoFocusRoot = true,
            shouldRestoreFocus = false,
            surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.PopUp,
            isFocusable = a1 and not v10,
            eventMap = u139,
            eventHandlers = v9,
        }))
    )
    local v14 = {a14}
    local v15 = React.useCallback(
        function(a1)
            -- Line: 271
            -- upvalues: FFlagBuildAdsFundedNotCreatedError (upval), a14 (val), u34 (val)
            -- types: a1: string
            if FFlagBuildAdsFundedNotCreatedError and a14 then
                return
            end

            u34(a1)
        end,
        v14
    )
    local result = v7.result
    local u209 = false

    if feedback ~= nil then
        u209 = feedback.fundingType == "paid"
    end

    local v16 = not a5

    if v16 then
        v16 = not u100

        if v16 then
            v16 = u209

            if v16 then
                v16 = true

                if u42 ~= nil then
                    v16 = v7.status == "pending"
                end
            end
        end
    end

    local u245 = not a5

    if u245 then
        u245 = not u100

        if u245 then
            u245 = u209

            if u245 then
                u245 = v7.status == "failed"
            end
        end
    end

    local canFund = u209

    if canFund then
        canFund = false

        if v7.status == "succeeded" then
            canFund = false

            if result ~= nil then
                canFund = result.canFund
            end
        end
    end

    local u270 = not a5

    if u270 then
        u270 = not u100

        if u270 then
            u270 = u209

            if u270 then
                u270 = false

                if v7.status == "succeeded" then
                    u270 = false

                    if result ~= nil then
                        u270 = not result.canFund
                    end
                end
            end
        end
    end

    local v17 = {a1, u209, feedback, u59, a7}
    local v18 = React.useCallback(
        function() -- Line: 297; upvalues: a7 (val), a1 (val), u209 (val), u59 (val), feedback (val)
            a7()

            if a1 and u209 then
                u59(feedback)
            end
        end,
        v17
    )
    local u317 = useOpenBuyRobuxWebView(v18)
    local u363 = if not FFlagBuildAdsManagerUniverseUrl then
        useOpenWebViewWithResumeRefresh(getAdsManagerUrl.getDefaultAdsManagerUrl(), a9, v18)
    else
        useOpenWebViewWithResumeRefresh(getAdsManagerUrl.getAdsManagerUrl(a10), a9, v18)

    if not FFlagBuildExperienceAdsAndRobuxTelemetry then
        u397 = nil
    else
        v1 = {u33, a15}
        u397 = React.useCallback(
            function(a1, a2, a3)
                -- Line: 317
                -- upvalues: u33 (val), sendBuildExperienceEvent (upval), a15 (val)
                -- types: a2: string, a3: string?
                local v1 = {
                    context = a2,
                    isInExperience = if game.GameId ~= 0 then "true" else "false",
                }

                if u33 ~= nil then
                    v1.campaignOption = u33
                end

                if a3 ~= nil then
                    v1.buyRobuxAttemptId = a3
                end

                sendBuildExperienceEvent(
                    a1,
                    {universeId = a15},
                    v1
                )
            end,
            v1
        )
    end

    if not FFlagBuildExperienceAdsAndRobuxTelemetry then
        u411 = nil
    else
        v2 = {u397, u317, a15}
        u411 = React.useCallback(
            function(a1)
                -- Line: 334
                -- upvalues: HttpService (upval), u397 (val), u317 (val), a15 (val)
                -- types: a1: string
                local v1 = HttpService:GenerateGUID(false)

                if u397 ~= nil then
                    u397("BUY_ROBUX_CLICK", a1, v1)
                end

                u317({id = v1, context = a1, granularity = {universeId = a15}})
            end,
            v2
        )
    end

    if not FFlagBuildExperienceAdsAndRobuxTelemetry then
        v1 = nil
    else
        v3 = {u411}
        v1 = React.useCallback(
            function() -- Line: 343; upvalues: u411 (val)
                if u411 ~= nil then
                    u411("ad_campaign_balance")
                end
            end,
            v3
        )
    end

    if not FFlagBuildExperienceAdsAndRobuxTelemetry then
        v2 = nil
    else
        v4 = {u397, u363}
        v2 = React.useCallback(
            function() -- Line: 350; upvalues: u397 (val), u363 (ref)
                if u397 ~= nil then
                    u397("ADS_MANAGER_OPEN_CLICK", "ad_credits_callout")
                end

                u363()
            end,
            v4
        )
    end

    local v19 = {
        a3,
        feedback,
        u270,
        u317,
        u209,
        u100,
        canFund,
        u245,
        u59,
        if not FFlagBuildExperienceAdsAndRobuxTelemetry then nil else u411,
    }
    v3 = React.useCallback(
        function()
            -- Line: 358
            -- upvalues: u270 (val), FFlagBuildExperienceAdsAndRobuxTelemetry (upval), u411 (val), u317 (val)
            -- upvalues: u245 (val), u59 (val), feedback (val), u209 (val), u100 (val), canFund (val), u38 (val)
            -- upvalues: a3 (val)
            if u270 then
                if FFlagBuildExperienceAdsAndRobuxTelemetry and u411 ~= nil then
                    u411("ad_campaign_primary")
                    return
                end

                u317()

                return
            end

            if u245 then
                u59(feedback)
                return
            end

            if u209 and not u100 and not canFund then
                return
            end

            if feedback == nil then
                return
            end

            u38.current = feedback.campaignOption
            a3({paymentType = feedback.fundingType, campaignOption = feedback.campaignOption})
        end,
        v19
    )
    v4 = {}
    v4.sheetRootRef = v13
    v4.defaultOptionRef = v12
    v4.selectedOption = u33
    v4.showCloseButton = v5 ~= Responsive.Input.Directional
    v4.isFundingCheckPending = v16
    v19 = true

    if feedback ~= nil then
        v19 = not u100 and u209 and not canFund and not u270 and not u245
    end

    v4.isPrimaryActionDisabled = v19
    v4.shouldBuyRobux = u270
    v4.showAdCreditsCallout = not a5 and canFund and result.fundingSource == "ad_credit"
    v4.isErrorForSelectedOption = u100
    v4.isFundedErrorDialogOpen = v11
    v4.isSheetHidden = v10
    v4.onOptionChanged = v15
    v4.onOpenBuyRobux = if not FFlagBuildExperienceAdsAndRobuxTelemetry then
        u317
    else
        if v1 == nil then u317 else v1
    v4.onOpenAdsManager = if not FFlagBuildExperienceAdsAndRobuxTelemetry then
        u363
    else
        if v2 == nil then u363 else v2
    v4.onCreate = v3

    return v4
end

local function useFundedErrorDialogFlow(a1, a2, a3)
    -- Line: 429
    -- upvalues: React (val)
    -- types: a1: boolean, a2: boolean, a3: boolean
    local u46
    local v1, u7 = React.useState({
        isDismissed = false,
        isRetrying = false,
        isHiddenAfterRetry = false,
        wasCreatePending = a2,
        wasOpen = a1,
    })

    if v1.wasCreatePending ~= a2 or v1.wasOpen ~= a1 then
        local wasCreatePending = v1.wasCreatePending and not a2
        local v2 = {wasCreatePending = a2, wasOpen = a1}
        local isDismissed = v1.isDismissed and not wasCreatePending
        v2.isDismissed = isDismissed
        local isRetrying = v1.isRetrying and not wasCreatePending
        v2.isRetrying = isRetrying
        v2.isHiddenAfterRetry = a1
            and (v1.isHiddenAfterRetry or wasCreatePending and v1.isRetrying and not a3)

        u7(v2)
    end

    local v3 = {isDismissed = v1.isDismissed, isRetryPending = a2 and u46.isRetrying}
    local isHiddenAfterRetry_2 = u46.isHiddenAfterRetry and not a2 and not a3
    v3.isSheetHiddenAfterRetry = isHiddenAfterRetry_2

    function v3.markRetrying() -- Line: 461; upvalues: u46 (ref), u7 (val)
        local v1 = table.clone(u46)
        v1.isRetrying = true

        u7(v1)
    end

    function v3.markDismissed() -- Line: 466; upvalues: u46 (ref), u7 (val)
        local v1 = table.clone(u46)
        v1.isDismissed = true
        v1.isRetrying = false

        u7(v1)
    end

    return v3
end

local function useCloseWhileSheetShown(a1, a2) -- Line: 477; upvalues: React (val); types: a1: boolean, a2: function
    local u5 = React.useRef(a1)
    u5.current = a1

    return React.useCallback(
        function() -- Line: 482; upvalues: u5 (val), a2 (val)
            if u5.current then
                return
            end

            a2()
        end,
        {a2}
    )
end

return function(a1)
    -- Line: 490
    -- upvalues: CreatorCredit (val), React (val), SignalsReact (val), useOpenWebView (val), FFlagEnablePaidAds (val)
    -- upvalues: CreateAdCampaignSheetConfig (val), campaignEndMs (val), LocalizationStrings (val)
    -- upvalues: FFlagBuildAdsFundedNotCreatedError (val), useLocalization (val), u136 (val)
    -- upvalues: useFundedErrorDialogFlow (val), useTwoOptionsControls (val), FFlagBuildAdsManagerUniverseUrl (val)
    -- upvalues: FFlagBuildExperienceAdsAndRobuxTelemetry (val), useCloseWhileSheetShown (val), NumberLocalization (val)
    -- upvalues: LocalizationService (val), DataStatus (val), toCampaignOption (val), IconName (val)
    -- types: a1: table
    local BALANCE_UNAVAILABLE, campaignOffers, formatAdCampaignSheetLocalDate, runStartTimeMs, v1
    local u4 = CreatorCredit.getCreatorCreditStore(false)
    local v2 = {u4}
    local v3 = React.useMemo(
        function() -- Line: 492; upvalues: u4 (val)
            return u4.getQuotaSummary()
        end,
        v2
    )
    local v4 = SignalsReact.useSignalState(v3.data)
    v2 = SignalsReact.useSignalState(v3.status)
    local u20 = useOpenWebView()
    local v5 = FFlagEnablePaidAds

    if not v5 then
        campaignOffers = nil
    else
        campaignOffers = a1.campaignOffers

        if campaignOffers == nil
            or campaignOffers.feedback == nil and campaignOffers.plays == nil then
            error("campaignOffers is required for the two-option ad campaign sheet")
        end
    end

    local feedback = if campaignOffers == nil then nil else campaignOffers.feedback
    local plays = if campaignOffers == nil then nil else campaignOffers.plays
    local durationDays = if not v5 then
        a1.campaignDurationDays or CreateAdCampaignSheetConfig.DEFAULT_CAMPAIGN_DURATION_DAYS
    else
        if feedback == nil then
            a1.campaignDurationDays or CreateAdCampaignSheetConfig.DEFAULT_CAMPAIGN_DURATION_DAYS
        else
            feedback.durationDays
    local priceRobux = if not v5 then
        a1.estimatedPriceRobux or CreateAdCampaignSheetConfig.DEFAULT_ESTIMATED_PRICE_ROBUX
    else
        if feedback == nil then
            a1.estimatedPriceRobux or CreateAdCampaignSheetConfig.DEFAULT_ESTIMATED_PRICE_ROBUX
        else
            feedback.priceRobux

    if not v5 then
        runStartTimeMs = a1.runStartTimeMs or CreateAdCampaignSheetConfig.DEFAULT_RUN_START_TIME_MS
    else
        runStartTimeMs = a1.runStartTimeMs

        if runStartTimeMs == nil then
            error("runStartTimeMs is required for the two-option ad campaign sheet")
        end
    end

    local runEndTimeMs = if not v5 then
        if a1.runEndTimeMs == nil then
            CreateAdCampaignSheetConfig.DEFAULT_RUN_END_TIME_MS
        else
            a1.runEndTimeMs
    else
        campaignEndMs(runStartTimeMs, durationDays)
    local v6 = (if a1.useLocalRunDates ~= true then LocalizationStrings.formatAdCampaignSheetDate else LocalizationStrings.formatAdCampaignSheetLocalDate)(runStartTimeMs)
    local v7 = formatAdCampaignSheetLocalDate(runEndTimeMs)
    local TWO_OPTIONS_AD_CAMPAIGN_SHEET_TITLE = if not v5 then
        LocalizationStrings.AD_CAMPAIGN_SHEET_TITLE
    else
        LocalizationStrings.TWO_OPTIONS_AD_CAMPAIGN_SHEET_TITLE
    local TWO_OPTIONS_AD_CAMPAIGN_SHEET_MODERATION_NOTICE = if not v5 then
        LocalizationStrings.AD_CAMPAIGN_SHEET_MODERATION_NOTICE
    else
        LocalizationStrings.TWO_OPTIONS_AD_CAMPAIGN_SHEET_MODERATION_NOTICE
    local v8 = {title = TWO_OPTIONS_AD_CAMPAIGN_SHEET_TITLE}
    v8.description = {LocalizationStrings.AD_CAMPAIGN_SHEET_DESCRIPTION, durationDays = durationDays}
    v8.campaignTitle = {LocalizationStrings.AD_CAMPAIGN_SHEET_CAMPAIGN_TITLE, durationDays = durationDays}
    v8.runDates = {LocalizationStrings.AD_CAMPAIGN_SHEET_RUN_DATES, startDate = v6, endDate = v7}
    v8.free = LocalizationStrings.AD_CAMPAIGN_SHEET_FREE
    v8.earnedRobuxDisclaimer = LocalizationStrings.AD_CAMPAIGN_SHEET_EARNED_ROBUX_DISCLAIMER
    v8.includedTitle = LocalizationStrings.AD_CAMPAIGN_SHEET_INCLUDED_TITLE
    v8.maximizePlays = LocalizationStrings.AD_CAMPAIGN_SHEET_MAXIMIZE_PLAYS
    v8.targetPlayers = LocalizationStrings.AD_CAMPAIGN_SHEET_TARGET_PLAYERS
    v8.performanceReport = LocalizationStrings.AD_CAMPAIGN_SHEET_PERFORMANCE_REPORT
    v8.legal = {
        LocalizationStrings.AD_CAMPAIGN_SHEET_LEGAL,
        advertisingTermsStart = CreateAdCampaignSheetConfig.ADVERTISING_TERMS_START_MARKER,
        advertisingTermsEnd = CreateAdCampaignSheetConfig.ADVERTISING_TERMS_END_MARKER,
        advertisingStandardsStart = CreateAdCampaignSheetConfig.ADVERTISING_STANDARDS_START_MARKER,
        advertisingStandardsEnd = CreateAdCampaignSheetConfig.ADVERTISING_STANDARDS_END_MARKER,
    }
    v8.create = LocalizationStrings.AD_CAMPAIGN_SHEET_CREATE
    v8.moderationNotice = TWO_OPTIONS_AD_CAMPAIGN_SHEET_MODERATION_NOTICE
    v8.createError = LocalizationStrings.AD_CAMPAIGN_SHEET_CREATE_ERROR

    if v5 then
        v8.forbiddenError = LocalizationStrings.AD_CAMPAIGN_SHEET_FORBIDDEN_ERROR
        v8.insufficientFundsError = LocalizationStrings.AD_CAMPAIGN_SHEET_INSUFFICIENT_FUNDS_ERROR
        v8.internalError = LocalizationStrings.AD_CAMPAIGN_SHEET_INTERNAL_ERROR
        v8.missingThumbnailError = LocalizationStrings.AD_CAMPAIGN_SHEET_MISSING_THUMBNAIL_ERROR
        v8.introduction = LocalizationStrings.TWO_OPTIONS_AD_CAMPAIGN_SHEET_INTRODUCTION
        v8.startCampaignTitle = LocalizationStrings.TWO_OPTIONS_AD_CAMPAIGN_SHEET_CAMPAIGN_PICKER_TITLE

        if feedback ~= nil then
            v8.feedbackOptionTitle = {
                LocalizationStrings.TWO_OPTIONS_AD_CAMPAIGN_SHEET_OPTION_TITLE,
                durationDays = feedback.durationDays,
            }
            v8.feedbackRunDates = {
                LocalizationStrings.AD_CAMPAIGN_SHEET_RUN_DATES,
                startDate = v6,
                endDate = formatAdCampaignSheetLocalDate(campaignEndMs(runStartTimeMs, feedback.durationDays)),
            }
            v8.feedbackDescription = LocalizationStrings.TWO_OPTIONS_AD_CAMPAIGN_SHEET_SHORT_DESCRIPTION
        end

        if plays ~= nil then
            v8.playsOptionTitle = {
                LocalizationStrings.TWO_OPTIONS_AD_CAMPAIGN_SHEET_OPTION_TITLE,
                durationDays = plays.durationDays,
            }
            v8.playsRunDates = {
                LocalizationStrings.AD_CAMPAIGN_SHEET_RUN_DATES,
                startDate = v6,
                endDate = formatAdCampaignSheetLocalDate(campaignEndMs(runStartTimeMs, plays.durationDays)),
            }
            v8.playsDescription = LocalizationStrings.TWO_OPTIONS_AD_CAMPAIGN_SHEET_LONG_DESCRIPTION
        end

        v8.buyRobux = LocalizationStrings.CREATOR_CREDIT_BUY_ROBUX_BUTTON
        v8.adCreditsTitle = LocalizationStrings.TWO_OPTIONS_AD_CAMPAIGN_SHEET_AD_CREDITS_TITLE
        v8.adCreditsAction = LocalizationStrings.TWO_OPTIONS_AD_CAMPAIGN_SHEET_AD_CREDITS_ACTION
        v8.adsManager = LocalizationStrings.ADS_STATS_ADS_MANAGER

        if FFlagBuildAdsFundedNotCreatedError then
            v8.fundedNotCreatedTitle = LocalizationStrings.AD_CAMPAIGN_SHEET_FUNDED_NOT_CREATED_TITLE
            v8.fundedNotCreatedDescription = LocalizationStrings.AD_CAMPAIGN_SHEET_FUNDED_NOT_CREATED_DESCRIPTION
            v8.retry = LocalizationStrings.AD_CAMPAIGN_SHEET_RETRY
        end
    end

    local v9 = useLocalization(v8)
    local u259 = a1.waitForCreateResult == true
    local u265 = u259

    if u265 then
        u265 = a1.isCreatePending == true
    end

    local v10 = u259 and a1.hasCreateError == true
    local v11 = FFlagBuildAdsFundedNotCreatedError
        and v5 and a1.createErrorKind == "funded_not_created"
    local u297 = u136

    if FFlagBuildAdsFundedNotCreatedError then
        u297 = useFundedErrorDialogFlow(a1.isOpen, u265, v10)
    end

    local createError = v9.createError

    if v5 and v10 then
        local createErrorKind = a1.createErrorKind
        createError = if createErrorKind ~= "payment_required" then
            if createErrorKind ~= "ineligible" then
                if createErrorKind ~= "missing_thumbnail" then
                    v9.internalError
                else
                    v9.missingThumbnailError
            else
                v9.forbiddenError
        else
            v9.insufficientFundsError
    end

    if v11 then
        createError = v9.fundedNotCreatedDescription
    end

    local v12 = v11 and not u297.isDismissed
    local v13 = v11 and v10
    local useCallback = React.useCallback
    local v14 = {a1.onClose, u265}
    local u343 = useCallback(
        function() -- Line: 632; upvalues: u265 (val), a1 (val)
            if u265 then
                return
            end

            a1.onClose()
        end,
        v14
    )
    local useCallback_2 = React.useCallback
    local v15 = {a1.onCreate, u343, u259}
    local v16 = useCallback_2(
        function(a1_2) -- Line: 639; upvalues: a1 (val), u259 (val), u343 (val)
            a1.onCreate(a1_2)

            if not u259 then
                u343()
            end
        end,
        v15
    )
    local v17 = {u20}
    v14 = React.useCallback(
        function(a1) -- Line: 645; upvalues: u20 (val), CreateAdCampaignSheetConfig (upval); types: a1: string
            u20(CreateAdCampaignSheetConfig.ADVERTISING_TERMS_URL, a1)
        end,
        v17
    )
    local v18 = {u20}
    v15 = React.useCallback(
        function(a1) -- Line: 648; upvalues: u20 (val), CreateAdCampaignSheetConfig (upval); types: a1: string
            u20(CreateAdCampaignSheetConfig.ADVERTISING_STANDARDS_URL, a1)
        end,
        v18
    )
    v17 = nil

    if FFlagEnablePaidAds then
        local v19 = {u4}
        v17 = useTwoOptionsControls(
            a1.isOpen,
            u343,
            v16,
            campaignOffers,
            u265,
            v10,
            React.useCallback(
                function() -- Line: 654; upvalues: u4 (val)
                    u4.refreshQuotaSummary():catch(function() -- Line: 655
                    end)
                end,
                v19
            ),
            a1.attemptedOption,
            v9.adsManager,
            if not FFlagBuildAdsManagerUniverseUrl then nil else a1.universeId,
            v12,
            u297.isRetryPending,
            u297.isSheetHiddenAfterRetry,
            v13,
            if not FFlagBuildExperienceAdsAndRobuxTelemetry then nil else a1.universeId
        )
    end

    v18 = u343

    if FFlagBuildAdsFundedNotCreatedError then
        local isSheetHidden = false

        if v17 ~= nil then
            isSheetHidden = v17.isSheetHidden
        end

        v18 = useCloseWhileSheetShown(isSheetHidden, u343)
    end

    if v4 ~= nil then
        v1 = "ready"
        BALANCE_UNAVAILABLE = NumberLocalization.localize(string.format("%.0f", (math.floor(v4.robuxBalance))), LocalizationService.RobloxLocaleId)
    elseif v2 ~= DataStatus.Failed then
        v1 = "loading"
        BALANCE_UNAVAILABLE = CreateAdCampaignSheetConfig.BALANCE_LOADING
    else
        v1 = "failed"
        BALANCE_UNAVAILABLE = CreateAdCampaignSheetConfig.BALANCE_UNAVAILABLE
    end

    if not v5 then
        return {
            variant = "freeOptionOnly",
            isOpen = a1.isOpen,
            title = v9.title,
            description = v9.description,
            campaignTitle = v9.campaignTitle,
            estimatedPriceText = NumberLocalization.localize(string.format("%.0f", (math.floor(priceRobux))), LocalizationService.RobloxLocaleId),
            freeText = v9.free,
            earnedRobuxDisclaimer = v9.earnedRobuxDisclaimer,
            includedTitle = v9.includedTitle,
            benefits = {
                {icon = IconName.Calendar, text = v9.runDates},
                {icon = IconName.CirclePlay, text = v9.maximizePlays},
                {icon = IconName.ThreePeople, text = v9.targetPlayers},
                {icon = IconName.ChartScatterPlot, text = v9.performanceReport},
            },
            legalText = v9.legal,
            createText = v9.create,
            moderationNotice = v9.moderationNotice,
            balanceState = v1,
            balanceText = BALANCE_UNAVAILABLE,
            isCreatePending = u265,
            hasCreateError = v10,
            createErrorText = createError,
            onClose = u343,
            onCreate = v16,
            onAdvertisingTerms = v14,
            onAdvertisingStandards = v15,
        }
    end

    local u613 = v17
    local v20 = {variant = "twoOptions"}
    local isOpen_2 = a1.isOpen and not u613.isSheetHidden
    v20.isOpen = isOpen_2
    v20.sheetRootRef = u613.sheetRootRef
    v20.title = v9.title
    v20.description = v9.introduction
    v20.startCampaignTitle = v9.startCampaignTitle
    v20.selectedOption = u613.selectedOption
    v20.defaultOptionRef = u613.defaultOptionRef
    v20.feedbackOption = if feedback == nil then
        nil
    else
        toCampaignOption(feedback, v9.feedbackOptionTitle, v9.feedbackRunDates, v9.feedbackDescription, v9.free)
    v20.playsOption = if plays == nil then
        nil
    else
        toCampaignOption(plays, v9.playsOptionTitle, v9.playsRunDates, v9.playsDescription, v9.free)
    v20.legalText = v9.legal
    local buyRobux = if not u613.shouldBuyRobux then v9.create else v9.buyRobux
    v20.createText = buyRobux
    v20.moderationNotice = v9.moderationNotice
    v20.isCreatePending = u265
    v20.isFundingCheckPending = u613.isFundingCheckPending
    v20.isCreateDisabled = u613.isPrimaryActionDisabled
    v20.showAdCreditsCallout = u613.showAdCreditsCallout
    v20.adCreditsTitle = v9.adCreditsTitle
    v20.adCreditsAction = v9.adCreditsAction
    local isErrorForSelectedOption = u613.isErrorForSelectedOption and not v12
    v20.hasCreateError = isErrorForSelectedOption
    v20.createErrorText = createError
    v20.fundedErrorDialog = if not u613.isFundedErrorDialogOpen then
        nil
    else
        {
            title = v9.fundedNotCreatedTitle,
            description = v9.fundedNotCreatedDescription,
            retryText = v9.retry,
            isRetryPending = u265,
            onRetry = function() -- Line: 739; upvalues: u297 (ref), u613 (val)
                u297.markRetrying()
                u613.onCreate()
            end,
            onDismiss = function() -- Line: 743; upvalues: u265 (val), u297 (ref), u343 (val)
                if u265 then
                    return
                end

                u297.markDismissed()
                u343()
            end,
        }
    v20.isOptionLocked = if not FFlagBuildAdsFundedNotCreatedError then nil else v13
    v20.balanceState = v1
    v20.balanceText = BALANCE_UNAVAILABLE
    v20.showCloseButton = u613.showCloseButton
    v20.onOptionChanged = u613.onOptionChanged
    v20.onOpenBuyRobux = u613.onOpenBuyRobux
    v20.onOpenAdsManager = u613.onOpenAdsManager
    v20.onClose = v18
    v20.onCreate = u613.onCreate
    v20.onAdvertisingTerms = v14
    v20.onAdvertisingStandards = v15

    return v20
end