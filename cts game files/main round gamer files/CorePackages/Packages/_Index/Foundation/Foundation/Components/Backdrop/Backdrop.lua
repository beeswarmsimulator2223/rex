-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.Backdrop.Backdrop
-- Decompile time: 2.58 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local Dash = require(Parent.Dash)
local React = require(Parent.React)
local Constants = require(Foundation.Constants)
local StateLayerAffordance = require(Foundation.Enums.StateLayerAffordance)

require(Foundation.Components.Types)

local View = require(Foundation.Components.View)
local mapBindable = require(Foundation.Utility.mapBindable)
local useTokens = require(Foundation.Providers.Style.useTokens)
local withCommonProps = require(Foundation.Utility.withCommonProps)
local withDefaults = require(Foundation.Utility.withDefaults)
local u44 = {transparency = 0, testId = "--foundation-backdrop"}
u44.Size = UDim2.fromScale(2, 2)

return React.memo(
    React.forwardRef(function(a1, a2)
        -- Line: 32
        -- upvalues: withDefaults (val), u44 (val), useTokens (val), React (val), View (val), withCommonProps (val)
        -- upvalues: mapBindable (val), Dash (val), Constants (val), StateLayerAffordance (val)
        local v1 = withDefaults(a1, u44)
        local u7 = useTokens()
        local createElement = React.createElement
        local v2 = {
            Size = v1.Size,
            backgroundStyle = mapBindable(
                v1.transparency,
                function(a1) -- Line: 39; upvalues: u7 (val); types: a1: number
                    return {
                        Color3 = u7.Color.Common.Backdrop.Color3,
                        Transparency = math.lerp(u7.Color.Common.Backdrop.Transparency, 1, a1),
                    }
                end
            ),
        }
        local onActivated = v1.onActivated or Dash.noop
        v2.onActivated = onActivated
        v2.selection = Constants.MODAL.DISABLE_SELECTION
        v2.stateLayer = {affordance = StateLayerAffordance.None}
        v2.tag = {
            ["position-center-center"] = v1.Position == nil,
            ["anchor-center-center"] = v1.AnchorPoint == nil,
        }
        v2.ref = a2

        return createElement(View, withCommonProps(v1, v2))
    end)
)