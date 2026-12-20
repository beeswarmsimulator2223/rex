-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AmpUpsell.AmpUpsell.Components.Upsells.AccountSettingsUpsell
-- Decompile time: 6.02 ms

local AmpUpsell = script:FindFirstAncestor("AmpUpsell")
local Parent = AmpUpsell.Parent
local UIBlox = require(Parent.UIBlox)
local React = require(Parent.React)
local RoactRodux = require(Parent.RoactRodux)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local AnalyticsService = require(AmpUpsell.Analytics.AnalyticsService)
local sendButtonClickEvent = require(AmpUpsell.Analytics.sendButtonClickEvent)
local AppScreens = require(AmpUpsell.Common.AppScreens)
local PartialPageModal = UIBlox.App.Dialog.Modal.PartialPageModal
local StyledTextLabel = UIBlox.App.Text.StyledTextLabel
local ButtonType = UIBlox.App.Button.Enum.ButtonType
local useStyle = UIBlox.Core.Style.useStyle

function AccountSettingsUpsell(a1)
    -- Line: 27
    -- upvalues: useLocalization (val), useStyle (val), AnalyticsService (val), React (val), PartialPageModal (val)
    -- upvalues: sendButtonClickEvent (val), AppScreens (val), ButtonType (val), StyledTextLabel (val)
    -- types: a1: table
    local onCloseModal = a1.onCloseModal
    local onCloseModal_2 = a1.onCloseModal
    local localizationStrings = a1.localizationStrings
    local featureName = a1.featureName
    local u7 = useLocalization(localizationStrings)
    local v1 = useStyle()
    local analyticsService = if not a1.analyticsService then
        AnalyticsService.EventStream
    else
        a1.analyticsService

    return React.createElement(
        "ImageButton",
        {
            AutoButtonColor = false,
            ImageTransparency = 1,
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Size = UDim2.new(1, 0, 1, 0),
            BackgroundColor3 = Color3.new(0, 0, 0),
        },
        {
            Overlay = React.createElement(
                "Frame",
                {BorderSizePixel = 0, BackgroundTransparency = 1, Size = UDim2.new(1, 0, 1, 0)},
                {
                    Content = React.createElement(
                        PartialPageModal,
                        {
                            title = u7.title,
                            screenSize = a1.screenSize,
                            onCloseClicked = function()
                                -- Line: 39
                                -- upvalues: sendButtonClickEvent (upval), analyticsService (val), AppScreens (upval)
                                -- upvalues: featureName (val), onCloseModal (val)
                                sendButtonClickEvent(analyticsService, AppScreens.AccountSettingsUpsell, featureName, "CloseModal")
                                onCloseModal()
                            end,
                            buttonStackProps = {
                                buttonHeight = 48,
                                forcedFillDirection = Enum.FillDirection.Horizontal,
                                buttons = {
                                    {
                                        buttonType = ButtonType.Secondary,
                                        props = {
                                            isDisabled = false,
                                            onActivated = function()
                                                -- Line: 51
                                                -- upvalues: sendButtonClickEvent (upval), analyticsService (val)
                                                -- upvalues: AppScreens (upval), featureName (val), onCloseModal_2 (val)
                                                sendButtonClickEvent(analyticsService, AppScreens.AccountSettingsUpsell, featureName, "Cancelled")
                                                onCloseModal_2()
                                            end,
                                            text = u7.buttonCancel,
                                        },
                                    },
                                    {
                                        buttonType = ButtonType.PrimarySystem,
                                        props = {
                                            isDisabled = false,
                                            onActivated = function()
                                                -- Line: 67
                                                -- upvalues: sendButtonClickEvent (upval), analyticsService (val)
                                                -- upvalues: AppScreens (upval), featureName (val), a1 (val), u7 (val)
                                                sendButtonClickEvent(analyticsService, AppScreens.AccountSettingsUpsell, featureName, "OpenAccountSettings")
                                                a1.openAccountSettings(u7.buttonSettings)
                                            end,
                                            text = u7.buttonSettings,
                                        },
                                    },
                                },
                            },
                        },
                        {
                            ViewFrame = React.createElement(
                                "Frame",
                                {
                                    BackgroundTransparency = 1,
                                    AutomaticSize = Enum.AutomaticSize.XY,
                                },
                                {
                                    UIPadding = React.createElement(
                                        "UIPadding",
                                        {
                                            PaddingTop = UDim.new(0, 24),
                                            PaddingBottom = UDim.new(0, 24),
                                        }
                                    ),
                                    Text = React.createElement(
                                        StyledTextLabel,
                                        {
                                            fluidSizing = false,
                                            fontStyle = v1.Font.Body,
                                            colorStyle = v1.Theme.TextEmphasis,
                                            size = UDim2.new(1, 0, 0, 0),
                                            textXAlignment = Enum.TextXAlignment.Left,
                                            textYAlignment = Enum.TextYAlignment.Center,
                                            automaticSize = Enum.AutomaticSize.Y,
                                            text = u7.message,
                                        }
                                    ),
                                }
                            ),
                        }
                    ),
                }
            ),
        }
    )
end

AccountSettingsUpsell = RoactRodux.connect(function(a1, a2) -- Line: 121
    return {screenSize = a1.ScreenSize}
end)(AccountSettingsUpsell)

return AccountSettingsUpsell