-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Ads.CreateAdCampaignSheet.CreateAdCampaignSheetView
-- Decompile time: 37.31 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local InlineLayout_2 = require(Parent.InlineLayout)
local Alert = Foundation.Alert
local Button = Foundation.Button
local Chip = Foundation.Chip
local Icon = Foundation.Icon
local IconButton = Foundation.IconButton
local OptionSelectorGroup = Foundation.OptionSelectorGroup
local Sheet = Foundation.Sheet
local Text = Foundation.Text
local View = Foundation.View
local InlineLayout = InlineLayout_2.Components.InlineLayout
local LinkElement = InlineLayout_2.Components.InlineLayoutElements.LinkElement
local TextElement = InlineLayout_2.Components.InlineLayoutElements.TextElement
local CreateAdCampaignSheetConfig = require(script.Parent.CreateAdCampaignSheetConfig)
local FundedErrorDialogContainer = require(script.Parent.FundedErrorDialog.FundedErrorDialogContainer)
local FFlagBuildAdsUiPolish = require(BuildExperience.Flags.FFlagBuildAdsUiPolish)
local FFlagBuildAdsFundedNotCreatedError = (require(Parent.SharedFlags)).FFlagBuildAdsFundedNotCreatedError
local AlertSeverity = Foundation.Enums.AlertSeverity
local AlertVariant = Foundation.Enums.AlertVariant
local ButtonVariant = Foundation.Enums.ButtonVariant
local ChipSize = Foundation.Enums.ChipSize
local ChipVariant = Foundation.Enums.ChipVariant
local IconSize = Foundation.Enums.IconSize
local InputSize = Foundation.Enums.InputSize
local OptionSelectorGroupSize = Foundation.Enums.OptionSelectorGroupSize
local useTokens = Foundation.Hooks.useTokens
local u69 = {1}
local u71 = {name = "u", attributes = {}}

local function createLegalTextElement(a1, a2, a3) -- Line: 112; upvalues: TextElement (val); types: a1: string
    return TextElement.new({Text = a1, fontStyle = a2, textStyle = a3})
end

local function createLegalElements(a1, a2, a3, a4, a5)
    -- Line: 121
    -- upvalues: CreateAdCampaignSheetConfig (val), createLegalTextElement (val), LinkElement (val), TextElement (val)
    -- upvalues: u71 (val)
    -- types: a1: string, a4: function, a5: function
    local v1, v2, v3, v4, v5, v6, v7, v8
    local v9 = {}
    local v10 = 1
    local v11 = {
        {
            startMarker = CreateAdCampaignSheetConfig.ADVERTISING_TERMS_START_MARKER,
            endMarker = CreateAdCampaignSheetConfig.ADVERTISING_TERMS_END_MARKER,
            onActivated = a4,
        },
        {
            startMarker = CreateAdCampaignSheetConfig.ADVERTISING_STANDARDS_START_MARKER,
            endMarker = CreateAdCampaignSheetConfig.ADVERTISING_STANDARDS_END_MARKER,
            onActivated = a5,
        },
    }
    local v12, v13, v14 = a1, a2, a3

    while v10 <= #v12 do
        v7 = nil
        v8 = nil
        v1 = nil
        v2 = v11
        v3 = nil
        v4 = nil

        for i, j in v2, v3, v4 do
            v5, v6 = string.find(v12, j.startMarker, v10, true)

            if v5 ~= nil then
                if v8 == nil or v5 < v8 then
                    v7 = j
                    v8 = v5
                    v1 = v6
                end
            end
        end

        if v7 ~= nil and v8 ~= nil and v1 ~= nil then
            if v10 < v8 then
                table.insert(v9, (createLegalTextElement(string.sub(v12, v10, v8 - 1), v13, v14)))
            end

            v2, v3 = string.find(v12, v7.endMarker, v1 + 1, true)

            if v2 ~= nil and v3 ~= nil then
                local u69 = string.sub(v12, v1 + 1, v2 - 1)
                local onActivated = v7.onActivated

                table.insert(
                    v9,
                    (LinkElement.new(
                        {
                            TextElement.new({Text = u69, EngineTags = {u71}, fontStyle = v13, textStyle = v14}),
                        },
                        {
                            onActivated = function() -- Line: 185; upvalues: onActivated (val), u69 (val)
                                onActivated(u69)
                            end,
                        }
                    ))
                )

                v10 = v3 + 1
                continue
            end

            table.insert(v9, (createLegalTextElement(string.sub(v12, v8), v13, v14)))

            return v9
        end

        table.insert(v9, (createLegalTextElement(string.sub(v12, v10), v13, v14)))

        return v9
    end

    return v9
end

local function AdCampaignLegalText(a1)
    -- Line: 196
    -- upvalues: useTokens (val), createLegalElements (val), React (val), View (val), InlineLayout (val)
    -- types: a1: table
    local v1 = useTokens()
    local BodyMedium = v1.Typography.BodyMedium

    return React.createElement(
        View,
        {tag = "size-full-0 auto-y", LayoutOrder = a1.LayoutOrder},
        {
            Layout = React.createElement(
                InlineLayout,
                {
                    Elements = createLegalElements(a1.text, BodyMedium, v1.Color.Content.Default, a1.onAdvertisingTerms, a1.onAdvertisingStandards),
                    VerticalPadding = UDim.new(0, BodyMedium.FontSize * (BodyMedium.LineHeight - 1) / 2),
                }
            ),
        }
    )
end

local function createBenefitRows(a1)
    -- Line: 223
    -- upvalues: React (val), View (val), Icon (val), IconSize (val), Text (val)
    -- types: a1: table
    local createElement, v1, v2
    local v3 = {}

    for i, j in a1 do
        v2 = ("Benefit%*"):format(i)
        createElement = React.createElement
        v1 = {
            Icon = React.createElement(
                Icon,
                {
                    LayoutOrder = 1,
                    tag = "content-emphasis",
                    name = j.icon,
                    size = IconSize.Large,
                }
            ),
            Label = React.createElement(
                Text,
                {
                    LayoutOrder = 2,
                    tag = "fill auto-y text-title-medium text-wrap text-align-x-left content-emphasis",
                    Text = j.text,
                }
            ),
        }
        v3[v2] = (createElement(
            View,
            {
                tag = "row align-y-center gap-xxlarge size-full-0 auto-y padding-y-xsmall",
                LayoutOrder = i,
            },
            v1
        ))
    end

    return v3
end

local function CampaignPrice(a1)
    -- Line: 246
    -- upvalues: useTokens (val), React (val), View (val), Icon (val), Foundation (val), IconSize (val), Text (val)
    -- types: a1: table
    local v1 = useTokens()

    if a1.option.originalPriceText == nil then
        return React.createElement(
            View,
            {LayoutOrder = 1, tag = "row align-y-center gap-xxsmall auto-xy", testId = a1.testId},
            {
                Icon = React.createElement(
                    Icon,
                    {
                        LayoutOrder = 1,
                        tag = "content-default",
                        name = Foundation.Enums.IconName.Robux,
                        size = IconSize.Small,
                        testId = ("%*-robux-icon"):format(a1.testId),
                    }
                ),
                Amount = React.createElement(
                    Text,
                    {
                        LayoutOrder = 2,
                        tag = "auto-xy text-body-medium content-default",
                        Text = a1.option.priceText,
                    }
                ),
            }
        )
    end

    return React.createElement(
        View,
        {LayoutOrder = 1, tag = "row align-y-center gap-small auto-xy", testId = a1.testId},
        {
            OriginalPrice = React.createElement(
                View,
                {LayoutOrder = 1, tag = "auto-xy"},
                {
                    Content = React.createElement(
                        View,
                        {ZIndex = 1, tag = "row align-y-center gap-xxsmall auto-xy"},
                        {
                            Icon = React.createElement(
                                Icon,
                                {
                                    LayoutOrder = 1,
                                    tag = "content-default",
                                    name = Foundation.Enums.IconName.Robux,
                                    size = IconSize.Small,
                                    testId = ("%*-robux-icon"):format(a1.testId),
                                }
                            ),
                            Amount = React.createElement(
                                Text,
                                {
                                    LayoutOrder = 2,
                                    tag = "auto-xy text-body-medium content-default",
                                    Text = a1.option.originalPriceText,
                                }
                            ),
                        }
                    ),
                    Strikethrough = React.createElement(
                        View,
                        {
                            ZIndex = 2,
                            tag = "position-center-left anchor-center-left",
                            Size = UDim2.new(1, 0, 0, 1),
                            backgroundStyle = v1.Color.Content.Default,
                            testId = ("%*-strikethrough"):format(a1.testId),
                        }
                    ),
                }
            ),
            Free = React.createElement(
                Text,
                {
                    LayoutOrder = 2,
                    tag = "auto-xy text-title-medium content-emphasis",
                    Text = a1.option.priceText,
                    testId = ("%*-free"):format(a1.testId),
                }
            ),
        }
    )
end

local function CampaignOptionItem(a1)
    -- Line: 316
    -- upvalues: useTokens (val), React (val), View (val), OptionSelectorGroup (val), CampaignPrice (val)
    -- types: a1: table
    local v1 = useTokens()
    local u6 = React.useRef(nil)

    React.useImperativeHandle(
        a1.optionRef,
        function() -- Line: 326; upvalues: u6 (val)
            return u6.current
        end
    )

    return React.createElement(
        View,
        {tag = "size-full-0 auto-y", LayoutOrder = a1.LayoutOrder},
        {
            Selector = React.createElement(
                OptionSelectorGroup.Item,
                {
                    value = a1.option.value,
                    label = a1.option.title,
                    metadata = a1.option.runDates,
                    description = a1.option.description,
                    isDisabled = a1.isInteractionDisabled,
                    ref = u6,
                }
            ),
            Price = React.createElement(
                View,
                {
                    ZIndex = 2,
                    tag = "anchor-top-right auto-xy",
                    Position = UDim2.new(1, -v1.Padding.XLarge, 0, v1.Padding.XLarge),
                },
                {
                    Content = React.createElement(
                        CampaignPrice,
                        {option = a1.option, testId = ("%*-price"):format(a1.testId)}
                    ),
                }
            ),
        }
    )
end

return function(a1)
    -- Line: 355
    -- upvalues: useTokens (val), FFlagBuildAdsFundedNotCreatedError (val), React (val), Sheet (val), u69 (val)
    -- upvalues: View (val), IconButton (val), Foundation (val), InputSize (val), ButtonVariant (val)
    -- upvalues: FFlagBuildAdsUiPolish (val), Chip (val), ChipVariant (val), ChipSize (val), Icon (val), IconSize (val)
    -- upvalues: Text (val), OptionSelectorGroup (val), OptionSelectorGroupSize (val), CampaignOptionItem (val)
    -- upvalues: createBenefitRows (val), AdCampaignLegalText (val), Alert (val), AlertVariant (val)
    -- upvalues: AlertSeverity (val), Button (val), FundedErrorDialogContainer (val)
    local v1, v2
    local v3 = useTokens()
    local v4 = a1.variant == "twoOptions"
    local selectedOption = if not FFlagBuildAdsFundedNotCreatedError then
        nil
    else
        if not v4 then nil else if not a1.isOptionLocked then nil else a1.selectedOption
    local v5 = math.ceil(v3.Typography.CaptionSmall.FontSize * v3.Typography.CaptionSmall.LineHeight * 2)
    local v6 = math.ceil(v3.Typography.CaptionMedium.FontSize * v3.Typography.CaptionMedium.LineHeight * 2)
    local v7 = if not v4 then "create-ad-campaign" else "two-options-ad-campaign"
    local createElement = React.createElement
    local Root = Sheet.Root
    local v8 = {preferCenterSheet = true, isOpen = a1.isOpen}
    v8.ref = if not v4 then nil else a1.sheetRootRef
    v8.snapPoints = u69
    v8.onClose = a1.onClose
    v8.testId = if not v4 then nil else "TwoOptionsAdCampaignSheet"
    local v9 = {}
    local createElement_2 = React.createElement
    local Header = Sheet.Header
    local v10 = {}
    local createElement_3 = React.createElement
    local v11 = {
        LayoutOrder = 1,
        tag = {
            ["row align-y-center size-full-0 auto-y"] = true,
            ["flex-between"] = not v4 or a1.showCloseButton,
            ["align-x-right"] = v4 and not a1.showCloseButton,
        },
    }
    local v12 = {
        Close = if not v4 then
            React.createElement(
                IconButton,
                {
                    LayoutOrder = 1,
                    icon = Foundation.Enums.IconName.X,
                    size = InputSize.Large,
                    variant = ButtonVariant.Utility,
                    isDisabled = a1.isCreatePending,
                    onActivated = a1.onClose,
                    testId = if not v4 then nil else ("%*-close"):format(v7),
                }
            )
        else
            if not a1.showCloseButton then
                nil
            else
                React.createElement(
                    IconButton,
                    {
                        LayoutOrder = 1,
                        icon = Foundation.Enums.IconName.X,
                        size = InputSize.Large,
                        variant = ButtonVariant.Utility,
                        isDisabled = a1.isCreatePending,
                        onActivated = a1.onClose,
                        testId = if not v4 then nil else ("%*-close"):format(v7),
                    }
                ),
    }

    if not FFlagBuildAdsUiPolish then
        local createElement_6 = React.createElement
        v2 = {
            LayoutOrder = 2,
            tag = "row align-y-center gap-small auto-xy padding-right-small",
            onActivated = if not v4 then nil else if a1.isCreatePending then nil else a1.onOpenBuyRobux,
        }
        v2.testId = if not v4 then nil else "two-options-ad-campaign-balance"
        v1 = createElement_6(
            View,
            v2,
            {
                Icon = React.createElement(
                    Icon,
                    {
                        LayoutOrder = 1,
                        name = Foundation.Enums.IconName.Robux,
                        size = IconSize.Medium,
                        tag = {
                            ["content-emphasis"] = a1.balanceState == "ready",
                            ["content-muted"] = a1.balanceState ~= "ready",
                        },
                    }
                ),
                Amount = React.createElement(
                    Text,
                    {
                        LayoutOrder = 2,
                        Text = a1.balanceText,
                        tag = {
                            ["auto-xy text-label-medium"] = true,
                            ["content-emphasis"] = a1.balanceState == "ready",
                            ["content-muted"] = a1.balanceState ~= "ready",
                        },
                    }
                ),
            }
        )
    else
        v1 = React.createElement(
            Chip,
            {
                LayoutOrder = 2,
                text = a1.balanceText,
                leading = Foundation.Enums.IconName.Robux,
                variant = ChipVariant.Standard,
                size = ChipSize.Medium,
                onActivated = if not v4 then
                    function() -- Line: 412
                    end
                else
                    a1.onOpenBuyRobux,
                isDisabled = not v4 or a1.isCreatePending,
                testId = if not v4 then nil else "two-options-ad-campaign-balance",
            }
        )
    end

    v12.Balance = v1
    v10.HeaderRow = createElement_3(View, v11, v12)
    v9.Header = createElement_2(
        Header,
        {hasCloseAffordance = false},
        v10
    )
    local createElement_9 = React.createElement
    local Content = Sheet.Content
    v10 = {}
    local createElement_10 = React.createElement
    v12 = {}
    local createElement_11 = React.createElement
    local v13 = {
        Title = React.createElement(
            Text,
            {
                LayoutOrder = 1,
                tag = "size-full-0 auto-y text-heading-medium text-wrap text-align-x-left content-emphasis",
                Text = a1.title,
            }
        ),
    }
    local createElement_13 = React.createElement
    local v14 = {
        LayoutOrder = 2,
        tag = "size-full-0 auto-y text-body-large text-wrap text-align-x-left content-emphasis",
        Text = a1.description,
    }
    v13.Description = createElement_13(Text, v14)
    v12.Introduction = createElement_11(
        View,
        {LayoutOrder = 1, tag = "col gap-xxsmall size-full-0 auto-y"},
        v13
    )

    if not v4 then
        v1 = React.createElement(
            View,
            {
                LayoutOrder = 2,
                tag = "row align-y-center gap-small size-full-0 auto-y padding-medium stroke-standard stroke-default radius-medium bg-surface-0",
            },
            {
                Name = React.createElement(
                    Text,
                    {
                        LayoutOrder = 1,
                        tag = "fill auto-y text-label-large text-wrap text-align-x-left content-emphasis",
                        Text = a1.campaignTitle,
                    }
                ),
                Price = React.createElement(
                    View,
                    {LayoutOrder = 2, tag = "row align-y-center gap-small auto-xy"},
                    {
                        Estimated = React.createElement(
                            View,
                            {LayoutOrder = 1, tag = "auto-xy"},
                            {
                                Content = React.createElement(
                                    View,
                                    {ZIndex = 1, tag = "row align-y-center gap-xxsmall auto-xy"},
                                    {
                                        Icon = React.createElement(
                                            Icon,
                                            {
                                                LayoutOrder = 1,
                                                tag = "content-default",
                                                name = Foundation.Enums.IconName.Robux,
                                                size = IconSize.Small,
                                            }
                                        ),
                                        Amount = React.createElement(
                                            Text,
                                            {
                                                LayoutOrder = 2,
                                                tag = "auto-xy text-body-large content-default",
                                                Text = a1.estimatedPriceText,
                                            }
                                        ),
                                    }
                                ),
                                Strikethrough = React.createElement(
                                    View,
                                    {
                                        ZIndex = 2,
                                        tag = "position-center-left anchor-center-left",
                                        testId = "create-ad-campaign-strikethrough",
                                        Size = UDim2.new(1, 0, 0, v3.Stroke.Standard),
                                        backgroundStyle = v3.Color.Content.Default,
                                    }
                                ),
                            }
                        ),
                        Free = React.createElement(
                            Text,
                            {
                                LayoutOrder = 2,
                                tag = "auto-xy text-title-large content-emphasis",
                                Text = a1.freeText,
                            }
                        ),
                    }
                ),
            }
        )
    else
        local v15, v16
        local createElement_14 = React.createElement
        v13 = {
            Title = React.createElement(
                Text,
                {
                    LayoutOrder = 1,
                    tag = "size-full-0 auto-y text-title-large text-wrap text-align-x-left content-emphasis",
                    Text = a1.startCampaignTitle,
                }
            ),
        }
        local createElement_16 = React.createElement
        local Root_2 = OptionSelectorGroup.Root
        v14 = {
            LayoutOrder = 2,
            testId = "two-options-ad-campaign-options",
            value = a1.selectedOption,
            onValueChanged = a1.onOptionChanged,
            size = OptionSelectorGroupSize.Medium,
            Selectable = not a1.isCreatePending,
        }
        local v17 = {}

        if a1.feedbackOption == nil then
            v15 = nil
        else
            local createElement_17 = React.createElement
            v16 = {
                LayoutOrder = 1,
                testId = "two-options-ad-campaign-feedback-option",
                option = a1.feedbackOption,
                optionRef = if a1.selectedOption ~= a1.feedbackOption.value then
                    nil
                else
                    a1.defaultOptionRef,
            }
            local isCreatePending_2 = a1.isCreatePending

            if not isCreatePending_2 then
                isCreatePending_2 = false

                if selectedOption ~= nil then
                    isCreatePending_2 = selectedOption ~= a1.feedbackOption.value
                end
            end

            v16.isInteractionDisabled = isCreatePending_2
            v15 = createElement_17(CampaignOptionItem, v16)
        end

        v17.Feedback = v15

        if a1.playsOption == nil then
            v15 = nil
        else
            local createElement_18 = React.createElement
            v16 = {
                LayoutOrder = 2,
                testId = "two-options-ad-campaign-plays-option",
                option = a1.playsOption,
                optionRef = if a1.selectedOption ~= a1.playsOption.value then
                    nil
                else
                    a1.defaultOptionRef,
            }
            local isCreatePending_3 = a1.isCreatePending

            if not isCreatePending_3 then
                isCreatePending_3 = false

                if selectedOption ~= nil then
                    isCreatePending_3 = selectedOption ~= a1.playsOption.value
                end
            end

            v16.isInteractionDisabled = isCreatePending_3
            v15 = createElement_18(CampaignOptionItem, v16)
        end

        v17.Plays = v15
        v13.Options = createElement_16(Root_2, v14, v17)
        v1 = createElement_14(
            View,
            {LayoutOrder = 2, tag = "col gap-medium size-full-0 auto-y"},
            v13
        )
    end

    v12.Campaign = v1
    v12.Disclaimer = if v4 then
        nil
    else
        React.createElement(
            Text,
            {
                LayoutOrder = 3,
                tag = "size-full-0 auto-y text-body-medium text-wrap text-align-x-left content-default",
                Text = a1.earnedRobuxDisclaimer,
            }
        )
    v12.Included = if v4 then
        nil
    else
        React.createElement(
            View,
            {
                LayoutOrder = 4,
                tag = "col gap-xxlarge size-full-0 auto-y padding-xlarge stroke-standard stroke-default radius-medium bg-surface-0",
            },
            {
                Title = React.createElement(
                    Text,
                    {
                        LayoutOrder = 1,
                        tag = "size-full-0 auto-y text-title-large text-wrap text-align-x-left content-emphasis",
                        Text = a1.includedTitle,
                    }
                ),
                Benefits = React.createElement(
                    View,
                    {
                        LayoutOrder = 2,
                        tag = "col gap-xxlarge size-full-0 auto-y padding-bottom-small padding-left-medium",
                    },
                    (createBenefitRows(a1.benefits))
                ),
            }
        )
    v12.Legal = React.createElement(
        AdCampaignLegalText,
        {
            LayoutOrder = 5,
            text = a1.legalText,
            onAdvertisingTerms = a1.onAdvertisingTerms,
            onAdvertisingStandards = a1.onAdvertisingStandards,
        }
    )
    v10.Body = createElement_10(
        View,
        {tag = {["col size-full-0 auto-y"] = true, ["gap-large"] = not v4, ["gap-xlarge"] = v4}},
        v12
    )
    v9.Content = createElement_9(Content, nil, v10)
    local createElement_32 = React.createElement
    local Actions = Sheet.Actions
    v10 = {}
    local createElement_33 = React.createElement
    v12 = {
        Error = if not a1.hasCreateError then
            if not a1.hasCreateError then
                nil
            else
                React.createElement(
                    Text,
                    {
                        LayoutOrder = 0,
                        Text = a1.createErrorText,
                        Size = if not v4 then nil else UDim2.new(1, 0, 0, v6),
                        tag = {
                            ["auto-y text-caption-medium text-wrap text-align-x-left text-align-y-bottom content-system-alert"] = v4,
                            ["size-full-0 auto-y text-caption-medium text-wrap text-align-x-left content-system-alert"] = not v4,
                        },
                        testId = ("%*-create-error"):format(v7),
                    }
                )
        else
            if FFlagBuildAdsFundedNotCreatedError then
                React.createElement(
                    Alert,
                    {
                        LayoutOrder = 0,
                        variant = AlertVariant.Feedback,
                        severity = AlertSeverity.Error,
                        text = a1.createErrorText,
                        testId = ("%*-create-error"):format(v7),
                    }
                )
            else
                if not a1.hasCreateError then
                    nil
                else
                    React.createElement(
                        Text,
                        {
                            LayoutOrder = 0,
                            Text = a1.createErrorText,
                            Size = if not v4 then nil else UDim2.new(1, 0, 0, v6),
                            tag = {
                                ["auto-y text-caption-medium text-wrap text-align-x-left text-align-y-bottom content-system-alert"] = v4,
                                ["size-full-0 auto-y text-caption-medium text-wrap text-align-x-left content-system-alert"] = not v4,
                            },
                            testId = ("%*-create-error"):format(v7),
                        }
                    ),
    }
    v12.AdCredits = if not v4 or not a1.showAdCreditsCallout then
        nil
    else
        React.createElement(
            View,
            {
                LayoutOrder = 1,
                tag = "size-full-0 auto-y padding-bottom-small",
                testId = "two-options-ad-campaign-ad-credits",
            },
            {
                Link = React.createElement(
                    View,
                    {
                        tag = "row align-y-center size-full-0 auto-y padding-medium stroke-standard stroke-default radius-medium",
                        testId = "two-options-ad-campaign-ad-credits-link",
                        onActivated = a1.onOpenAdsManager,
                    },
                    {
                        Copy = React.createElement(
                            View,
                            {LayoutOrder = 1, tag = "col fill gap-xxsmall auto-y"},
                            {
                                Title = React.createElement(
                                    Text,
                                    {
                                        LayoutOrder = 1,
                                        tag = "size-full-0 auto-y text-title-small text-wrap text-align-x-left content-emphasis",
                                        Text = a1.adCreditsTitle,
                                    }
                                ),
                                Description = React.createElement(
                                    Text,
                                    {
                                        LayoutOrder = 2,
                                        tag = "size-full-0 auto-y text-body-small text-wrap text-align-x-left content-default",
                                        Text = a1.adCreditsAction,
                                    }
                                ),
                            }
                        ),
                        ExternalLink = React.createElement(
                            Icon,
                            {
                                LayoutOrder = 2,
                                tag = "auto-xy content-emphasis",
                                testId = "two-options-ad-campaign-ad-credits-icon",
                                name = Foundation.Enums.IconName.ArrowUpRightFromSquare,
                                size = IconSize.Small,
                            }
                        ),
                    }
                ),
            }
        )
    local createElement_42 = React.createElement
    v2 = {
        LayoutOrder = 2,
        text = a1.createText,
        size = InputSize.Medium,
        variant = ButtonVariant.Emphasis,
        width = UDim.new(1, 0),
        isDisabled = if not v4 then nil else a1.isCreateDisabled,
    }
    local isCreatePending_4 = a1.isCreatePending or v4 and a1.isFundingCheckPending
    v2.isLoading = isCreatePending_4
    v2.onActivated = a1.onCreate
    v2.testId = ("%*-create-button"):format(v7)
    v12.Create = createElement_42(Button, v2)
    v12.Moderation = React.createElement(
        Text,
        {
            LayoutOrder = 3,
            tag = "auto-y text-caption-small text-wrap text-align-x-left content-default",
            Text = a1.moderationNotice,
            Size = UDim2.new(1, 0, 0, v5),
            testId = ("%*-moderation-notice"):format(v7),
        }
    )
    v10.Footer = createElement_33(
        View,
        {tag = "col gap-medium size-full-0 auto-y"},
        v12
    )
    v9.Actions = createElement_32(Actions, nil, v10)
    local v18 = createElement(Root, v8, v9)

    if not FFlagBuildAdsFundedNotCreatedError then
        return v18
    end

    local createElement_44 = React.createElement
    local Fragment = React.Fragment
    local v19 = {Sheet = v18}
    v19.FundedErrorDialog = if not v4 then
        nil
    else
        if a1.fundedErrorDialog == nil then
            nil
        else
            React.createElement(FundedErrorDialogContainer, a1.fundedErrorDialog)

    return createElement_44(Fragment, nil, v19)
end