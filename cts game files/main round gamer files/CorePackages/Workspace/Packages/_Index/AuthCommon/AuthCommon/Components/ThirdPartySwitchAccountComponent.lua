-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AuthCommon.AuthCommon.Components.ThirdPartySwitchAccountComponent
-- Decompile time: 7.82 ms

local AuthCommon = script:FindFirstAncestor("AuthCommon")
local Parent = AuthCommon.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local DividerWithText = require(AuthCommon.Components.DividerWithText)
local FFlagLandingPageConsoleButtonVariants = require(Parent.SharedFlags).FFlagLandingPageConsoleButtonVariants
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local ThirdPartyUserService = game:GetService("ThirdPartyUserService")
local View = Foundation.View
local Button = Foundation.Button
local ButtonVariant = Foundation.Enums.ButtonVariant
local InputSize = Foundation.Enums.InputSize
local Text = Foundation.Text
local Image = Foundation.Image
local useTokens = Foundation.Hooks.useTokens

return function(a1)
    -- Line: 35
    -- upvalues: useTokens (val), React (val), ThirdPartyUserService (val), useLocalization (val), View (val)
    -- upvalues: Text (val), Image (val), FFlagLandingPageConsoleButtonVariants (val), Button (val), ButtonVariant (val)
    -- upvalues: InputSize (val), DividerWithText (val)
    -- types: a1: table
    local v1, v2
    local v3 = useTokens()
    local useCallback = React.useCallback
    local v4 = {a1.onActivated}
    local v5 = useCallback(
        function() -- Line: 37; upvalues: a1 (val), ThirdPartyUserService (upval)
            if a1.onActivated then
                a1.onActivated()
            end

            if ThirdPartyUserService then
                ThirdPartyUserService:ShowAccountPicker()
            end
        end,
        v4
    )
    local v6 = useLocalization({dividerText = a1.dividerTextKey, labelText = a1.labelTextKey})
    v4 = {Selectable = not a1.isDisabled, NextSelectionUp = a1.nextSelectionUp}

    if a1.labelTextKey then
        local Scale = v3.Config.UI.Scale
        v1 = if not a1.isDisabled then "content-emphasis" else "content-inverse-default"

        return React.createElement(
            View,
            {
                tag = "auto-xy",
                LayoutOrder = a1.layoutOrder,
                layout = {
                    FillDirection = Enum.FillDirection.Horizontal,
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                    Padding = UDim.new(0, 10 * Scale),
                },
            },
            {
                Label = React.createElement(
                    Text,
                    {
                        LayoutOrder = 1,
                        tag = "auto-xy text-title-medium content-default",
                        Text = v6.labelText,
                    }
                ),
                SwitchAccountButton = React.createElement(
                    View,
                    {
                        LayoutOrder = 2,
                        testId = "--auth-platform-account-switch-button",
                        tag = "row align-y-center gap-small auto-x radius-medium bg-over-media-0",
                        Size = UDim2.fromOffset(0, v3.Size.Size_1200),
                        padding = Vector2.new(13 * Scale, 0),
                        ref = a1.buttonRef,
                        selection = v4,
                        isDisabled = a1.isDisabled,
                        onActivated = v5,
                    },
                    {
                        Image = React.createElement(
                            Image,
                            {
                                LayoutOrder = 1,
                                Image = "rbxasset://textures/ui/Shell/Icons/PlatformLogo.png",
                                Size = UDim2.fromOffset(v3.Size.Size_600, v3.Size.Size_600),
                                tag = v1,
                            }
                        ),
                        TextWrapper = React.createElement(
                            View,
                            {LayoutOrder = 2, tag = "auto-xy padding-right-xsmall"},
                            {
                                Text = React.createElement(
                                    Text,
                                    {
                                        Text = a1.thirdPartyUserName,
                                        tag = "auto-xy text-label-large " .. v1,
                                    }
                                ),
                            }
                        ),
                    }
                ),
            }
        )
    end

    local v7 = if not FFlagLandingPageConsoleButtonVariants or not a1.useFoundationButton then
        nil
    else
        React.createElement(
            View,
            {LayoutOrder = 2, tag = "size-full-0 auto-y radius-medium bg-surface-0"},
            {
                Button = React.createElement(
                    Button,
                    {
                        testId = "--auth-platform-account-switch-button",
                        icon = "xbox",
                        variant = ButtonVariant.Standard,
                        size = InputSize.Large,
                        width = UDim.new(1, 0),
                        text = a1.thirdPartyUserName,
                        isDisabled = a1.isDisabled,
                        NextSelectionUp = a1.nextSelectionUp,
                        onActivated = v5,
                        ref = a1.buttonRef,
                    }
                ),
            }
        )

    if not a1.isDisabled then
        v1 = "stroke-action-subtle"
        v2 = "content-default"
    else
        v1 = "stroke-muted"
        v2 = "content-inverse-default"
    end

    return React.createElement(
        View,
        {
            tag = "col align-x-center gap-xxlarge size-full-0 auto-xy",
            LayoutOrder = a1.layoutOrder,
        },
        {
            Divider = React.createElement(
                DividerWithText,
                {
                    layoutOrder = 1,
                    width = 0,
                    height = 0,
                    AutomaticSize = Enum.AutomaticSize.XY,
                    size = UDim2.new(1, 0, 0, 0),
                    font = v3.Typography.CaptionSmall.Font,
                    fontSize = v3.Typography.CaptionSmall.FontSize,
                    color3 = v3.Color.Content.Muted.Color3,
                    transparency = v3.Color.Content.Muted.Transparency,
                    text = if not v6 then "" else v6.dividerText,
                    padding = v3.Size.Size_800,
                }
            ),
            SwitchAccountButton = v7
                or React.createElement(
                    View,
                    {
                        LayoutOrder = 2,
                        testId = "--auth-platform-account-switch-button",
                        Size = UDim2.new(1, 0, 0, v3.Size.Size_1200),
                        tag = "row gap-medium align-y-center align-x-center radius-medium " .. v1,
                        ref = a1.buttonRef,
                        selection = v4,
                        isDisabled = a1.isDisabled,
                        onActivated = v5,
                    },
                    {
                        Image = React.createElement(
                            Image,
                            {
                                LayoutOrder = 0,
                                Image = "rbxasset://textures/ui/Shell/Icons/PlatformLogo.png",
                                Size = UDim2.fromOffset(v3.Size.Size_400, v3.Size.Size_400),
                                tag = "align-x-center align-x-left align-y-center " .. v2,
                            }
                        ),
                        Text = React.createElement(
                            Text,
                            {
                                LayoutOrder = 1,
                                Text = a1.thirdPartyUserName,
                                tag = "auto-xy " .. v2,
                            }
                        ),
                    }
                ),
        }
    )
end