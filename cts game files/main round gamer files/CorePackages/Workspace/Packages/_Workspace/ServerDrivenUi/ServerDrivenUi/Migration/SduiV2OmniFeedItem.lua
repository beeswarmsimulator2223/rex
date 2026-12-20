-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ServerDrivenUi.ServerDrivenUi.Migration.SduiV2OmniFeedItem
-- Decompile time: 3.49 ms

local ServerDrivenUi = script:FindFirstAncestor("ServerDrivenUi")
local Parent = ServerDrivenUi.Parent
local React = require(Parent.React)
local ArgCheck = require(Parent.ArgCheck)
local OmniFeedPropsKey = (require(Parent.DiscoveryTypes)).OmniFeedPropsKey
local SduiFeatureEntryPoint = (require(Parent.SduiSharedUtilities)).SduiFeatureEntryPoint
local FIntLuaAppDelayImpressionsMaxUpdates = require(Parent.SharedFlags).FIntLuaAppDelayImpressionsMaxUpdates
local SduiV2OmniFeedConstants = require(ServerDrivenUi.Migration.SduiV2OmniFeedConstants)

return React.memo(function(a1)
    -- Line: 29
    -- upvalues: OmniFeedPropsKey (val), ArgCheck (val), React (val), FIntLuaAppDelayImpressionsMaxUpdates (val)
    -- upvalues: SduiFeatureEntryPoint (val), SduiV2OmniFeedConstants (val)
    -- types: a1: table
    local u2 = a1[OmniFeedPropsKey]
    local appPage = u2.appPage

    ArgCheck.assert(appPage ~= nil, "appPage must exist")
    ArgCheck.assert(a1.sortIndex ~= nil, "sortIndex must exist")

    local assert_3 = ArgCheck.assert
    local v1 = false

    if a1.feedItemKey ~= nil then
        v1 = a1.feedItemKey ~= ""
    end

    assert_3(v1, "feedItemKey must exist for V2 SDUI omni feed item")

    return React.createElement(
        SduiFeatureEntryPoint,
        {
            shouldDisplayError = false,
            shouldDisplayLoading = false,
            appPage = appPage,
            configKey = SduiV2OmniFeedConstants.HomeConfigKey,
            identifier = a1.feedItemKey,
            additionalAnalyticsData = React.useMemo(
                function() -- Line: 39; upvalues: a1 (val)
                    return {collectionPosition = a1.sortIndex}
                end,
                {a1.sortIndex}
            ),
            extraLocalProps = React.useMemo(
                function() -- Line: 46; upvalues: u2 (val), FIntLuaAppDelayImpressionsMaxUpdates (upval), a1 (val)
                    return {
                        scrollViewPositionChangedSignal = u2.scrollViewPositionChangedSignal,
                        verticalScrollingFrameRef = u2.verticalScrollingFrameRef,
                        startRow = u2.feedItemStartRow,
                        numUpdatesToDelayImpressions = FIntLuaAppDelayImpressionsMaxUpdates,
                        selectionOrderBase = u2.selectionOrderBase,
                        videoPlaybackContext = u2.videoPlaybackContext,
                        index = a1.sortIndex,
                        collectionPosition = a1.sortIndex,
                    }
                end,
                {
                    u2.scrollViewPositionChangedSignal,
                    u2.verticalScrollingFrameRef,
                    u2.feedItemStartRow,
                    u2.selectionOrderBase,
                    u2.videoPlaybackContext,
                    a1.sortIndex,
                }
            ),
            appCompositionEnabledOverride = u2.appCompositionEnabled == true,
            LayoutOrder = a1.sortIndex,
        }
    )
end)