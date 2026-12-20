-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Impressions.Impressions.FrameBoundsImpressionsTracker
-- Decompile time: 3.15 ms

local Parent = script:FindFirstAncestor("Impressions").Parent
local React = require(Parent.React)
local ImpressionsTracker = require(script.Parent.ImpressionsTracker)
local ImpressionsTrackerWithoutNavigation = require(script.Parent.ImpressionsTrackerWithoutNavigation)
local useNavigation = require(Parent.Navigation).useNavigation
local useViewportBounds = require(Parent.ViewportUtils).useViewportBounds
local SharedFlags = require(Parent.SharedFlags)
local SignalsReact = require(Parent.SignalsReact)
local GetShortcutBarStatusStore = (require(Parent.AppShortcutBarStore)).GetShortcutBarStatusStore
local FFlagLuaAppUseScreenFillBoundsForFrameBoundsImpressions = SharedFlags.FFlagLuaAppUseScreenFillBoundsForFrameBoundsImpressions
local FFlagLuaAppRespectClipAncestorImpressions = SharedFlags.FFlagLuaAppRespectClipAncestorImpressions
local FFlagUnifyShortcutBarFixImpressions = SharedFlags.FFlagUnifyShortcutBarFixImpressions
local FFlagOptionalNavigation = SharedFlags.FFlagOptionalNavigation
local FFlagLuaAppSduiGameDwell = SharedFlags.FFlagLuaAppSduiGameDwell

return function(a1)
    -- Line: 35
    -- upvalues: FFlagOptionalNavigation (val), useNavigation (val), FFlagUnifyShortcutBarFixImpressions (val)
    -- upvalues: SignalsReact (val), GetShortcutBarStatusStore (val)
    -- upvalues: FFlagLuaAppUseScreenFillBoundsForFrameBoundsImpressions (val), useViewportBounds (val)
    -- upvalues: FFlagLuaAppRespectClipAncestorImpressions (val), FFlagLuaAppSduiGameDwell (val), React (val)
    -- upvalues: ImpressionsTrackerWithoutNavigation (val), ImpressionsTracker (val)
    -- types: a1: table
    local v1, v2, v3
    local v4 = if not FFlagOptionalNavigation then nil else useNavigation()
    local v5 = if not FFlagUnifyShortcutBarFixImpressions then
        nil
    else
        SignalsReact.useSignalState(GetShortcutBarStatusStore(false).getShortcutBarReservedHeight)
    local v6 = nil

    if not FFlagLuaAppUseScreenFillBoundsForFrameBoundsImpressions then
        v3 = if not FFlagUnifyShortcutBarFixImpressions then nil else v5
        v1 = useViewportBounds(a1.parentRef, nil, if not FFlagLuaAppRespectClipAncestorImpressions then nil else a1.respectClipAncestors, v3)
    else
        local v7
        v3 = if not FFlagUnifyShortcutBarFixImpressions then nil else v5
        v2, v7 = useViewportBounds(a1.parentRef, nil, if not FFlagLuaAppRespectClipAncestorImpressions then nil else a1.respectClipAncestors, v3)
        v1 = v2
        v6 = v7
    end

    v2 = {
        pageContext = a1.pageContext,
        parentRef = a1.parentRef,
        impressionsTag = a1.impressionsTag,
        scrollViewPositionChangedSignal = a1.scrollViewPositionChangedSignal,
        sendImpressions = a1.sendImpressions,
        dataUpdatedTimestamp = a1.dataUpdatedTimestamp,
        viewPortBounds = v1,
        viewPortFillBounds = if not FFlagLuaAppUseScreenFillBoundsForFrameBoundsImpressions then nil else v6,
    }

    if FFlagLuaAppSduiGameDwell then
        v2.visibilityObserver = a1.visibilityObserver
    end

    if FFlagOptionalNavigation and v4 == nil then
        v2.pageContext = nil
        return React.createElement(ImpressionsTrackerWithoutNavigation, v2)
    end

    return React.createElement(ImpressionsTracker, v2)
end