-- Script path: game:GetService("CoreGui").RobloxGui.Modules.DevConsole.MiddleWare.DevConsoleAnalytics
-- Decompile time: 4.70 ms

local RbxAnalyticsService = game:GetService("RbxAnalyticsService")
local CorePackages = game:GetService("CorePackages")
local Dash = require(CorePackages.Packages.Dash)
local SetActiveTab = require(script.Parent.Parent.Actions.SetActiveTab)
local SetDevConsoleVisibility = require(script.Parent.Parent.Actions.SetDevConsoleVisibility)
local SetDevConsoleMinimized = require(script.Parent.Parent.Actions.SetDevConsoleMinimized)
local u40 = game:DefineFastInt("ReportDevConsoleTabEventsThrottleHundredthsPercent", 0)

function ReportDevConsoleOpenClose(a1, a2)
    -- Line: 23
    -- upvalues: SetDevConsoleVisibility (val), RbxAnalyticsService (val)
    if a2.type == SetDevConsoleVisibility.name then
        local isVisible = (a1:getState()).DisplayOptions.isVisible
        local visibleStartTime = (a1:getState()).DisplayOptions.visibleStartTime

        if a2.isVisible ~= isVisible then
            if a2.isVisible then
                RbxAnalyticsService:ReportCounter("DevConsoleStartVisible", 1)
                return
            end

            RbxAnalyticsService:ReportStats("DevConsoleSessionTime", tick() - visibleStartTime)
        end
    end
end

function getTabAnalyticsKeyName(a1, a2) -- Line: 39
    if a2 ~= nil then
        return string.format("%s_%s", a1, if not a2 then "Server" else "Client")
    end

    return string.format("%s", a1)
end

function dispatchTabAnalytics(a1) -- Line: 47; upvalues: Dash (val), RbxAnalyticsService (val), u40 (val)
    RbxAnalyticsService:ReportInfluxSeries(
        "devConsoleMetric",
        Dash.join(
            {calledFrom = "devConsoleTabChange", placeId = game.PlaceId},
            a1
        ),
        u40
    )
end

function ReportTabChange(a1, a2)
    -- Line: 59
    -- upvalues: SetActiveTab (val), SetDevConsoleVisibility (val), SetDevConsoleMinimized (val)
    if a2.type == SetActiveTab.name then
        local v1
        local MainView = a1:getState().MainView
        local newTabIndex = a2.newTabIndex
        local isClientView = a2.isClientView

        if newTabIndex ~= MainView.currTabIndex then
            v1 = {
                initTab = getTabAnalyticsKeyName(MainView.currTabIndex, MainView.isClientView),
                endTab = getTabAnalyticsKeyName(newTabIndex, isClientView),
            }
            dispatchTabAnalytics(v1)

            return
        end

        if isClientView ~= nil and isClientView ~= MainView.isClientView then
            v1 = {
                initTab = getTabAnalyticsKeyName(MainView.currTabIndex, MainView.isClientView),
                endTab = getTabAnalyticsKeyName(newTabIndex, isClientView),
            }
            dispatchTabAnalytics(v1)

            return
        end

        return
    end

    if a2.type ~= SetDevConsoleVisibility.name then
        if a2.type == SetDevConsoleMinimized.name then
            local MainView_3 = a1:getState().MainView
            local v2 = if not a2.isMinimized then
                {
                    initTab = "Minimized",
                    endTab = getTabAnalyticsKeyName(MainView_3.currTabIndex, MainView_3.isClientView),
                }
            else
                {
                    endTab = "Minimized",
                    initTab = getTabAnalyticsKeyName(MainView_3.currTabIndex, MainView_3.isClientView),
                }

            dispatchTabAnalytics(v2)
        end

        return
    end

    local MainView_2 = a1:getState().MainView
    local DisplayOptions = (a1:getState()).DisplayOptions
    local v3 = if a2.isVisible then
        {
            initTab = "StartVisible",
            endTab = getTabAnalyticsKeyName(MainView_2.currTabIndex, MainView_2.isClientView),
        }
    else
        if not DisplayOptions.isMinimized then
            {
                endTab = "EndVisible",
                initTab = getTabAnalyticsKeyName(MainView_2.currTabIndex, MainView_2.isClientView),
            }
        else
            {initTab = "Minimized", endTab = "EndVisible"}

    dispatchTabAnalytics(v3)
end

return function(a1, a2) -- Line: 117
    return function(a1_2) -- Line: 118; upvalues: a2 (val), a1 (val)
        ReportTabChange(a2, a1_2)
        ReportDevConsoleOpenClose(a2, a1_2)
        a1(a1_2)
    end
end