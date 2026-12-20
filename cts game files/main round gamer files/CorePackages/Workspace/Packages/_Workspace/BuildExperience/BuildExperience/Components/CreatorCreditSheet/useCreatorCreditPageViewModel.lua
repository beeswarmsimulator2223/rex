-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.CreatorCreditSheet.useCreatorCreditPageViewModel
-- Decompile time: 27.01 ms

local HttpService = game:GetService("HttpService")
local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local DataHydration = require(Parent.DataHydration)
local CreatorCredit = require(Parent.DataHydration.CreatorCredit)
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)
local CreatorCreditConfig = require(BuildExperience.CreatorCreditConfig)

require(script.Parent.CreatorCreditPageView)
require(script.Parent.DailyLimitBottomSheet)

local getHoursUntilReset = require(script.Parent.getHoursUntilReset)
local useOpenBuyRobuxWebView = require(script.Parent.useOpenBuyRobuxWebView)
local useRefreshCreatorCreditOnUnhide = require(script.Parent.useRefreshCreatorCreditOnUnhide)
local FFlagBuildExperienceModelPicker = require(BuildExperience.Flags.FFlagBuildExperienceModelPicker)
local FFlagBuildExperienceAdsAndRobuxTelemetry = require(BuildExperience.Flags.FFlagBuildExperienceAdsAndRobuxTelemetry)
local GetBuildCreatorCreditRefreshStore = require(BuildExperience.Stores.GetBuildCreatorCreditRefreshStore)
local sendBuildExperienceEvent = require(BuildExperience.Telemetry.sendBuildExperienceEvent)
local DataStatus = DataHydration.DataStatus

local function getIsInExperience() -- Line: 28
    if game.GameId == 0 then
        return "false"
    end

    return "true"
end

local function addSaveFailureParameters(a1, a2) -- Line: 32; types: a1: table
    local v1 = if type(a2) ~= "table" then nil else a2
    local v2 = if v1 == nil then nil else tonumber(v1.responseCode)
    local response_2 = if v1 == nil then
        nil
    else
        if type(v1.response) ~= "table" then nil else v1.response
    local v3 = if response_2 == nil then nil else tonumber(response_2.statusCode)

    if v2 ~= nil then
        a1.errorCode = tostring(v2)
    end

    if v3 ~= nil then
        a1.httpStatus = tostring(v3)
    end
end

local function getLimitParameters(a1, a2, a3)
    -- Line: 47
    -- upvalues: addSaveFailureParameters (val)
    -- types: a1: number?
    local v1 = {
        isInExperience = if game.GameId ~= 0 then "true" else "false",
        limitType = if a1 == nil then "none" else "custom",
        previousLimitType = if not a2.dailyLimitSet then "none" else "custom",
    }

    if a1 ~= nil then
        v1.dailyLimit = tostring(a1)
    end

    if a2.dailyLimitSet then
        v1.previousDailyLimit = tostring(a2.dailyLimit)
    end

    addSaveFailureParameters(v1, a3)

    return v1
end

local function getToggleParameters(a1, a2) -- Line: 67; upvalues: addSaveFailureParameters (val); types: a1: boolean
    local v1 = {
        isInExperience = if game.GameId ~= 0 then "true" else "false",
        enabled = if not a1 then "false" else "true",
    }
    addSaveFailureParameters(v1, a2)

    return v1
end

return function()
    -- Line: 81
    -- upvalues: CreatorCredit (val), React (val), SignalsReact (val), DataStatus (val)
    -- upvalues: FFlagBuildExperienceAdsAndRobuxTelemetry (val), sendBuildExperienceEvent (val)
    -- upvalues: addSaveFailureParameters (val), getLimitParameters (val), FFlagBuildExperienceModelPicker (val)
    -- upvalues: GetBuildCreatorCreditRefreshStore (val), useOpenBuyRobuxWebView (val), HttpService (val)
    -- upvalues: useRefreshCreatorCreditOnUnhide (val), getHoursUntilReset (val), CreatorCreditConfig (val)
    local v1
    local u3 = CreatorCredit.getCreatorCreditStore(false)
    local v2 = {u3}
    local v3 = React.useMemo(
        function() -- Line: 84; upvalues: u3 (val)
            return u3.getQuotaSummary()
        end,
        v2
    )
    local v4 = {u3}
    local v5 = React.useMemo(
        function() -- Line: 87; upvalues: u3 (val)
            return u3.getDailyLimit()
        end,
        v4
    )
    v2 = SignalsReact.useSignalState(v3.data)
    v4 = SignalsReact.useSignalState(v5.data)
    local v6 = SignalsReact.useSignalState(v5.status)
    local limitSettings = v4

    if not limitSettings then
        limitSettings = if not v2 then nil else v2.limitSettings
    end

    local robuxBalance = if not v2 then 0 else v2.robuxBalance
    local robuxSpentToday = if not v2 then 0 else v2.robuxSpentToday
    local additionalUsageEnabled = if not limitSettings then false else limitSettings.additionalUsageEnabled
    local dailyLimit = if not limitSettings then
        nil
    else
        if not limitSettings.dailyLimitSet then nil else limitSettings.dailyLimit
    local v7 = limitSettings ~= nil
    local u68 = false

    if v6 == DataStatus.Ready then
        u68 = v4 ~= nil
    end

    local v8, u73 = React.useState(false)
    local u77, u78 = React.useState(false)
    local v9, u83 = React.useState(false)
    local u87 = React.useRef(0)
    local u92 = React.useCallback(
        function() -- Line: 106; upvalues: u87 (val), u78 (val), u83 (val)
            u87.current = u87.current + 1
            u78(true)
            u83(false)

            return u87.current
        end,
        {}
    )
    local u97 = React.useCallback(
        function(a1, a2) -- Line: 112; upvalues: u87 (val), u78 (val), u83 (val); types: a1: number, a2: boolean
            if u87.current ~= a1 then
                return
            end

            u78(false)
            u83(a2)
        end,
        {}
    )
    local v10 = {u92, u3, u97, u77, limitSettings, u68}
    local v11 = React.useCallback(
        function(a1)
            -- Line: 120
            -- upvalues: u68 (val), u77 (val), limitSettings (val), FFlagBuildExperienceAdsAndRobuxTelemetry (upval)
            -- upvalues: sendBuildExperienceEvent (upval), u92 (val), u3 (val), u97 (val)
            -- upvalues: addSaveFailureParameters (upval)
            -- types: a1: boolean
            if u68 and not u77 and limitSettings ~= nil then
                if FFlagBuildExperienceAdsAndRobuxTelemetry then
                    sendBuildExperienceEvent(
                        "CREATOR_CREDIT_ADDITIONAL_USAGE_TOGGLE",
                        {},
                        {
                            isInExperience = if game.GameId ~= 0 then "true" else "false",
                            enabled = if not a1 then "false" else "true",
                        }
                    )
                end

                local u28 = u92()
                ;((u3.setDailyLimit({
                    additionalUsageEnabled = a1,
                    dailyLimitSet = limitSettings.dailyLimitSet,
                    dailyLimit = limitSettings.dailyLimit,
                })):andThen(function()
                    -- Line: 134
                    -- upvalues: FFlagBuildExperienceAdsAndRobuxTelemetry (upval), sendBuildExperienceEvent (upval)
                    -- upvalues: a1 (val), u97 (upval), u28 (val)
                    if FFlagBuildExperienceAdsAndRobuxTelemetry then
                        sendBuildExperienceEvent(
                            "CREATOR_CREDIT_ADDITIONAL_USAGE_TOGGLE_SUCCESS",
                            {},
                            {
                                isInExperience = if game.GameId ~= 0 then "true" else "false",
                                enabled = if not a1 then "false" else "true",
                            }
                        )
                    end

                    u97(u28, false)
                end)):catch(function(a1_2)
                    -- Line: 144
                    -- upvalues: FFlagBuildExperienceAdsAndRobuxTelemetry (upval), sendBuildExperienceEvent (upval)
                    -- upvalues: a1 (val), addSaveFailureParameters (upval), u97 (upval), u28 (val)
                    if FFlagBuildExperienceAdsAndRobuxTelemetry then
                        local v1 = sendBuildExperienceEvent
                        local v2 = {
                            isInExperience = if game.GameId ~= 0 then "true" else "false",
                            enabled = if not a1 then "false" else "true",
                        }

                        addSaveFailureParameters(v2, a1_2)

                        v1(
                            "CREATOR_CREDIT_ADDITIONAL_USAGE_TOGGLE_FAILURE",
                            {},
                            v2
                        )
                    end

                    u97(u28, true)
                end)
            end
        end,
        v10
    )
    local v12 = {u77, u68, if not FFlagBuildExperienceAdsAndRobuxTelemetry then nil else dailyLimit}
    local v13 = React.useCallback(
        function()
            -- Line: 156
            -- upvalues: u68 (val), u77 (val), FFlagBuildExperienceAdsAndRobuxTelemetry (upval)
            -- upvalues: sendBuildExperienceEvent (upval), dailyLimit (val), u83 (val), u73 (val)
            if u68 and not u77 then
                if FFlagBuildExperienceAdsAndRobuxTelemetry then
                    sendBuildExperienceEvent(
                        "CREATOR_CREDIT_LIMIT_SHEET_OPEN",
                        {},
                        {
                            isInExperience = if game.GameId ~= 0 then "true" else "false",
                            mode = if dailyLimit == nil then "set" else "manage",
                        }
                    )
                end

                u83(false)
                u73(true)
            end
        end,
        v12
    )
    local v14 = {u92, u3, u97, u77, limitSettings, u68}
    v10 = React.useCallback(
        function(a1)
            -- Line: 175
            -- upvalues: u68 (val), u77 (val), limitSettings (val), u92 (val), u3 (val)
            -- upvalues: FFlagBuildExperienceAdsAndRobuxTelemetry (upval), sendBuildExperienceEvent (upval)
            -- upvalues: getLimitParameters (upval), u87 (val), u97 (val), u73 (val)
            -- types: a1: number?
            if u68 and not u77 and limitSettings ~= nil then
                local u4 = limitSettings
                local u6 = u92()
                local setDailyLimit = u3.setDailyLimit

                ;((setDailyLimit({
                    additionalUsageEnabled = limitSettings.additionalUsageEnabled,
                    dailyLimitSet = a1 ~= nil,
                    dailyLimit = a1 or 0,
                })):andThen(function()
                    -- Line: 187
                    -- upvalues: FFlagBuildExperienceAdsAndRobuxTelemetry (upval), sendBuildExperienceEvent (upval)
                    -- upvalues: getLimitParameters (upval), a1 (val), u4 (val), u87 (upval), u6 (val), u97 (upval)
                    -- upvalues: u73 (upval)
                    if FFlagBuildExperienceAdsAndRobuxTelemetry then
                        sendBuildExperienceEvent(
                            "CREATOR_CREDIT_LIMIT_SAVE_SUCCESS",
                            {},
                            (getLimitParameters(a1, u4))
                        )
                    end

                    if u87.current == u6 then
                        u97(u6, false)
                        u73(false)
                    end
                end)):catch(function(a1_2)
                    -- Line: 200
                    -- upvalues: FFlagBuildExperienceAdsAndRobuxTelemetry (upval), sendBuildExperienceEvent (upval)
                    -- upvalues: getLimitParameters (upval), a1 (val), u4 (val), u97 (upval), u6 (val)
                    if FFlagBuildExperienceAdsAndRobuxTelemetry then
                        sendBuildExperienceEvent(
                            "CREATOR_CREDIT_LIMIT_SAVE_FAILURE",
                            {},
                            (getLimitParameters(a1, u4, a1_2))
                        )
                    end

                    u97(u6, true)
                end)
            end
        end,
        v14
    )
    local v15 = {if not FFlagBuildExperienceAdsAndRobuxTelemetry then nil else u77}
    v12 = React.useCallback(
        function()
            -- Line: 211
            -- upvalues: FFlagBuildExperienceAdsAndRobuxTelemetry (upval), u77 (val), sendBuildExperienceEvent (upval)
            -- upvalues: u73 (val)
            if FFlagBuildExperienceAdsAndRobuxTelemetry and not u77 then
                sendBuildExperienceEvent(
                    "CREATOR_CREDIT_LIMIT_SHEET_CANCEL",
                    {},
                    {isInExperience = if game.GameId ~= 0 then "true" else "false"}
                )
            end

            u73(false)
        end,
        v15
    )
    local v16 = {u3}
    v14 = React.useCallback(
        function()
            -- Line: 217
            -- upvalues: FFlagBuildExperienceModelPicker (upval), GetBuildCreatorCreditRefreshStore (upval), u3 (val)
            if FFlagBuildExperienceModelPicker then
                GetBuildCreatorCreditRefreshStore(false).refresh()
                return
            end

            u3.refreshQuotaSummary():catch(function() -- Line: 222
            end)
        end,
        v16
    )
    local u179 = useOpenBuyRobuxWebView(v14)

    if not FFlagBuildExperienceAdsAndRobuxTelemetry then
        v16 = nil
    else
        v1 = {u179}
        v16 = React.useCallback(
            function() -- Line: 226; upvalues: HttpService (upval), sendBuildExperienceEvent (upval), u179 (val)
                local v1 = HttpService:GenerateGUID(false)
                sendBuildExperienceEvent(
                    "BUY_ROBUX_CLICK",
                    {},
                    {
                        context = "creator_credit_page",
                        isInExperience = if game.GameId ~= 0 then "true" else "false",
                        buyRobuxAttemptId = v1,
                    }
                )

                u179({context = "creator_credit_page", id = v1})
            end,
            v1
        )
    end

    if not FFlagBuildExperienceModelPicker then
        useRefreshCreatorCreditOnUnhide(v14)
    else
        React.useEffect(
            function() -- Line: 237; upvalues: GetBuildCreatorCreditRefreshStore (upval)
                return GetBuildCreatorCreditRefreshStore(false).acquire()
            end,
            {}
        )
    end

    local v17 = {}
    v1 = {}
    v1.dailyPctUsed = if not v2 then 0 else v2.freeTrialPctUsed
    v1.resetHours = if not v2 then nil else getHoursUntilReset(v2.nextResetEligibleTime)
    v1.resetPeriod = if not v2 then nil else v2.freeTrialResetPeriod
    v1.additionalEnabled = additionalUsageEnabled
    v1.dailyLimit = dailyLimit
    v1.hasLimitConfigured = v7
    v1.additionalUsed = robuxSpentToday
    v1.robuxAvailable = robuxBalance
    v1.settingsDisabled = not u68 or u77
    v1.settingsError = v9 or v6 == DataStatus.Failed
    local v18 = false

    if v2 ~= nil then
        v18 = false

        if v2.freeTrialRemaining <= 0 then
            v18 = v2.robuxBalance < CreatorCreditConfig.FIntMinimumUsableRobuxBalance
        end
    end

    v1.showBuyRobux = v18
    v1.onToggleAdditional = v11
    v1.onOpenLimitSheet = v13
    v1.onOpenBuyRobux = if not FFlagBuildExperienceAdsAndRobuxTelemetry then
        u179
    else
        if v16 == nil then u179 else v16
    v17.pageProps = v1
    v17.limitSheetProps = {
        isOpen = v8,
        initialValue = dailyLimit,
        initialIsNoLimit = v7 and dailyLimit == nil,
        additionalUsed = robuxSpentToday,
        isSaving = u77,
        saveError = v9,
        onConfirm = v10,
        onCancel = v12,
    }

    return v17
end