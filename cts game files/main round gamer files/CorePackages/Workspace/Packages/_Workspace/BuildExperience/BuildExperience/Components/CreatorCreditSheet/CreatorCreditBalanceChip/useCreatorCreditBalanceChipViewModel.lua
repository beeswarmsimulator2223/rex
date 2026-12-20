-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.CreatorCreditSheet.CreatorCreditBalanceChip.useCreatorCreditBalanceChipViewModel
-- Decompile time: 8.28 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local HttpService = game:GetService("HttpService")
local LocalizationService = game:GetService("LocalizationService")
local CreatorCredit = require(Parent.DataHydration.CreatorCredit)
local NumberLocalization = require(Parent.Localization).NumberLocalization
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)

require(script.Parent.CreatorCreditBalanceChipView)

local useOpenBuyRobuxWebView = require(script.Parent.Parent.useOpenBuyRobuxWebView)
local FFlagBuildExperienceModelPicker = require(BuildExperience.Flags.FFlagBuildExperienceModelPicker)
local FFlagBuildExperienceAdsAndRobuxTelemetry = require(BuildExperience.Flags.FFlagBuildExperienceAdsAndRobuxTelemetry)
local GetBuildCreatorCreditRefreshStore = require(BuildExperience.Stores.GetBuildCreatorCreditRefreshStore)
local sendBuildExperienceEvent = require(BuildExperience.Telemetry.sendBuildExperienceEvent)

local function formatBalance(a1)
    -- Line: 22
    -- upvalues: NumberLocalization (val), LocalizationService (val)
    -- types: a1: number
    return NumberLocalization.localize(string.format("%.0f", (math.floor(a1))), LocalizationService.RobloxLocaleId)
end

return function()
    -- Line: 26
    -- upvalues: CreatorCredit (val), React (val), SignalsReact (val), FFlagBuildExperienceModelPicker (val)
    -- upvalues: GetBuildCreatorCreditRefreshStore (val), useOpenBuyRobuxWebView (val)
    -- upvalues: FFlagBuildExperienceAdsAndRobuxTelemetry (val), HttpService (val), sendBuildExperienceEvent (val)
    -- upvalues: NumberLocalization (val), LocalizationService (val)
    local u3 = CreatorCredit.getCreatorCreditStore(false)
    local v1 = {u3}
    local v2 = SignalsReact.useSignalState(
        (React.useMemo(
            function() -- Line: 28; upvalues: u3 (val)
                return u3.getQuotaSummary()
            end,
            v1
        )).data
    )
    local v3 = {u3}
    local u22 = useOpenBuyRobuxWebView(
        (React.useCallback(
            function()
                -- Line: 32
                -- upvalues: FFlagBuildExperienceModelPicker (upval), GetBuildCreatorCreditRefreshStore (upval)
                -- upvalues: u3 (val)
                if FFlagBuildExperienceModelPicker then
                    GetBuildCreatorCreditRefreshStore(false).refresh()
                    return
                end

                u3.refreshQuotaSummary():catch(function() -- Line: 37
                end)
            end,
            v3
        ))
    )

    if not FFlagBuildExperienceAdsAndRobuxTelemetry then
        v3 = nil
    else
        local v4 = {u22}
        v3 = React.useCallback(
            function() -- Line: 41; upvalues: HttpService (upval), sendBuildExperienceEvent (upval), u22 (val)
                local v1 = HttpService:GenerateGUID(false)
                sendBuildExperienceEvent(
                    "BUY_ROBUX_CLICK",
                    {},
                    {
                        context = "creator_credit_balance_chip",
                        isInExperience = if game.GameId ~= 0 then "true" else "false",
                        buyRobuxAttemptId = v1,
                    }
                )

                u22({context = "creator_credit_balance_chip", id = v1})
            end,
            v4
        )
    end

    return {
        balanceText = if v2 == nil then
            nil
        else
            NumberLocalization.localize(string.format("%.0f", (math.floor(v2.robuxBalance))), LocalizationService.RobloxLocaleId),
        onActivated = if not FFlagBuildExperienceAdsAndRobuxTelemetry then u22 else if v3 == nil then u22 else v3,
    }
end