-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiSharedUtilities.SduiSharedUtilities.SduiFeedImpressionsDetector
-- Decompile time: 7.68 ms

local Parent = script:FindFirstAncestor("SduiSharedUtilities").Parent
local React = require(Parent.React)

require(Parent.AppCommonLib)

local PageContext = require(Parent.AppPageShell).PageContext
local FFlagSduiPageListContent = require(Parent.SharedFlags).FFlagSduiPageListContent
local ScreenSizeImpressionsTracker = (require(Parent.Impressions)).ScreenSizeImpressionsTracker
local SduiCoreSystem = require(Parent.SduiCoreSystem)
local findAnalyticsField = SduiCoreSystem.findAnalyticsField
local SduiBuilder = SduiCoreSystem.SduiBuilder
local SduiErrorType = SduiCoreSystem.SduiErrors.SduiErrorType
local sendSduiFeedImpressions = (require(Parent.UnifiedLogging)).sendSduiFeedImpressions

return function(a1)
    -- Line: 31
    -- upvalues: React (val), SduiErrorType (val), findAnalyticsField (val), SduiBuilder (val)
    -- upvalues: sendSduiFeedImpressions (val), FFlagSduiPageListContent (val), PageContext (val)
    -- upvalues: ScreenSizeImpressionsTracker (val)
    -- types: a1: table
    local u4 = React.useRef(a1.feedItems)
    u4.current = a1.feedItems
    local sduiContext = a1.sduiContext
    local v1 = {sduiContext}
    local v2 = React.useCallback(
        function(a1)
            -- Line: 39
            -- upvalues: u4 (val), sduiContext (val), SduiErrorType (upval), findAnalyticsField (upval)
            -- upvalues: SduiBuilder (upval), sendSduiFeedImpressions (upval)
            -- types: a1: table
            if a1 and #a1 ~= 0 then
                local v1, v2
                local current = u4.current
                local v3 = {}
                local v4 = {}
                local v5 = {}
                local v6 = nil
                local v7 = nil

                for i, j in a1, v6, v7 do
                    if not (j <= 0) then
                        v1 = current and current[j]

                        if v1 ~= nil then
                            v2 = findAnalyticsField("collectionId", v1.analyticsData)
                            table.insert(v3, j)
                            table.insert(v4, if v2 == nil then "" else tostring(v2))
                            table.insert(v5, (tostring(findAnalyticsField("componentType", v1.analyticsData) or SduiBuilder.getComponentType(v1, sduiContext) or "unknown")))
                        else
                            sduiContext.dependencies.logger.reportError(
                                SduiErrorType.FailedToLogFeedImpressions,
                                {
                                    name = "SduiFeedImpressionsDetector",
                                    message = ("feed item index %* detected with no matching componentConfig"):format(j),
                                },
                                sduiContext.appPage
                            )
                        end
                    end
                end

                if #v3 > 0 then
                    sendSduiFeedImpressions(v3, v4, v5, sduiContext.appPage)
                end
            end
        end,
        v1
    )
    local parentRef = a1.parentRef
    local scrollViewPositionChangedSignal = a1.scrollViewPositionChangedSignal

    if FFlagSduiPageListContent then
        local v3 = React.useContext(PageContext)
        parentRef = parentRef or v3.verticalScrollingFrameRef
        scrollViewPositionChangedSignal = scrollViewPositionChangedSignal
            or v3.scrollViewPositionChangedSignal
    end

    local createElement = React.createElement
    local v4 = {}
    local routeName = sduiContext.routeName or sduiContext.appPage
    v4.pageContext = routeName
    v4.parentRef = parentRef
    v4.impressionsTag = a1.impressionsTag
    v4.scrollViewPositionChangedSignal = scrollViewPositionChangedSignal
    v4.sendImpressions = v2
    v4.dataUpdatedTimestamp = sduiContext.dataUpdatedTimestamp

    return createElement(ScreenSizeImpressionsTracker, v4)
end