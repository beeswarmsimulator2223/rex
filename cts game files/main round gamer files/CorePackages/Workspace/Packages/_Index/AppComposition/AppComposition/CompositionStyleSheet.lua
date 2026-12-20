-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AppComposition.AppComposition.CompositionStyleSheet
-- Decompile time: 1.78 ms

local AppComposition = script:FindFirstAncestor("AppComposition")
local Parent = AppComposition.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local useStyleSheet = Foundation.Hooks.useStyleSheet
local useTokens = Foundation.Hooks.useTokens
local setupCompositionStyleRules = require(AppComposition.setupCompositionStyleRules)

return function()
    -- Line: 18
    -- upvalues: React (val), useStyleSheet (val), useTokens (val), setupCompositionStyleRules (val)
    local u3 = React.useRef(nil)
    local u5 = useStyleSheet()
    local u7 = useTokens()
    local v1 = {u3, u5, u7}

    React.useLayoutEffect(
        function() -- Line: 23; upvalues: u3 (val), u5 (val), setupCompositionStyleRules (upval), u7 (val)
            if u3.current and u5 then
                u3.current:SetDerives({u5})
                return setupCompositionStyleRules(u3.current, u7)
            end

            return function() -- Line: 28
            end
        end,
        v1
    )

    return React.createElement(
        React.Fragment,
        nil,
        {
            CompositionStyleSheet = React.createElement(
                "StyleSheet",
                {ref = u3}
            ),
            CompositionStyleLink = React.createElement(
                "StyleLink",
                {StyleSheet = u3.current}
            ),
        }
    )
end