-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PlayerList.PlayerList.Components.Presentation.EmptyFriendsState
-- Decompile time: 2.13 ms

local Parent_2 = script.Parent.Parent.Parent
local Parent = Parent_2.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local View = Foundation.View
local Text = Foundation.Text
local FFlagPlayerListLocalizeGameText = require(Parent_2.Flags.FFlagPlayerListLocalizeGameText)
local useLegacyAndTransparencyAwarePanelStyle = require(Parent_2.Hooks.useLegacyAndTransparencyAwarePanelStyle)

return React.memo(function(a1)
    -- Line: 20
    -- upvalues: useLegacyAndTransparencyAwarePanelStyle (val), FFlagPlayerListLocalizeGameText (val)
    -- upvalues: useLocalization (val), React (val), View (val), Text (val)
    -- types: a1: table
    local v1 = useLegacyAndTransparencyAwarePanelStyle(a1.useLegacyPanelStyling)
    return React.createElement(
        View,
        {
            tag = v1.panelTag,
            LayoutOrder = a1.layoutOrder,
            backgroundStyle = v1.backgroundStyle,
        },
        {
            Message = React.createElement(
                Text,
                {
                    tag = "size-full-0 auto-y text-body-small text-align-x-center content-default",
                    TextWrapped = true,
                    Text = if not FFlagPlayerListLocalizeGameText then
                        "None of your friends have played this experience yet."
                    else
                        useLocalization({friendsEmpty = "InGame.PlayerList.FriendsEmpty"}).friendsEmpty,
                }
            ),
        }
    )
end)