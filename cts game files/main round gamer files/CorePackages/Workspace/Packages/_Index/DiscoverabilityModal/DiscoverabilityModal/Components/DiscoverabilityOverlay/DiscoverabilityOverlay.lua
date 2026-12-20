-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.DiscoverabilityModal.DiscoverabilityModal.Components.DiscoverabilityOverlay.DiscoverabilityOverlay
-- Decompile time: 10.63 ms

local Players = game:GetService("Players")
local Parent = script.Parent.Parent.Parent
local TextKeys = require(Parent.Common.TextKeys)
local dependencies = require(Parent.dependencies)
local Analytics = Parent.Analytics
local EventNames = require(Analytics.Enums.EventNames)
local React = dependencies.React
local UIBlox = dependencies.UIBlox
local Foundation = dependencies.Foundation
local Checkbox = Foundation.Checkbox
local normalizeFontFace = Foundation.Utility.normalizeFontFace
local useLocalization = dependencies.Hooks.useLocalization
local DiscoverabilityUpsellNonPrefillDiscoverableUserIdsWhitelist = require(Parent.Flags.DiscoverabilityUpsellNonPrefillDiscoverableUserIdsWhitelist)
local useStyle = UIBlox.Core.Style.useStyle
local PartialPageModal = UIBlox.App.Dialog.Modal.PartialPageModal
local ButtonType = UIBlox.App.Button.Enum.ButtonType
local StyledTextLabel = UIBlox.App.Text.StyledTextLabel
local RadioButtonList = UIBlox.App.InputButton.RadioButtonList
local Images = UIBlox.App.ImageSet.Images
local ImageSetLabel = UIBlox.Core.ImageSet.ImageSetLabel
local IconSize = UIBlox.App.Constant.IconSize
local u59 = {["1"] = "Discoverable", ["2"] = "NotDiscoverable", ["nil"] = "Unset"}

return function(a1)
    -- Line: 56
    -- upvalues: Players (val), DiscoverabilityUpsellNonPrefillDiscoverableUserIdsWhitelist (val), React (val)
    -- upvalues: useStyle (val), useLocalization (val), TextKeys (val), EventNames (val), u59 (val), ImageSetLabel (val)
    -- upvalues: Images (val), IconSize (val), Checkbox (val), normalizeFontFace (val), StyledTextLabel (val)
    -- upvalues: RadioButtonList (val), PartialPageModal (val), ButtonType (val)
    -- types: a1: table
    local Color, infoTextPrefillDiscoverable, titleTextPrefillDiscoverable, v1, v2, v3
    local prefillDiscoverabilitySetting = a1.prefillDiscoverabilitySetting

    if Players.LocalPlayer
        and DiscoverabilityUpsellNonPrefillDiscoverableUserIdsWhitelist.isWhitelistedUserId(Players.LocalPlayer.UserId) then
        prefillDiscoverabilitySetting = false
    end

    local u18, u19 = React.useState(if not prefillDiscoverabilitySetting then nil else 1)
    local v4 = useStyle()
    local Font = v4.Font
    local Theme = v4.Theme
    local v5 = useLocalization({
        optInText = TextKeys.DISCOVERABILITY_OPT_IN,
        infoText = TextKeys.DISCOVERABILITY_INFO,
        learnMoreText = TextKeys.LEARN_MORE,
        continueText = TextKeys.CONTINUE,
        yesText = TextKeys.YES_OPT_IN,
        noText = TextKeys.NO_OPT_OUT,
        titleText = TextKeys.DISCOVERABILITY_TITLE,
        titleTextPrefillDiscoverable = TextKeys.DISCOVERABILITY_TITLE_PREFILL_DISCOVERABLE,
        optInTextPrefillDiscoverable = TextKeys.DISCOVERABILITY_OPT_IN_PREFILL_DISCOVERABLE,
        infoTextPrefillDiscoverable = TextKeys.DISCOVERABILITY_INFO_PREFILL_DISCOVERABLE,
    })

    local function v6() -- Line: 91; upvalues: a1 (val), u59 (upval), u18 (val)
        a1.onActivated(u59[tostring(u18)])
    end

    if not prefillDiscoverabilitySetting then
        titleTextPrefillDiscoverable = v5.titleText
        v1 = 24
        v2 = React.createElement(
            StyledTextLabel,
            {
                layoutOrder = 1,
                text = v5.optInText,
                fontStyle = Font.Body,
                colorStyle = Theme.TextDefault,
                size = UDim2.fromScale(1, 0),
                automaticSize = Enum.AutomaticSize.Y,
                textTruncate = Enum.TextTruncate.AtEnd,
                textXAlignment = Enum.TextXAlignment.Left,
                textYAlignment = Enum.TextYAlignment.Top,
            }
        )
        v3 = React.createElement(
            "Frame",
            {
                BackgroundTransparency = 1,
                LayoutOrder = 2,
                Size = UDim2.fromScale(1, 0),
                AutomaticSize = Enum.AutomaticSize.Y,
            },
            {
                RadioButtonList = React.createElement(
                    RadioButtonList,
                    {
                        layoutOrder = 1,
                        radioButtons = {{label = v5.yesText}, {label = v5.noText}},
                        elementSize = UDim2.new(1, 0, 0, 50),
                        onActivated = function(a1_2) -- Line: 84; upvalues: a1 (val), EventNames (upval), u59 (upval), u19 (val)
                            a1.analytics.fireAnalyticsEvent(
                                EventNames.DiscoverabilityModalRadioButtonClick,
                                {selected = u59[tostring(a1_2)]}
                            )

                            u19(a1_2)
                        end,
                        initialValue = u18,
                        padding = UDim.new(0, 0),
                    }
                ),
            }
        )
        infoTextPrefillDiscoverable = v5.infoText
        Color = Theme.TextEmphasis.Color
    else
        local function v7() -- Line: 97; upvalues: u18 (val), a1 (val), EventNames (upval), u59 (upval), u19 (val)
            local v1 = if u18 ~= 1 then 1 else 2
            a1.analytics.fireAnalyticsEvent(
                EventNames.DiscoverabilityModalRadioButtonClick,
                {selected = u59[tostring(v1)]}
            )

            u19(v1)
        end

        titleTextPrefillDiscoverable = v5.titleTextPrefillDiscoverable
        v1 = 12
        v2 = React.createElement(
            ImageSetLabel,
            {
                BackgroundTransparency = 1,
                LayoutOrder = 1,
                AnchorPoint = Vector2.new(0.5, 0.5),
                Image = Images["icons/graphic/findfriends_xlarge"],
                ImageTransparency = Theme.IconEmphasis.Transparency,
                Size = UDim2.fromOffset(IconSize.XLarge, IconSize.XLarge),
                Position = UDim2.fromScale(0.5, 0.5),
            }
        )
        v3 = React.createElement(
            "Frame",
            {
                BackgroundTransparency = 1,
                LayoutOrder = 2,
                Size = UDim2.fromScale(1, 0),
                AutomaticSize = Enum.AutomaticSize.Y,
            },
            {
                UIListLayout = React.createElement(
                    "UIListLayout",
                    {
                        FillDirection = Enum.FillDirection.Horizontal,
                        Padding = UDim.new(0, 8),
                        SortOrder = Enum.SortOrder.LayoutOrder,
                        VerticalAlignment = Enum.VerticalAlignment.Center,
                    }
                ),
                UIPadding = React.createElement(
                    "UIPadding",
                    {PaddingBottom = UDim.new(0, 12), PaddingRight = UDim.new(0, 24)}
                ),
                Checkbox = React.createElement(
                    Checkbox,
                    {label = "", LayoutOrder = 1, onActivated = v7, isChecked = u18 == 1}
                ),
                CheckboxLabel = React.createElement(
                    "TextButton",
                    {
                        AutomaticSize = Enum.AutomaticSize.Y,
                        BackgroundTransparency = 1,
                        FontFace = normalizeFontFace(v4.Tokens.Typography.BodyLarge.Font),
                        Size = UDim2.fromScale(1, 0),
                        Text = v5.optInTextPrefillDiscoverable,
                        TextColor3 = Theme.TextDefault.Color,
                        TextSize = Font.Body.RelativeSize * Font.BaseSize,
                        TextTransparency = Theme.TextDefault.Transparency,
                        TextWrapped = true,
                        TextXAlignment = Enum.TextXAlignment.Left,
                        TextYAlignment = Enum.TextYAlignment.Top,
                        LayoutOrder = 2,
                        [React.Event.Activated] = v7,
                    }
                ),
            }
        )
        infoTextPrefillDiscoverable = v5.infoTextPrefillDiscoverable
        Color = Theme.TextLink.Color
    end

    local createElement_10 = React.createElement
    local v8 = {
        title = titleTextPrefillDiscoverable,
        screenSize = a1.screenSize,
        onCloseClicked = function() -- Line: 191; upvalues: a1 (val), u59 (upval), u18 (val)
            a1.onCloseClicked(u59[tostring(u18)])
        end,
        buttonStackProps = {
            buttonHeight = 48,
            marginBetween = 6,
            buttons = {
                {
                    buttonType = ButtonType.PrimarySystem,
                    props = {onActivated = v6, text = v5.continueText},
                },
            },
            forcedFillDirection = Enum.FillDirection.Vertical,
        },
    }
    local v9 = {}
    local createElement_11 = React.createElement
    local v10 = {
        BackgroundTransparency = 1,
        AutomaticSize = Enum.AutomaticSize.Y,
        Size = UDim2.fromScale(1, 0),
    }
    local v11 = {
        UIListLayout = React.createElement(
            "UIListLayout",
            {
                FillDirection = Enum.FillDirection.Vertical,
                SortOrder = Enum.SortOrder.LayoutOrder,
                Padding = UDim.new(0, 12),
                HorizontalAlignment = Enum.HorizontalAlignment.Center,
            }
        ),
        UIPadding = React.createElement(
            "UIPadding",
            {PaddingTop = UDim.new(0, v1), PaddingBottom = UDim.new(0, 36)}
        ),
        Header = v2,
        Selector = v3,
        Description = React.createElement(
            StyledTextLabel,
            {
                layoutOrder = 3,
                text = infoTextPrefillDiscoverable,
                fontStyle = Font.CaptionBody,
                colorStyle = Theme.TextDefault,
                size = UDim2.fromScale(1, 0),
                automaticSize = Enum.AutomaticSize.Y,
                textTruncate = Enum.TextTruncate.AtEnd,
                textXAlignment = Enum.TextXAlignment.Left,
                textYAlignment = Enum.TextYAlignment.Top,
            }
        ),
    }
    local createElement_15 = React.createElement
    local v12 = {
        AutomaticSize = Enum.AutomaticSize.Y,
        BackgroundTransparency = 1,
        FontFace = normalizeFontFace(v4.Tokens.Typography.BodySmall.Font),
        Size = UDim2.fromScale(1, 0),
        Text = v5.learnMoreText,
        TextColor3 = Color,
        TextSize = Font.CaptionBody.RelativeSize * Font.BaseSize,
        TextTransparency = Theme.TextEmphasis.Transparency,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextYAlignment = Enum.TextYAlignment.Top,
        LayoutOrder = 4,
    }
    v12[React.Event.Activated] = a1.onLearnMoreClick
    v11.LearnMore = createElement_15("TextButton", v12)
    v9.ViewContainer = createElement_11("Frame", v10, v11)

    return createElement_10(PartialPageModal, v8, v9)
end