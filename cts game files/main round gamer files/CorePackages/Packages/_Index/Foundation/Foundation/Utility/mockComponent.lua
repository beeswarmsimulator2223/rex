-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Utility.mockComponent
-- Decompile time: 1.08 ms

local Foundation_2 = script:FindFirstAncestor("Foundation")
local React = require(Foundation_2.Parent.React)
local ColorMode = require(Foundation_2.Enums.ColorMode)
local Foundation = require(Foundation_2.Providers.Foundation)

require(Foundation_2.Providers.Preferences.PreferencesProvider)

local View = require(Foundation_2.Components.View)

return function(a1, a2, a3) -- Line: 12; upvalues: React (val), Foundation (val), ColorMode (val), View (val)
    return React.createElement(
        Foundation,
        {colorMode = a3 or ColorMode.Dark, preferences = a2},
        {
            Content = React.createElement(
                View,
                {Size = UDim2.fromScale(1, 1)},
                a1
            ),
        }
    )
end