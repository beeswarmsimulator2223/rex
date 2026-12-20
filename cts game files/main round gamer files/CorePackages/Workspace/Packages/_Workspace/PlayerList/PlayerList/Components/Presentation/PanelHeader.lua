-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PlayerList.PlayerList.Components.Presentation.PanelHeader
-- Decompile time: 2.11 ms

local Parent_2 = script.Parent.Parent.Parent
local Parent = Parent_2.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local View = Foundation.View
local Text = Foundation.Text
local IconButton = Foundation.IconButton
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local FFlagPlayerListLocalizeGameText = require(Parent_2.Flags.FFlagPlayerListLocalizeGameText)

return React.memo(function(a1)
    -- Line: 13
    -- upvalues: FFlagPlayerListLocalizeGameText (val), useLocalization (val), React (val), View (val), Text (val)
    -- upvalues: IconButton (val), Foundation (val)
    -- types: a1: table
    return React.createElement(
        View,
        {
            tag = "row flex-x-between align-y-center auto-y padding-x-large",
            Size = UDim2.new(1, 0, 0, a1.height),
            LayoutOrder = a1.layoutOrder,
        },
        {
            Title = React.createElement(
                Text,
                {
                    tag = "auto-xy text-label-medium content-emphasis",
                    LayoutOrder = 1,
                    Text = a1.title
                        or (if not FFlagPlayerListLocalizeGameText then
                            "Leaderboard"
                        else
                            useLocalization({leaderboard = "InGame.PlayerList.Leaderboard"}).leaderboard),
                }
            ),
            CloseButton = React.createElement(
                IconButton,
                {
                    LayoutOrder = 2,
                    icon = {name = Foundation.Enums.IconName.X},
                    size = Foundation.Enums.InputSize.XSmall,
                    onActivated = a1.onClose,
                    isDisabled = a1.isDisabled == true,
                }
            ),
        }
    )
end)