-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceTimedOptions.AvatarExperienceTimedOptions.Components.WearTimeInfoModal
-- Decompile time: 5.41 ms

local Parent = script:FindFirstAncestor("AvatarExperienceTimedOptions").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local Localization = require(Parent.Localization)
local UIBlox = require(Parent.UIBlox)
local useLocalization = Localization.Hooks.useLocalization
local ModalWindow = UIBlox.App.Dialog.Modal.ModalWindow
local View = Foundation.View
local Text = Foundation.Text
local Icon = Foundation.Icon
local Button = Foundation.Button
local InputSize = Foundation.Enums.InputSize
local IconName = Foundation.Enums.IconName
local useTokens = Foundation.Hooks.useTokens
local useSelector = (require(Parent.RoactUtils)).Hooks.RoactRodux.useSelector

return function(a1)
    -- Line: 26
    -- upvalues: useTokens (val), useLocalization (val), useSelector (val), React (val), ModalWindow (val), View (val)
    -- upvalues: Icon (val), IconName (val), Text (val), Button (val), InputSize (val)
    -- types: a1: table
    local v1 = useTokens()
    local v2 = useLocalization({
        modalTitle = "Feature.Durables.InfoModal.Title",
        modalDescription = "Feature.Durables.InfoModal.Description",
        actionOK = "CommonUI.Messages.Action.OK",
    })

    return React.createElement(
        ModalWindow,
        {
            isFullHeight = false,
            screenSize = useSelector(function(a1) -- Line: 35
                return a1.ScreenSize
            end),
        },
        {
            Body = React.createElement(
                View,
                {tag = "size-full-0 auto-y padding-large col gap-large", BackgroundTransparency = 1},
                {
                    IconContainer = React.createElement(
                        View,
                        {
                            tag = "size-full-0 auto-y align-x-center margin-top-medium margin-bottom-medium",
                            LayoutOrder = 0,
                        },
                        {
                            InnerContainer = React.createElement(
                                View,
                                {tag = "size-2000-2000 auto-xy", BackgroundTransparency = 1},
                                {
                                    RotatedSquare = React.createElement(
                                        View,
                                        {
                                            tag = "size-full radius-small stroke-default stroke-thicker",
                                            BackgroundTransparency = 1,
                                            Rotation = 25,
                                            Position = UDim2.fromScale(0.5, 0.5),
                                            AnchorPoint = Vector2.new(0.5, 0.5),
                                        },
                                        {
                                            IconWrapper = React.createElement(
                                                View,
                                                {tag = "size-full", BackgroundTransparency = 1},
                                                {ClockIcon = React.createElement(
                                                    Icon,
                                                    {
                                                        Rotation = -25,
                                                        name = IconName.Clock,
                                                        Position = UDim2.fromScale(0.5, 0.5),
                                                        AnchorPoint = Vector2.new(0.5, 0.5),
                                                        size = v1.Size.Size_600,
                                                    }
                                                )}
                                            ),
                                        }
                                    ),
                                }
                            ),
                        }
                    ),
                    Title = React.createElement(
                        Text,
                        {
                            tag = "size-full-0 auto-y text-align-x-left text-heading-medium",
                            LayoutOrder = 1,
                            Text = v2.modalTitle,
                        }
                    ),
                    Description = React.createElement(
                        Text,
                        {
                            tag = "size-full-0 auto-y text-wrap text-truncate-none text-align-x-left text-body-medium",
                            RichText = true,
                            LayoutOrder = 2,
                            Text = v2.modalDescription,
                        }
                    ),
                    CloseButton = React.createElement(
                        Button,
                        {
                            LayoutOrder = 5,
                            tag = "size-full-0 auto-y",
                            testId = "theCloseButton",
                            text = v2.actionOK,
                            size = InputSize.Medium,
                            width = UDim.new(1, 0),
                            onActivated = a1.onClose,
                        }
                    ),
                }
            ),
        }
    )
end