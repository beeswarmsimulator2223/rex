-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GameInvite.GameInvite.Components.FriendsAllowedToggle.FriendsAllowedToggleView
-- Decompile time: 4.79 ms

local Parent = script:FindFirstAncestor("GameInvite").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local useLocalization = require(Parent.Localization).Hooks.useLocalization

require(script.Parent.useFriendsAllowedToggleViewModel)

local View = Foundation.View
local Text = Foundation.Text
local Icon = Foundation.Icon
local Toggle = Foundation.Toggle
local IconSize = Foundation.Enums.IconSize

return function(a1)
    -- Line: 18
    -- upvalues: useLocalization (val), React (val), View (val), Icon (val), IconSize (val), Text (val), Toggle (val)
    local v1 = useLocalization({
        title = "Feature.PrivateServers.Label.LetAllFriendsJoin",
        description = "Feature.PrivateServers.Description.AnyFriendCanJoin",
        somethingWentWrong = "CommonUI.Messages.Response.SomethingWentWrong",
    })
    local onHeightChanged = a1.onHeightChanged

    return React.createElement(
        View,
        {
            tag = "row size-full-0 auto-y padding-x-xxlarge",
            LayoutOrder = a1.layoutOrder,
            onAbsoluteSizeChanged = React.useCallback(
                function(a1) -- Line: 25; upvalues: onHeightChanged (val); types: a1: userdata
                    onHeightChanged(a1.AbsoluteSize.Y)
                end,
                {onHeightChanged}
            ),
        },
        {
            Card = React.createElement(
                View,
                {
                    tag = "row align-y-center gap-large size-full-0 auto-y padding-large radius-medium bg-surface-300",
                },
                {
                    Icon = React.createElement(
                        Icon,
                        {name = "two-people", LayoutOrder = 1, size = IconSize.Large}
                    ),
                    Text = React.createElement(
                        View,
                        {tag = "col fill gap-xxsmall auto-y", LayoutOrder = 2},
                        {
                            Title = React.createElement(
                                Text,
                                {
                                    tag = "auto-xy text-title-medium content-emphasis",
                                    LayoutOrder = 1,
                                    Text = v1.title,
                                }
                            ),
                            Description = React.createElement(
                                Text,
                                {
                                    tag = "size-full-0 auto-y text-body-medium text-wrap text-align-x-left content-default",
                                    LayoutOrder = 2,
                                    Text = v1.description,
                                }
                            ),
                            Error = if not a1.hasSaveFailed then
                                nil
                            else
                                React.createElement(
                                    Text,
                                    {
                                        testId = "--game-invite-text-friends-allowed-error",
                                        tag = "auto-xy text-body-medium content-system-alert",
                                        LayoutOrder = 3,
                                        Text = v1.somethingWentWrong,
                                    }
                                ),
                        }
                    ),
                    Toggle = React.createElement(
                        Toggle,
                        {
                            testId = "--game-invite-toggle-friends-allowed",
                            label = "",
                            LayoutOrder = 3,
                            isChecked = a1.isChecked,
                            isDisabled = a1.isDisabled,
                            onActivated = a1.onActivated,
                        }
                    ),
                }
            ),
        }
    )
end