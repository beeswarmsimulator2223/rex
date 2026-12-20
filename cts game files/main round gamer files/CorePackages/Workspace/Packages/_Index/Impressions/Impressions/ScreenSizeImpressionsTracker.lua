-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Impressions.Impressions.ScreenSizeImpressionsTracker
-- Decompile time: 1.54 ms

local Parent = script:FindFirstAncestor("Impressions").Parent
local React = require(Parent.React)
local ImpressionsTracker = require(script.Parent.ImpressionsTracker)
local ImpressionsTrackerWithoutNavigation = require(script.Parent.ImpressionsTrackerWithoutNavigation)
local useNavigation = require(Parent.Navigation).useNavigation
local useViewportBounds = require(Parent.ViewportUtils).useViewportBounds
local SignalsReact = require(Parent.SignalsReact)
local GetShortcutBarStatusStore = require(Parent.AppShortcutBarStore).GetShortcutBarStatusStore
local SharedFlags = require(Parent.SharedFlags)
local FFlagUnifyShortcutBarFixImpressions = SharedFlags.FFlagUnifyShortcutBarFixImpressions
local FFlagOptionalNavigation = SharedFlags.FFlagOptionalNavigation
local FFlagLuaAppSduiGameDwell = SharedFlags.FFlagLuaAppSduiGameDwell

return function(a1)
    -- Line: 42
    -- upvalues: FFlagOptionalNavigation (val), useNavigation (val), FFlagUnifyShortcutBarFixImpressions (val)
    -- upvalues: SignalsReact (val), GetShortcutBarStatusStore (val), useViewportBounds (val)
    -- upvalues: FFlagLuaAppSduiGameDwell (val), React (val), ImpressionsTrackerWithoutNavigation (val)
    -- upvalues: ImpressionsTracker (val)
    -- types: a1: table
    local v1 = if not FFlagOptionalNavigation then nil else useNavigation()
    local v2 = if not FFlagUnifyShortcutBarFixImpressions then
        nil
    else
        SignalsReact.useSignalState(GetShortcutBarStatusStore(false).getShortcutBarReservedHeight)
    local v3 = {
        pageContext = a1.pageContext,
        parentRef = a1.parentRef,
        impressionsTag = a1.impressionsTag,
        scrollViewPositionChangedSignal = a1.scrollViewPositionChangedSignal,
        sendImpressions = a1.sendImpressions,
        dataUpdatedTimestamp = a1.dataUpdatedTimestamp,
        viewPortBounds = useViewportBounds(nil, a1.ignoreBottomInset, nil, if not FFlagUnifyShortcutBarFixImpressions then nil else v2),
    }

    if FFlagLuaAppSduiGameDwell then
        v3.visibilityObserver = a1.visibilityObserver
    end

    if FFlagOptionalNavigation and v1 == nil then
        v3.pageContext = nil
        return React.createElement(ImpressionsTrackerWithoutNavigation, v3)
    end

    return React.createElement(ImpressionsTracker, v3)
end