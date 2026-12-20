-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CapturesInExperience.CapturesInExperience.Components.Common.ShowMoreButton
-- Decompile time: 1.71 ms

local Parent_2 = script.Parent.Parent.Parent
local Parent = Parent_2.Parent
local Localization = require(Parent.Localization)
local React = require(Parent.React)
local useLocalization = Localization.Hooks.useLocalization
local EventNames = require(Parent_2.Analytics.EventNames)
local MenuButton = require(Parent_2.Components.Common.MenuButton)
local useAnalytics = require(Parent_2.Analytics.useAnalytics)

return function(a1)
    -- Line: 19
    -- upvalues: useAnalytics (val), useLocalization (val), React (val), EventNames (val), MenuButton (val)
    -- types: a1: table
    local u2 = useAnalytics()
    return React.createElement(
        MenuButton,
        {
            buttonHeight = a1.buttonHeight,
            LayoutOrder = a1.LayoutOrder,
            onActivated = React.useCallback(
                function() -- Line: 25; upvalues: u2 (val), EventNames (upval), a1 (val)
                    u2.fireEvent(EventNames.CapturesShowMoreInGameMenu)
                    a1.onActivated()
                end,
                {a1.onActivated}
            ),
            text = (useLocalization({showMore = "Feature.Avatar.Action.ShowMore"})).showMore,
        }
    )
end