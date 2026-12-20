-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.EditProfileBackground.EditProfileBackground.Components.editProfileBackgroundTopBar.editProfileBackgroundTopBar
-- Decompile time: 1.56 ms

local Parent = script:FindFirstAncestor("EditProfileBackground").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local HeaderBar = require(Parent.UIBlox).App.Bar.HeaderBar
local makeBackButton = require(Parent.AppHeaderBar).makeBackButton
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local useLastInputMode = (require(Parent.FocusNavigationUtils)).useLastInputMode
local View = Foundation.View

return function(a1)
    -- Line: 22
    -- upvalues: useLastInputMode (val), useLocalization (val), makeBackButton (val), React (val), View (val)
    -- upvalues: HeaderBar (val)
    -- types: a1: table
    return React.createElement(
        View,
        {tag = "size-full-1200", ZIndex = 2, LayoutOrder = a1.layoutOrder},
        {
            headerBar = React.createElement(
                HeaderBar,
                {
                    isSecondary = true,
                    backgroundTransparency = 1,
                    barHeight = 48,
                    title = (useLocalization({EditBackground = "Feature.Profile.Label.EditBackground"})).EditBackground,
                    renderLeft = if useLastInputMode() == "Focus" then nil else (makeBackButton(a1.onClose)),
                }
            ),
        }
    )
end