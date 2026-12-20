-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceTimedOptions.AvatarExperienceTimedOptions.Components.WearTimeListItem
-- Decompile time: 8.14 ms

local LocalizationService = game:GetService("LocalizationService")
local HttpService = game:GetService("HttpService")
local Parent = script:FindFirstAncestor("AvatarExperienceTimedOptions").Parent
local React = require(Parent.React)
local Localization_2 = require(Parent.Localization)
local Localization = require(Parent.RobloxAppLocales).Localization
local useLocalization = Localization_2.Hooks.useLocalization
local NumberLocalization = Localization_2.NumberLocalization
local Foundation = require(Parent.Foundation)
local useTokens = Foundation.Hooks.useTokens
local Text = Foundation.Text
local View = Foundation.View
local Enums = Foundation.Enums
local AvatarExperienceAnalytics = require(Parent.AvatarExperienceAnalytics)
local addUnifiedEventLogging = AvatarExperienceAnalytics.addUnifiedEventLogging
local UnifiedEventLogConstants = AvatarExperienceAnalytics.UnifiedEventLogConstants
local UnifiedEventLogEnums = AvatarExperienceAnalytics.UnifiedEventLogEnums
local FFlagAXWearTimeListItemUnifiedLogging = (require(Parent.AvatarExperienceFlags)).FFlagAXWearTimeListItemUnifiedLogging

return (React.forwardRef(function(a1, a2)
    -- Line: 30
    -- upvalues: useTokens (val), React (val), Localization (val), LocalizationService (val), useLocalization (val)
    -- upvalues: FFlagAXWearTimeListItemUnifiedLogging (val), addUnifiedEventLogging (val), UnifiedEventLogEnums (val)
    -- upvalues: HttpService (val), UnifiedEventLogConstants (val), View (val), Enums (val), Text (val)
    -- upvalues: Foundation (val), NumberLocalization (val)
    -- types: a1: table
    local v1 = useTokens()
    local v2 = React.useMemo(
        function() -- Line: 32; upvalues: Localization (upval), LocalizationService (upval)
            return Localization.new(LocalizationService.RobloxLocaleId)
        end,
        {}
    )
    local v3 = useLocalization({
        infinite = "Feature.Durables.ItemDetails.WearTimeOptions.Button.Infinite",
        xDay = {"Feature.Durables.ItemDetails.WearTimeOptions.Button.XDay", num = a1.days},
        xDays = {"Feature.Durables.ItemDetails.WearTimeOptions.Button.XDays", num = a1.days},
    })
    local infinite = if a1.days ~= 0 then
        if a1.days ~= 1 then v3.xDays else v3.xDay
    else
        v3.infinite

    if FFlagAXWearTimeListItemUnifiedLogging and not a2 then
        a2 = React.createRef()
    end

    if FFlagAXWearTimeListItemUnifiedLogging then
        local useEffect = React.useEffect
        local v4 = {a1.days, a1.price}

        useEffect(
            function()
                -- Line: 55
                -- upvalues: addUnifiedEventLogging (upval), a2 (ref), UnifiedEventLogEnums (upval), HttpService (upval)
                -- upvalues: a1 (val), UnifiedEventLogConstants (upval)
                local v1 = addUnifiedEventLogging
                local v2 = {
                    elementName = "TIMED_OPTION_LIST_ITEM",
                    action = UnifiedEventLogEnums.MarketplaceUnifiedAction.UI_ELEMENT_CLICK,
                    elementMetadata = HttpService:JSONEncode({
                        days = if a1.days ~= 0 then tostring(a1.days) else "permanent",
                        price = tostring(a1.price),
                    }),
                }
                local v3 = {sessionTagName = UnifiedEventLogConstants.L2_SESSION_TAG_NAME}

                v1(a2, v2, v3)
            end,
            v4
        )
    end

    return (React.createElement(
        View,
        {
            tag = "row align-y-center gap-medium padding-medium radius-medium size-full-0 auto-y",
            ref = a2,
            onActivated = a1.onActivated,
            backgroundStyle = if not a1.isActive then nil else v1.Color.Shift.Shift_300,
            LayoutOrder = a1.LayoutOrder,
            stateLayer = {affordance = Enums.StateLayerAffordance.None},
            selection = {Selectable = true},
        },
        {
            ContentContainer = React.createElement(
                View,
                {tag = "row align-y-center size-full-0 auto-y flex-x-between", LayoutOrder = 1},
                {
                    DurationText = React.createElement(
                        Text,
                        {
                            tag = "auto-xy",
                            LayoutOrder = 1,
                            Text = infinite,
                            textStyle = v1.Color.Content.Emphasis,
                            fontStyle = {
                                Font = v1.Typography.LabelMedium.Font,
                                FontSize = v1.FontSize.FontSize_400,
                            },
                            selection = {Selectable = false},
                        }
                    ),
                    PriceContainer = React.createElement(
                        View,
                        {tag = "row align-y-center gap-xsmall auto-xy", LayoutOrder = 2},
                        {
                            RobuxIcon = React.createElement(
                                Foundation.Icon,
                                {
                                    LayoutOrder = 1,
                                    name = Enums.IconName.Robux,
                                    variant = Enums.IconVariant.Regular,
                                    size = Enums.IconSize.Medium,
                                    style = v1.Color.Content.Default,
                                }
                            ),
                            PriceText = React.createElement(
                                Text,
                                {
                                    tag = "auto-xy",
                                    LayoutOrder = 2,
                                    Text = NumberLocalization.localize(a1.price, v2:GetLocale()),
                                    textStyle = v1.Color.Content.Default,
                                    fontStyle = {
                                        Font = v1.Typography.LabelMedium.Font,
                                        FontSize = v1.FontSize.FontSize_400,
                                    },
                                    selection = {Selectable = false},
                                }
                            ),
                        }
                    ),
                }
            ),
        }
    ))
end))