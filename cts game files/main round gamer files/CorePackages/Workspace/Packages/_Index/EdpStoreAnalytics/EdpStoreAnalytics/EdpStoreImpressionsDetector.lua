-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.EdpStoreAnalytics.EdpStoreAnalytics.EdpStoreImpressionsDetector
-- Decompile time: 2.06 ms

local EdpStoreAnalytics = script:FindFirstAncestor("EdpStoreAnalytics")
local Parent = EdpStoreAnalytics.Parent
local React = require(Parent.React)
local AppCommonLib = require(Parent.AppCommonLib)
local Constants = require(EdpStoreAnalytics.Constants)
local EdpStoreAnalyticsLogger = require(EdpStoreAnalytics.EdpStoreAnalyticsLogger)
local Signal = AppCommonLib.Signal
local ScreenSizeImpressionsDetector = (require(Parent.Impressions)).ScreenSizeImpressionsDetector

return function(a1)
    -- Line: 21
    -- upvalues: React (val), Signal (val), Constants (val), EdpStoreAnalyticsLogger (val)
    -- upvalues: ScreenSizeImpressionsDetector (val)
    -- types: a1: table
    local u6 = React.useRef(Signal.new())
    local u10 = React.useRef(false)
    local useEffect = React.useEffect
    local v1 = {a1.scrollViewPositionChangedSignal}

    useEffect(
        function() -- Line: 25; upvalues: a1 (val), u6 (val)
            if a1.scrollViewPositionChangedSignal.current then
                a1.scrollViewPositionChangedSignal.current:connect(function() -- Line: 27; upvalues: u6 (upval)
                    u6.current:fire()
                end)
            end
        end,
        v1
    )

    return React.createElement(
        ScreenSizeImpressionsDetector,
        {
            parentRef = a1.parentRef,
            onRequestImpressionsSignal = u6.current,
            onImpressionsDetected = React.useCallback(
                function(a1_2)
                    -- Line: 33
                    -- upvalues: u10 (val), a1 (val), Constants (upval), EdpStoreAnalyticsLogger (upval)
                    -- types: a1_2: table
                    if #a1_2 ~= 0 and not u10.current then
                        if a1.parameters == nil then
                            return
                        end

                        u10.current = true
                        local v1 = a1_2[1]
                        local v2 = {
                            universeId = tonumber(a1.parameters.universeId),
                            productType = a1.parameters.productType,
                            actionType = Constants.StoreEnums.ActionType.Impression,
                            locationType = a1.parameters.locationType,
                            layoutOrder = tonumber(v1),
                        }

                        EdpStoreAnalyticsLogger.logImpression(v2)
                        EdpStoreAnalyticsLogger.logExperienceStoreExposure()
                    end
                end,
                {a1.parameters}
            ),
            impressionsTag = a1.impressionsTag,
        }
    )
end