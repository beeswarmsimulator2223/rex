-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatConversation.PartialModal.PartialModal
-- Decompile time: 11.24 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent

require(AppChat.types)

local Cryo = require(Parent.Cryo)
local React = require(Parent.React)
local memo = React.memo
local UIBlox = require(Parent.UIBlox)
local useStyle = UIBlox.Core.Style.useStyle
local Enum_2 = UIBlox.App.Button.Enum
local StyledTextLabel = UIBlox.App.Text.StyledTextLabel
local PartialPageModal = UIBlox.App.Dialog.Modal.PartialPageModal
local useIsInExperience = require(AppChat.Hooks.useIsInExperience)
local SocialLibraries = require(AppChat.SocialLibraries)
local Info = SocialLibraries.Components.AlertViews.Info
local Warning = SocialLibraries.Components.AlertViews.Warning
local u45 = {titleText = "", cancelAlertText = "", bodyText = "", isButtonDisabled = false}
u45.screenSize = Vector2.new(1000, 1000)

function u45.onActivated() -- Line: 41
end

function u45.onDismissed() -- Line: 42
end

return memo(function(a1)
    -- Line: 45
    -- upvalues: Cryo (val), u45 (val), useStyle (val), useIsInExperience (val), Warning (val), Info (val), React (val)
    -- upvalues: PartialPageModal (val), Enum_2 (val), StyledTextLabel (val)
    -- types: a1: table
    local v1 = Cryo.Dictionary.union(u45, a1)
    local v2 = useStyle()
    local v3 = v1.style or v2
    local Size_600 = v3.Tokens.Size.Size_600
    local LineHeight_140 = v3.Tokens.LineHeight.LineHeight_140

    if useIsInExperience() then
        return React.createElement(
            if not v1.actionText then Info else Warning,
            {
                soakAreaTransparency = 0.8,
                displayFailed = false,
                titleText = v1.titleText,
                bodyText = v1.bodyText,
                cancelText = if not v1.actionText then nil else v1.cancelAlertText,
                confirmText = if not v1.actionText then v1.cancelAlertText else v1.actionText,
                screenSize = v1.screenSize,
                soakAreaColor3 = Color3.fromRGB(25, 25, 25),
                width = UDim.new(0.8, 0),
                onActivated = v1.onActivated,
                onModalClose = v1.onDismissed,
            }
        )
    end

    return React.createElement(
        PartialPageModal,
        {
            title = v1.titleText,
            buttonStackProps = if not v1.actionText then
                nil
            else
                {
                    buttons = {
                        {
                            buttonType = Enum_2.ButtonType.PrimarySystem,
                            props = {
                                onActivated = v1.onActivated,
                                text = v1.actionText,
                                isDisabled = v1.isButtonDisabled,
                            },
                        },
                    },
                },
            screenSize = v1.screenSize,
            onCloseClicked = v1.onDismissed,
        },
        {
            Body = React.createElement(
                "Frame",
                {
                    BackgroundTransparency = 1,
                    Size = UDim2.new(1, 0, 0, 0),
                    AutomaticSize = Enum.AutomaticSize.Y,
                },
                {
                    ContentPadding = React.createElement(
                        "UIPadding",
                        {
                            PaddingTop = UDim.new(0, Size_600 / 2),
                            PaddingBottom = if not v1.actionText then nil else UDim.new(0, Size_600),
                        }
                    ),
                    Body = React.createElement(
                        StyledTextLabel,
                        {
                            fluidSizing = false,
                            text = v1.bodyText,
                            textXAlignment = Enum.TextXAlignment.Left,
                            fontStyle = v3.Font.Body,
                            lineHeight = LineHeight_140,
                            colorStyle = v3.Theme.TextDefault,
                            size = UDim2.fromScale(1, 0),
                            automaticSize = Enum.AutomaticSize.Y,
                        }
                    ),
                }
            ),
        }
    )
end)