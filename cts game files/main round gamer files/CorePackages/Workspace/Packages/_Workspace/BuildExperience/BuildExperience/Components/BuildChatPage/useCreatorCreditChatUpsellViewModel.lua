-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.BuildChatPage.useCreatorCreditChatUpsellViewModel
-- Decompile time: 19.13 ms

local LocalizationService = game:GetService("LocalizationService")
local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local CreatorCredit = require(Parent.DataHydration.CreatorCredit)
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)
local Localization = require(Parent.Localization)
local useLocalization = Localization.Hooks.useLocalization
local NumberLocalization = Localization.NumberLocalization
local CreatorCreditConfig = require(BuildExperience.CreatorCreditConfig)
local useOpenBuyRobuxWebView = require(BuildExperience.Components.CreatorCreditSheet.useOpenBuyRobuxWebView)
local useRefreshCreatorCreditOnUnhide = require(BuildExperience.Components.CreatorCreditSheet.useRefreshCreatorCreditOnUnhide)
local LocalizationStrings = require(BuildExperience.LocalizationStrings)
local FFlagBuildExperienceModelPicker = require(BuildExperience.Flags.FFlagBuildExperienceModelPicker)
local FFlagBuildExperienceAdsAndRobuxTelemetry = require(BuildExperience.Flags.FFlagBuildExperienceAdsAndRobuxTelemetry)
local creatorCreditCardTelemetry = require(script.Parent.creatorCreditCardTelemetry)
local GetBuildCreatorCreditRefreshStore = require(BuildExperience.Stores.GetBuildCreatorCreditRefreshStore)
local LocalUserIdStore = (require(Parent.LocalUserIdStore)).LocalUserIdStore

local function formatRobux(a1)
    -- Line: 49
    -- upvalues: NumberLocalization (val), LocalizationService (val)
    -- types: a1: number
    return NumberLocalization.localize(string.format("%.0f", (math.floor(a1))), LocalizationService.RobloxLocaleId)
end

local function getQuotaBlockReason(a1)
    -- Line: 53
    -- upvalues: FFlagBuildExperienceModelPicker (val), CreatorCreditConfig (val)
    if a1 == nil then
        return nil
    end

    if FFlagBuildExperienceModelPicker then
        if a1.allowed == false then
            return a1.reason
        end

        return nil
    end

    if a1.allowed ~= nil then
        if a1.allowed then
            return nil
        end

        return a1.reason
    end

    if 0 < a1.freeTrialRemaining then
        return nil
    end

    if not a1.limitSettings.additionalUsageEnabled then
        return "FreeTrialExhausted"
    end

    if a1.robuxBalance < CreatorCreditConfig.FIntMinimumUsableRobuxBalance then
        return "InsufficientRobuxBalance"
    end

    if a1.limitSettings.dailyLimitSet
        and a1.limitRemaining < CreatorCreditConfig.FIntMinimumUsableRobuxBalance then
        return "DailyLimitReached"
    end

    return nil
end

return function(a1)
    -- Line: 81
    -- upvalues: CreatorCredit (val), FFlagBuildExperienceModelPicker (val), SignalsReact (val), LocalUserIdStore (val)
    -- upvalues: React (val), useLocalization (val), LocalizationStrings (val), NumberLocalization (val)
    -- upvalues: LocalizationService (val), GetBuildCreatorCreditRefreshStore (val), getQuotaBlockReason (val)
    -- upvalues: CreatorCreditConfig (val), useOpenBuyRobuxWebView (val), useRefreshCreatorCreditOnUnhide (val)
    -- upvalues: FFlagBuildExperienceAdsAndRobuxTelemetry (val), creatorCreditCardTelemetry (val)
    -- types: a1: table
    local u122, v1, v2
    local u4 = CreatorCredit.getCreatorCreditStore(false)
    local v3 = nil

    if FFlagBuildExperienceModelPicker then
        v3 = SignalsReact.useSignalState(LocalUserIdStore.getCurrentUserId)
    end

    local useMemo = React.useMemo
    local v4 = {}
    local namedTier = if not FFlagBuildExperienceModelPicker then nil else a1.namedTier
    v4[1] = u4
    v4[2] = namedTier
    v4[3] = v3
    local u31 = useMemo(
        function() -- Line: 87; upvalues: FFlagBuildExperienceModelPicker (upval), u4 (val), a1 (val)
            if FFlagBuildExperienceModelPicker then
                return assert(u4.getTierQuotaSummary, "Model picker requires tier quotas")("PRODUCT_BUILD", a1.namedTier or "default")
            end

            return u4.getQuotaSummary()
        end,
        v4
    )
    local u35 = SignalsReact.useSignalState(u31.data)
    local nextResetEligibleTime = if u35 == nil then nil else u35.nextResetEligibleTime
    local v5 = nil

    if FFlagBuildExperienceModelPicker and u35 ~= nil and u35.blockDetails ~= nil then
        local requiredRobux = u35.blockDetails.requiredRobux

        if requiredRobux ~= nil and requiredRobux > 0 then
            v5 = requiredRobux
        end
    end

    local v6 = {
        adjustLimit = LocalizationStrings.CREATOR_CREDIT_ADJUST_LIMIT_BUTTON,
        buyMoreDescription = LocalizationStrings.CREATOR_CREDIT_BUY_MORE_ROBUX_DESCRIPTION,
        buyMoreTitle = LocalizationStrings.CREATOR_CREDIT_BUY_MORE_ROBUX_TITLE,
        buyRobux = LocalizationStrings.CREATOR_CREDIT_BUY_ROBUX_SHEET_CONFIRM,
    }
    v6.modelBuyRobux = if v5 == nil then nil else LocalizationStrings.CREATOR_CREDIT_BUY_ROBUX_BUTTON
    v6.insufficientTitle = if v5 == nil then
        nil
    else
        LocalizationStrings.CREATOR_CREDIT_INSUFFICIENT_ROBUX_TITLE

    if v5 == nil then
        v2 = nil
    else
        v2 = {
            if a1.namedTier ~= "advanced" then
                LocalizationStrings.CREATOR_CREDIT_INSUFFICIENT_ROBUX_DEFAULT_AMOUNT_DESCRIPTION
            else
                LocalizationStrings.CREATOR_CREDIT_INSUFFICIENT_ROBUX_ADVANCED_AMOUNT_DESCRIPTION,
        }
        v2.ROBUX = NumberLocalization.localize(string.format("%.0f", (math.floor(v5))), LocalizationService.RobloxLocaleId)
    end

    v6.insufficientDescription = v2
    v6.dailyLimitDescription = LocalizationStrings.CREATOR_CREDIT_DAILY_LIMIT_REACHED_DESCRIPTION
    v6.dailyLimitTitle = LocalizationStrings.CREATOR_CREDIT_DAILY_LIMIT_REACHED_TITLE
    v6.freeTrialDescription = LocalizationStrings.CREATOR_CREDIT_FREE_LIMIT_REACHED_DESCRIPTION
    v6.freeTrialTitle = LocalizationStrings.CREATOR_CREDIT_FREE_LIMIT_REACHED_TITLE
    v6.freeTrialAction = LocalizationStrings.CREATOR_CREDIT_MANAGE_USAGE_BUTTON
    v6.notNow = LocalizationStrings.CREATOR_CREDIT_NOT_NOW_BUTTON
    v6.viewUsage = LocalizationStrings.CREATOR_CREDIT_VIEW_USAGE_BUTTON
    local v7 = useLocalization(v6)
    v6, u122 = React.useState(false)
    local u126 = a1.outOfCreditsPromptFailureCount or 0
    local u130 = React.useRef(u126)
    local u134 = React.useRef(0)
    local v8, u139 = React.useState(nil)
    local u150 = if not FFlagBuildExperienceModelPicker then nil else React.useRef(u35)
    local useCallback = React.useCallback
    local v9 = {}
    local namedTier_2 = if not FFlagBuildExperienceModelPicker then nil else a1.namedTier
    v9[1] = u4
    v9[2] = namedTier_2
    local u175 = useCallback(
        function()
            -- Line: 140
            -- upvalues: u134 (val), FFlagBuildExperienceModelPicker (upval), GetBuildCreatorCreditRefreshStore (upval)
            -- upvalues: u4 (val), u139 (val), getQuotaBlockReason (upval)
            local current = u134.current

            if FFlagBuildExperienceModelPicker then
                GetBuildCreatorCreditRefreshStore(false).refresh()
                return
            end

            ;((u4.refreshQuotaSummary()):andThen(function(a1)
                -- Line: 148
                -- upvalues: current (val), u134 (upval), u139 (upval), getQuotaBlockReason (upval)
                if a1 ~= nil and current == u134.current then
                    u139((getQuotaBlockReason(a1)))
                end
            end)):catch(function() -- Line: 153
            end)
        end,
        v9
    )

    if FFlagBuildExperienceModelPicker then
        local useEffect = React.useEffect
        v1 = {v3, a1.namedTier}

        useEffect(
            function() -- Line: 156; upvalues: u139 (val), u134 (val)
                u139(nil)
                return function() -- Line: 158; upvalues: u134 (upval)
                    local v1 = u134
                    v1.current = v1.current + 1
                end
            end,
            v1
        )
    end

    local useEffect_2 = React.useEffect
    v1 = {}
    local outOfCreditsPromptFailureReason = a1.outOfCreditsPromptFailureReason
    v1[1] = u126
    v1[2] = outOfCreditsPromptFailureReason
    v1[3] = u175
    v1[4] = if not FFlagBuildExperienceModelPicker then nil else u31

    useEffect_2(
        function()
            -- Line: 164
            -- upvalues: u126 (val), u130 (val), u134 (val), u150 (val), u31 (val), u139 (val), a1 (val), u122 (val)
            -- upvalues: u175 (val)
            if u130.current < u126 then
                u134.current = u134.current + 1

                if u150 then
                    u150.current = u31.data(false)
                end

                u139(a1.outOfCreditsPromptFailureReason)
                u122(false)
                u175()
            end

            u130.current = u126
        end,
        v1
    )

    if FFlagBuildExperienceModelPicker then
        v1 = {u35, u31}
        React.useEffect(
            function() -- Line: 184; upvalues: u150 (val), u35 (val), u31 (val), u139 (val)
                if u150 and u35 ~= u150.current and u31.status(false) == "Ready" then
                    u139(nil)
                end
            end,
            v1
        )
    end

    local u258 = React.useRef(a1.isAssistantResponding)
    local useEffect_4 = React.useEffect
    local v10 = {a1.isAssistantResponding, u175}

    useEffect_4(
        function()
            -- Line: 192
            -- upvalues: FFlagBuildExperienceModelPicker (upval), u258 (val), a1 (val), CreatorCreditConfig (upval)
            -- upvalues: u175 (val)
            if FFlagBuildExperienceModelPicker then
                return
            end

            local current = u258.current and not a1.isAssistantResponding
            u258.current = a1.isAssistantResponding

            if not current then
                return
            end

            local u14 = task.delay(CreatorCreditConfig.FIntPostTurnRefreshDelaySeconds, u175)

            return function() -- Line: 202; upvalues: u14 (val)
                task.cancel(u14)
            end
        end,
        v10
    )

    v10 = {nextResetEligibleTime, u175}
    React.useEffect(
        function()
            -- Line: 207
            -- upvalues: FFlagBuildExperienceModelPicker (upval), nextResetEligibleTime (val)
            -- upvalues: CreatorCreditConfig (upval), u175 (val)
            if FFlagBuildExperienceModelPicker then
                return
            end

            if nextResetEligibleTime ~= nil and nextResetEligibleTime ~= "" then
                local v1 = DateTime.fromIsoDate(nextResetEligibleTime)

                if v1 == nil then
                    return
                end

                local u20 = task.delay(math.max(1, v1.UnixTimestamp - DateTime.now().UnixTimestamp + CreatorCreditConfig.FIntResetRefreshBufferSeconds), u175)

                return function() -- Line: 225; upvalues: u20 (val)
                    task.cancel(u20)
                end
            end
        end,
        v10
    )

    v10 = {u175}
    v1 = useOpenBuyRobuxWebView(
        (React.useCallback(
            function() -- Line: 230; upvalues: u175 (val), u122 (val)
                u175()
                u122(true)
            end,
            v10
        ))
    )

    if not FFlagBuildExperienceModelPicker then
        useRefreshCreatorCreditOnUnhide(u175)
    end

    local useCallback_3 = React.useCallback
    local v11 = {a1.onOpenCreatorCreditPage}
    v10 = useCallback_3(
        function() -- Line: 239; upvalues: u122 (val), a1 (val)
            u122(true)

            if a1.onOpenCreatorCreditPage then
                a1.onOpenCreatorCreditPage()
            end
        end,
        v11
    )
    local v12 = React.useCallback(
        function() -- Line: 245; upvalues: u122 (val)
            u122(true)
        end,
        {}
    )
    v11 = v8 or getQuotaBlockReason(u35)
    local namedTier_3 = a1.namedTier
    local v13 = if not FFlagBuildExperienceAdsAndRobuxTelemetry then
        nil
    else
        creatorCreditCardTelemetry.useCardBuyRobux(a1.telemetry, v11, namedTier_3, v5, v1)
    local buyMoreTitle = v7.buyMoreTitle
    local buyMoreDescription = v7.buyMoreDescription
    local buyRobux = v7.buyRobux
    local viewUsage = v7.viewUsage
    local v14 = if not FFlagBuildExperienceAdsAndRobuxTelemetry then
        v1
    else
        if v13 == nil then v1 else v13
    local v15 = v10
    local v16 = "buy_robux"
    local v17 = "view_usage"

    if v11 == "FreeTrialExhausted" then
        buyMoreTitle = v7.freeTrialTitle
        buyMoreDescription = v7.freeTrialDescription
        buyRobux = v7.freeTrialAction
        viewUsage = v7.notNow
        v14 = v10
        v15 = v12
        v16 = "manage_usage"
        v17 = "not_now"
    elseif v11 == "DailyLimitReached" then
        buyMoreTitle = v7.dailyLimitTitle
        buyMoreDescription = v7.dailyLimitDescription
        buyRobux = v7.adjustLimit
        viewUsage = v7.notNow
        v14 = v10
        v15 = v12
        v16 = "adjust_limit"
        v17 = "not_now"
    elseif v11 == "InsufficientRobuxBalance" and v5 ~= nil then
        buyMoreTitle = v7.insufficientTitle
        buyMoreDescription = v7.insufficientDescription
        buyRobux = v7.modelBuyRobux
        viewUsage = v7.notNow
        v15 = v12
        v17 = "not_now"
    end

    local v18 = false

    if v11 ~= nil then
        v18 = not v6 and a1.onOpenCreatorCreditPage ~= nil
    end

    local v19 = if not FFlagBuildExperienceAdsAndRobuxTelemetry then
        nil
    else
        creatorCreditCardTelemetry.useCardEvents({
            telemetry = a1.telemetry,
            isCardVisible = v18,
            reason = v11,
            isPromptFailure = v8 ~= nil,
            namedTier = namedTier_3,
            requiredRobux = v5,
            primaryAction = v16,
            onPrimaryAction = v14,
            secondaryAction = v17,
            onSecondaryAction = v15,
        })

    return {
        showBuyMoreRobuxCard = v18,
        buyMoreRobuxCardTitle = buyMoreTitle,
        buyMoreRobuxCardDescription = buyMoreDescription,
        buyMoreRobuxCardPrimaryActionText = buyRobux,
        onBuyMoreRobuxCardPrimaryAction = if v19 == nil then v14 else v19.onPrimaryAction,
        buyMoreRobuxCardSecondaryActionText = viewUsage,
        onBuyMoreRobuxCardSecondaryAction = if v19 == nil then v15 else v19.onSecondaryAction,
    }
end