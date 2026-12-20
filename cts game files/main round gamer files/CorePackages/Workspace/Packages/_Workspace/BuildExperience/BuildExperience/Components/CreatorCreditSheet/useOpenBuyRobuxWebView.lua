-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.CreatorCreditSheet.useOpenBuyRobuxWebView
-- Decompile time: 17.16 ms

local AppLifecycleObserverService = game:GetService("AppLifecycleObserverService")
local ContentProvider = game:GetService("ContentProvider")
local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local CreatorCredit = require(Parent.DataHydration.CreatorCredit)
local React = require(Parent.React)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local WebViewUtils = require(Parent.WebViewUtils)
local openWebViewSession = WebViewUtils.openWebViewSession
local useOpenWebView = WebViewUtils.useOpenWebView
local LocalizationStrings = require(BuildExperience.LocalizationStrings)
local FFlagAppNavMyStatsTab = require(Parent.SharedFlags).FFlagAppNavMyStatsTab
local FFlagBuildExperienceAdsAndRobuxTelemetry = require(BuildExperience.Flags.FFlagBuildExperienceAdsAndRobuxTelemetry)
local sendBuildExperienceEvent = require(BuildExperience.Telemetry.sendBuildExperienceEvent)

local function getPurchaseRobuxContext(a1) -- Line: 41; types: a1: table?
    if a1 == nil then
        return "build-uapp"
    end

    return (("build-uapp-%*"):format((string.gsub(string.lower(a1.context), "[^%w]+", "-"))))
end

local function getPurchaseRobuxUrl(a1)
    -- Line: 49
    -- upvalues: ContentProvider (val), FFlagBuildExperienceAdsAndRobuxTelemetry (val)
    -- types: a1: table?
    return (("%*upgrades/robux?ctx=%*"):format(string.gsub(string.gsub(ContentProvider.BaseUrl:lower(), "/m.", "/www."), "http:", "https:"), if not FFlagBuildExperienceAdsAndRobuxTelemetry then "build-uapp" else if a1 ~= nil then ("build-uapp-%*"):format((string.gsub(string.lower(a1.context), "[^%w]+", "-"))) else "build-uapp"))
end

local function getCachedRobuxBalance() -- Line: 56; upvalues: CreatorCredit (val)
    local v1 = CreatorCredit.getCreatorCreditStore(false).getQuotaSummarySignals().data(false)

    if v1 ~= nil then
        return v1.robuxBalance
    end

    return nil
end

local function reportBuyRobuxReturn(a1)
    -- Line: 63
    -- upvalues: CreatorCredit (val), sendBuildExperienceEvent (val)
    -- types: a1: table
    local u1 = {buyRobuxAttemptId = a1.attempt.id, context = a1.attempt.context}
    u1.isInExperience = if game.GameId ~= 0 then "true" else "false"
    u1.durationMs = tostring((math.max(0, (DateTime.now()).UnixTimestampMillis - a1.openedAtMillis)))
    local balanceBefore = a1.balanceBefore

    if balanceBefore ~= nil then
        u1.balanceBefore = tostring(balanceBefore)
    end

    local granularity = a1.attempt.granularity

    if not granularity then
        granularity = {}
    end

    ;((CreatorCredit.getCreatorCreditStore(false)).refreshQuotaSummary()):andThen(
        function(a1)
            -- Line: 77
            -- upvalues: u1 (val), balanceBefore (val), sendBuildExperienceEvent (upval), granularity (val)
            local robuxBalance = if a1 == nil then nil else a1.robuxBalance

            if robuxBalance ~= nil then
                u1.balanceAfter = tostring(robuxBalance)

                if balanceBefore ~= nil then
                    u1.purchaseDetected = if not (balanceBefore < robuxBalance) then "false" else "true"
                end
            else
                u1.refreshFailed = "true"
            end

            sendBuildExperienceEvent("BUY_ROBUX_RETURN", granularity, u1)
        end,
        function() -- Line: 88; upvalues: u1 (val), sendBuildExperienceEvent (upval), granularity (val)
            u1.refreshFailed = "true"
            sendBuildExperienceEvent("BUY_ROBUX_RETURN", granularity, u1)
        end
    )
end

return function(a1, a2)
    -- Line: 94
    -- upvalues: useLocalization (val), LocalizationStrings (val), useOpenWebView (val), React (val)
    -- upvalues: FFlagBuildExperienceAdsAndRobuxTelemetry (val), reportBuyRobuxReturn (val), FFlagAppNavMyStatsTab (val)
    -- upvalues: AppLifecycleObserverService (val), getPurchaseRobuxUrl (val), CreatorCredit (val)
    -- upvalues: openWebViewSession (val)
    -- types: a1: function?, a2: table?
    local u46
    local title = useLocalization({title = LocalizationStrings.CREATOR_CREDIT_BUY_ROBUX_SHEET_TITLE}).title
    local u9 = useOpenWebView()
    local u13 = React.useRef(false)
    local u19 = if not FFlagBuildExperienceAdsAndRobuxTelemetry then nil else React.useRef(nil)
    local u25 = if not FFlagBuildExperienceAdsAndRobuxTelemetry then nil else React.useRef(nil)
    local v1 = {a1}
    local u35 = React.useCallback(
        function() -- Line: 110; upvalues: u13 (val), a1 (val)
            if not u13.current then
                return
            end

            u13.current = false

            if a1 then
                a1()
            end
        end,
        v1
    )

    if not FFlagBuildExperienceAdsAndRobuxTelemetry then
        u46 = nil
    else
        local v2 = {u35}
        u46 = React.useCallback(
            function()
                -- Line: 122
                -- upvalues: u25 (val), u19 (val), reportBuyRobuxReturn (upval), FFlagAppNavMyStatsTab (upval)
                -- upvalues: u35 (val)
                if u25 ~= nil then
                    u25.current = nil
                end

                local current = if u19 == nil then nil else u19.current

                if u19 ~= nil and current ~= nil then
                    u19.current = nil
                    reportBuyRobuxReturn(current)
                end

                if FFlagAppNavMyStatsTab then
                    u35()
                end
            end,
            v2
        )
    end

    local v3 = {a2, u35, a1}
    React.useEffect(
        function()
            -- Line: 137
            -- upvalues: a1 (val), a2 (val), AppLifecycleObserverService (upval), u35 (val), u13 (val)
            if a1 == nil then
                return function() -- Line: 139
                end
            end

            local u9 = (a2 or AppLifecycleObserverService).OnUnhide:Connect(u35)

            return function() -- Line: 143; upvalues: u13 (upval), u9 (val)
                u13.current = false
                u9:Disconnect()
            end
        end,
        v3
    )

    if FFlagBuildExperienceAdsAndRobuxTelemetry then
        React.useEffect(
            function() -- Line: 151; upvalues: u19 (val), u25 (val)
                return function() -- Line: 152; upvalues: u19 (upval), u25 (upval)
                    if u19 ~= nil then
                        u19.current = nil
                    end

                    if u25 ~= nil and u25.current ~= nil then
                        u25.current()

                        u25.current = nil
                    end
                end
            end,
            {}
        )
    end

    return React.useCallback(
        function(a1_2)
            -- Line: 164
            -- upvalues: u13 (val), a1 (val), getPurchaseRobuxUrl (upval), u19 (val), u25 (val), CreatorCredit (upval)
            -- upvalues: openWebViewSession (upval), title (val), u46 (val), u9 (val), u35 (val)
            -- types: a1_2: table?
            u13.current = a1 ~= nil
            local v1 = getPurchaseRobuxUrl(a1_2)

            if u19 ~= nil and u25 ~= nil then
                u19.current = nil

                if u25.current ~= nil then
                    u25.current()

                    u25.current = nil
                end

                if a1_2 ~= nil then
                    local v2 = {
                        attempt = a1_2,
                        openedAtMillis = DateTime.now().UnixTimestampMillis,
                    }
                    local v3 = CreatorCredit.getCreatorCreditStore(false).getQuotaSummarySignals().data(false)
                    v2.balanceBefore = if v3 == nil then nil else v3.robuxBalance
                    u19.current = v2
                    _, v2 = openWebViewSession(v1, title, u46)
                    u25.current = v2

                    return
                end
            end

            u9(v1, title, if a1 == nil then nil else u35)
        end,
        {u35, a1, u9, title, u46}
    )
end