-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.CollectionViews.CollectionViews.maybeForceDarkTheme
-- Decompile time: 0.58 ms

local Parent = script:FindFirstAncestor("CollectionViews").Parent
local React = require(Parent.React)
local Style = require(Parent.Style)
local UiModeStyleProvider = Style.UiModeStyleProvider
local DesignTokenProvider = Style.DesignTokenProvider

return function(a1, a2)
    -- Line: 9
    -- upvalues: React (val), UiModeStyleProvider (val), DesignTokenProvider (val)
    -- types: a2: boolean?
    if a2 then
        return React.createElement(
            UiModeStyleProvider,
            {style = {themeName = "Dark"}},
            {
                DesignTokenProvider = React.createElement(
                    DesignTokenProvider,
                    {tokenMappers = {}},
                    {Content = a1}
                ),
            }
        )
    end

    return a1
end