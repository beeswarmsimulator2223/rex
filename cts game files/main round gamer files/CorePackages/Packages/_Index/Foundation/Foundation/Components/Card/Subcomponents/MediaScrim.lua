-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.Card.Subcomponents.MediaScrim
-- Decompile time: 1.57 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)

require(Foundation.Enums.MediaScrimType)

local View = require(Foundation.Components.View)
local getTestIdTag = require(Foundation.Utility.getTestIdTag)
local useScrimGradientVariants = require(script.Parent.Parent.useScrimGradientVariants)
local useTokens = require(Foundation.Providers.Style.useTokens)

return function(a1)
    -- Line: 22
    -- upvalues: useTokens (val), useScrimGradientVariants (val), React (val), View (val), getTestIdTag (val)
    -- types: a1: table
    local v1 = useTokens()
    local v2 = useScrimGradientVariants(v1, a1.scrimType)
    local createElement = React.createElement
    local v3 = {
        tag = a1.tag,
        backgroundStyle = v1.Color.Surface.Surface_0,
        testId = a1.testId,
    }
    local v4 = {}
    local createElement_2 = React.createElement
    local v5 = {Rotation = v2.rotation, Transparency = v2.transparency}
    v5[React.Tag] = (getTestIdTag(a1.testId, "gradient"))
    v4.Gradient = createElement_2("UIGradient", v5)

    return createElement(View, v3, v4)
end