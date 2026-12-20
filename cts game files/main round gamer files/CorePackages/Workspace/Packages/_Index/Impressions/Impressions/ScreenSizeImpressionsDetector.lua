-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Impressions.Impressions.ScreenSizeImpressionsDetector
-- Decompile time: 3.43 ms

local Parent = script:FindFirstAncestor("Impressions").Parent
local Roact = require(Parent.Roact)
local RoactRodux = require(Parent.RoactRodux)
local t = require(Parent.t)
local memoize = require(Parent.AppCommonLib).memoize
local Cryo = require(Parent.Cryo)
local SignalsReact = require(Parent.SignalsReact)
local GetShortcutBarStatusStore = require(Parent.AppShortcutBarStore).GetShortcutBarStatusStore
local FFlagUnifyShortcutBarFixImpressions = require(Parent.SharedFlags).FFlagUnifyShortcutBarFixImpressions
local ImpressionsDetector = require(script.Parent.ImpressionsDetector)
local v1 = Roact.PureComponent:extend("ScreenSizeImpressionsDetector")
v1.validateProps = t.strictInterface({
    impressionsTag = t.string,
    parentRef = t.optional(t.table),
    onRequestImpressionsSignal = t.table,
    filterImpressionFunc = t.optional(t.callback),
    onImpressionsDetected = t.callback,
    skipZeroSizes = t.optional(t.boolean),
    screenSize = t.Vector2,
    globalGuiInset = t.table,
    topBarHeight = t.number,
    shortcutBarHeight = if not FFlagUnifyShortcutBarFixImpressions then nil else t.optional(t.number),
})
local u73 = memoize(function(a1, a2, a3, a4)
    -- Line: 34
    -- upvalues: FFlagUnifyShortcutBarFixImpressions (val)
    -- types: a2: userdata, a4: number?
    local v1 = {min = Vector2.new(0, a1)}
    local new = Vector2.new
    local v2 = FFlagUnifyShortcutBarFixImpressions and a4 or 0
    v1.max = new(a2.X, a2.Y - a3.bottom - v2)

    return v1
end)

function v1.render(a1)
    -- Line: 47
    -- upvalues: Roact (val), ImpressionsDetector (val), u73 (val), FFlagUnifyShortcutBarFixImpressions (val)
    return Roact.createElement(
        ImpressionsDetector,
        {
            parentRef = a1.props.parentRef,
            impressionsTag = a1.props.impressionsTag,
            onRequestImpressionsSignal = a1.props.onRequestImpressionsSignal,
            viewPortBounds = u73(a1.props.topBarHeight, a1.props.screenSize, a1.props.globalGuiInset, if not FFlagUnifyShortcutBarFixImpressions then nil else a1.props.shortcutBarHeight),
            filterImpressionFunc = a1.props.filterImpressionFunc,
            onImpressionsDetected = a1.props.onImpressionsDetected,
            skipZeroSizes = a1.props.skipZeroSizes,
        }
    )
end

v1 = RoactRodux.connect(function(a1, a2) -- Line: 68
    return {
        topBarHeight = a1.TopBar.topBarHeight,
        globalGuiInset = a1.GlobalGuiInset,
        screenSize = a1.ScreenSize,
    }
end)(v1)

if not FFlagUnifyShortcutBarFixImpressions then
    return v1
end

local u84 = v1

return function(a1)
    -- Line: 78
    -- upvalues: SignalsReact (val), GetShortcutBarStatusStore (val), Roact (val), u84 (val), Cryo (val)
    return Roact.createElement(
        u84,
        Cryo.Dictionary.join(
            a1,
            {
                shortcutBarHeight = SignalsReact.useSignalState(GetShortcutBarStatusStore(false).getShortcutBarReservedHeight),
            }
        )
    )
end