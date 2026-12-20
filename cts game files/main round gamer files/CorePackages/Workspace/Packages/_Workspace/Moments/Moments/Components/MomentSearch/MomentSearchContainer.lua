-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.MomentSearch.MomentSearchContainer
-- Decompile time: 2.20 ms

local Parent = script:FindFirstAncestor("Moments").Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local MomentSearchView = require(script.Parent.MomentSearchView)
local useMomentSearchViewModel = require(script.Parent.useMomentSearchViewModel)

return function(a1)
    -- Line: 11
    -- upvalues: useMomentSearchViewModel (val), Foundation (val), React (val), MomentSearchView (val)
    local v1 = useMomentSearchViewModel(a1)
    local v2 = Foundation.Hooks.usePreferences()

    return React.createElement(
        Foundation.View,
        {tag = "size-full"},
        {
            Theme = React.createElement(
                Foundation.FoundationProvider,
                {
                    colorMode = Foundation.Enums.ColorMode.Dark,
                    preferences = {
                        preferredTextSize = v2.preferredTextSize,
                        preferredTransparency = v2.preferredTransparency,
                        reducedMotion = v2.reducedMotion,
                        scale = (Foundation.Hooks.useTokens()).Config.UI.Scale,
                    },
                },
                {Search = React.createElement(MomentSearchView, v1)}
            ),
        }
    )
end