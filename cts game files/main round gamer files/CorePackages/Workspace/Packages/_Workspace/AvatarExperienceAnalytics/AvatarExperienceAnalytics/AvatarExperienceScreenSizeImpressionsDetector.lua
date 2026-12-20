-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceAnalytics.AvatarExperienceAnalytics.AvatarExperienceScreenSizeImpressionsDetector
-- Decompile time: 5.00 ms

local Parent = script:FindFirstAncestor("AvatarExperienceAnalytics").Parent
local Roact = require(Parent.Roact)
local RoactRodux = require(Parent.RoactRodux)
local t = require(Parent.t)
local Cryo = require(Parent.Cryo)
local SignalsReact = require(Parent.SignalsReact)
local GetShortcutBarStatusStore = require(Parent.AppShortcutBarStore).GetShortcutBarStatusStore
local FFlagUnifyShortcutBarFixImpressions = require(Parent.SharedFlags).FFlagUnifyShortcutBarFixImpressions
local AvatarExperienceImpressionsDetector = require(script.Parent.AvatarExperienceImpressionsDetector)
local v1 = Roact.PureComponent:extend("AvatarExperienceScreenSizeImpressionsDetector")
v1.validateProps = t.strictInterface({
    parentRef = t.table,
    onRequestImpressionsSignal = t.table,
    appPage = t.optional(t.string),
    pageFilter = t.optional(t.callback),
    collectObjectsFunc = t.optional(t.callback),
    filterImpressionFunc = t.optional(t.callback),
    onImpressionsDetected = t.callback,
    screenSize = t.Vector2,
    globalGuiInset = t.table,
    topBarHeight = t.number,
    shortcutBarHeight = if not FFlagUnifyShortcutBarFixImpressions then nil else t.optional(t.number),
})

function v1.render(a1)
    -- Line: 35
    -- upvalues: FFlagUnifyShortcutBarFixImpressions (val), Roact (val), AvatarExperienceImpressionsDetector (val)
    local screenSize = a1.props.screenSize
    return Roact.createElement(
        AvatarExperienceImpressionsDetector,
        {
            parentRef = a1.props.parentRef,
            onRequestImpressionsSignal = a1.props.onRequestImpressionsSignal,
            viewPortBounds = {
                min = Vector2.new(0, a1.props.topBarHeight),
                max = Vector2.new(screenSize.X, screenSize.Y - a1.props.globalGuiInset.bottom - (FFlagUnifyShortcutBarFixImpressions and a1.props.shortcutBarHeight or 0)),
            },
            appPage = a1.props.appPage,
            pageFilter = a1.props.pageFilter,
            collectObjectsFunc = a1.props.collectObjectsFunc,
            filterImpressionFunc = a1.props.filterImpressionFunc,
            onImpressionsDetected = a1.props.onImpressionsDetected,
        }
    )
end

v1 = RoactRodux.connect(function(a1, a2) -- Line: 56
    return {
        topBarHeight = a1.TopBar.topBarHeight,
        globalGuiInset = a1.GlobalGuiInset,
        screenSize = a1.ScreenSize,
    }
end)(v1)

if not FFlagUnifyShortcutBarFixImpressions then
    return v1
end

local u79 = v1

return function(a1)
    -- Line: 66
    -- upvalues: SignalsReact (val), GetShortcutBarStatusStore (val), Roact (val), u79 (val), Cryo (val)
    return Roact.createElement(
        u79,
        Cryo.Dictionary.join(
            a1,
            {
                shortcutBarHeight = SignalsReact.useSignalState(GetShortcutBarStatusStore(false).getShortcutBarReservedHeight),
            }
        )
    )
end