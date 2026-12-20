-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Components.VIPServerPostPurchase.VIPServerJoinView
-- Decompile time: 5.21 ms

local Parent = script:FindFirstAncestor("PurchasePrompt").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local View = Foundation.View
local Text = Foundation.Text
local Image = Foundation.Image
local Button = Foundation.Button
local Sheet = Foundation.Sheet
local ButtonVariant = Foundation.Enums.ButtonVariant
local FillBehavior = Foundation.Enums.FillBehavior

return function(a1)
    -- Line: 27
    -- upvalues: React (val), Sheet (val), Text (val), View (val), Image (val), Button (val), ButtonVariant (val)
    -- upvalues: FillBehavior (val)
    -- types: a1: table
    return React.createElement(
        Sheet.Root,
        {
            preferCenterSheet = true,
            testId = "VIPServerJoinView",
            onClose = a1.onClose,
            ref = a1.focusRootRef,
        },
        {
            Header = React.createElement(
                Sheet.Header,
                nil,
                {
                    Title = React.createElement(
                        Text,
                        {
                            tag = "size-full-0 auto-y text-heading-small text-wrap text-align-x-left content-default",
                            Text = a1.locales.title,
                        }
                    ),
                }
            ),
            Content = React.createElement(
                Sheet.Content,
                nil,
                {
                    Body = React.createElement(
                        View,
                        {tag = "col gap-large size-full-0 auto-y"},
                        {
                            Server = React.createElement(
                                View,
                                {
                                    tag = "row align-y-center gap-medium size-full-0 auto-y",
                                    LayoutOrder = 1,
                                },
                                {
                                    Thumbnail = React.createElement(
                                        Image,
                                        {
                                            testId = "--purchase-prompt-image-game-thumbnail",
                                            tag = "size-2400-2400 radius-medium clip bg-surface-200",
                                            LayoutOrder = 1,
                                            Image = a1.thumbnailUrl,
                                            ScaleType = Enum.ScaleType.Crop,
                                        }
                                    ),
                                    Names = React.createElement(
                                        View,
                                        {tag = "col fill gap-xsmall auto-y", LayoutOrder = 2},
                                        {
                                            ServerName = React.createElement(
                                                Text,
                                                {testId = "--purchase-prompt-text-server-name", tag = "size-full-0 auto-y text-title-large text-align-x-left text-truncate-end content-emphasis", LayoutOrder = 1, Text = a1.serverName}
                                            ),
                                            GameName = React.createElement(
                                                Text,
                                                {testId = "--purchase-prompt-text-game-name", tag = "size-full-0 auto-y text-body-medium text-align-x-left text-truncate-end content-muted", LayoutOrder = 2, Text = a1.gameName}
                                            ),
                                        }
                                    ),
                                }
                            ),
                            Error = if not a1.hasError then
                                nil
                            else
                                React.createElement(
                                    Text,
                                    {
                                        testId = "--purchase-prompt-text-error",
                                        tag = "auto-xy text-body-medium content-system-alert",
                                        LayoutOrder = 2,
                                        Text = a1.locales.somethingWentWrong,
                                    }
                                ),
                        }
                    ),
                }
            ),
            Actions = React.createElement(
                Sheet.Actions,
                nil,
                {
                    Join = React.createElement(
                        Button,
                        {
                            testId = "--purchase-prompt-button-join",
                            text = a1.locales.join,
                            variant = ButtonVariant.Emphasis,
                            fillBehavior = FillBehavior.Fill,
                            onActivated = a1.onJoin,
                            isLoading = a1.isJoining,
                            ref = a1.joinButtonRef,
                        }
                    ),
                }
            ),
        }
    )
end