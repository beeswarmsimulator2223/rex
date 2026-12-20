-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceShop.InExperienceShop.Components.TopBar
-- Decompile time: 8.13 ms

local InExperienceShop = script:FindFirstAncestor("InExperienceShop")
local Parent = InExperienceShop.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local shopOverflowConstants = require(InExperienceShop.Components.Shared.shopOverflowConstants)
local FFlagEnableContentPersonalizationForExperienceShop = require(InExperienceShop.Flags.FFlagEnableContentPersonalizationForExperienceShop)
local FFlagUseAccountSettingsVlopKey = require(InExperienceShop.Flags.FFlagUseAccountSettingsVlopKey)
local FFlagAlignSideSheetWindowCloseRight = require(Parent.SharedFlags).FFlagAlignSideSheetWindowCloseRight
local View = Foundation.View
local Text = Foundation.Text
local IconButton = Foundation.IconButton
local Menu = Foundation.Menu
local IconName = Foundation.Enums.IconName
local IconVariant = Foundation.Enums.IconVariant
local InputSize = Foundation.Enums.InputSize
local ButtonVariant = Foundation.Enums.ButtonVariant
local PopoverSide = Foundation.Enums.PopoverSide
local PopoverAlign = Foundation.Enums.PopoverAlign
local Chip = Foundation.Chip
local ChipSize = Foundation.Enums.ChipSize
local ChipVariant = Foundation.Enums.ChipVariant
local OVERFLOW_ICON = shopOverflowConstants.OVERFLOW_ICON
local REPORT_ICON = shopOverflowConstants.REPORT_ICON
local REPORT_MENU_ITEM_ID = shopOverflowConstants.REPORT_MENU_ITEM_ID
local CONTENT_PERSONALIZATION_MENU_ITEM_ID = shopOverflowConstants.CONTENT_PERSONALIZATION_MENU_ITEM_ID
local CONTENT_PERSONALIZATION_ICON = shopOverflowConstants.CONTENT_PERSONALIZATION_ICON
local u60 = {
    title = "Feature.Avatar.Action.Shop",
    report = "Feature.Catalog.Action.Report",
    contentPersonalization = if not FFlagUseAccountSettingsVlopKey then
        "Feature.InExperienceShop.Label.ContentPersonalization"
    else
        "Feature.AccountSettings.Heading.Tab.PersonalizedRecommendations",
}

return function(a1)
    -- Line: 67
    -- upvalues: useLocalization (val), u60 (val), REPORT_MENU_ITEM_ID (val), REPORT_ICON (val)
    -- upvalues: FFlagEnableContentPersonalizationForExperienceShop (val), CONTENT_PERSONALIZATION_MENU_ITEM_ID (val)
    -- upvalues: CONTENT_PERSONALIZATION_ICON (val), React (val), View (val), FFlagAlignSideSheetWindowCloseRight (val)
    -- upvalues: IconButton (val), IconName (val), InputSize (val), ButtonVariant (val), Menu (val), PopoverSide (val)
    -- upvalues: PopoverAlign (val), OVERFLOW_ICON (val), Text (val), Chip (val), IconName (val), IconVariant (val)
    -- upvalues: ChipSize (val), ChipVariant (val)
    -- types: a1: table
    local v1
    local v2 = useLocalization(u60)
    local v3 = {}

    if a1.isReportingEnabled then
        table.insert(
            v3,
            {id = REPORT_MENU_ITEM_ID, icon = REPORT_ICON, text = v2.report}
        )
    end

    if FFlagEnableContentPersonalizationForExperienceShop and a1.isContentPersonalizationEnabled then
        table.insert(
            v3,
            {
                id = CONTENT_PERSONALIZATION_MENU_ITEM_ID,
                icon = CONTENT_PERSONALIZATION_ICON,
                text = v2.contentPersonalization,
            }
        )
    end

    local isReportingEnabled = a1.isReportingEnabled

    if FFlagEnableContentPersonalizationForExperienceShop and a1.isContentPersonalizationEnabled then
        isReportingEnabled = true
    end

    local v4 = React.createElement(
        View,
        {
            tag = "auto-xy padding-top-xxsmall",
            LayoutOrder = if not FFlagAlignSideSheetWindowCloseRight then 1 else 4,
        },
        {
            CloseButton = React.createElement(
                IconButton,
                {
                    isCircular = false,
                    icon = IconName.X,
                    size = InputSize.Medium,
                    variant = ButtonVariant.Utility,
                    onActivated = a1.onClose,
                }
            ),
        }
    )
    local v5 = if not isReportingEnabled then
        nil
    else
        React.createElement(
            Menu,
            {
                LayoutOrder = 2,
                testId = "TopBar_OverflowMenu",
                isOpen = a1.isOverflowMenuOpen,
                items = v3,
                size = InputSize.Medium,
                side = PopoverSide.Top,
                align = PopoverAlign.End,
                onPressedOutside = a1.onOverflowMenuClosed,
                onActivated = a1.onMenuItemActivated,
            },
            {
                Trigger = React.createElement(
                    IconButton,
                    {
                        isCircular = false,
                        testId = "TopBar_OverflowButton",
                        icon = OVERFLOW_ICON,
                        size = InputSize.Medium,
                        variant = ButtonVariant.Utility,
                        onActivated = a1.onOverflowActivated,
                    }
                ),
            }
        )
    local createElement_5 = React.createElement
    local v6 = {}
    local createElement_6 = React.createElement
    local v7 = {CloseButtonContainer = if not FFlagAlignSideSheetWindowCloseRight then v4 else nil}
    local createElement_7 = React.createElement
    local v8 = {
        tag = "size-0-1000 auto-x text-heading-small text-align-y-center content-emphasis",
        LayoutOrder = 2,
        Text = v2.title,
    }
    v7.Title = createElement_7(Text, v8)
    v6.Leading = createElement_6(
        View,
        {tag = "row align-y-center gap-small auto-xy", LayoutOrder = 1},
        v7
    )
    local createElement_8 = React.createElement
    v7 = {}

    if not a1.showOfferChip then
        v1 = nil
    else
        local createElement_9 = React.createElement
        v8 = {LayoutOrder = 1, testId = "OfferChip", text = a1.offerChipText}
        local v9 = {}
        local Tag = a1.offerChipIcon and IconName[a1.offerChipIcon] or IconName.Tag
        v9.iconName = Tag
        v9.iconVariant = IconVariant.Filled
        v8.leading = v9
        v8.size = ChipSize.Small
        v8.variant = ChipVariant.Standard
        v8.onActivated = a1.onOfferChipActivated
        v1 = createElement_9(Chip, v8)
    end

    v7.OfferChip = v1
    v7.Overflow = v5
    v7.SearchButton = React.createElement(
        IconButton,
        {
            isCircular = false,
            LayoutOrder = 3,
            testId = "SearchButton",
            icon = IconName.MagnifyingGlass,
            size = InputSize.Medium,
            variant = ButtonVariant.Utility,
            onActivated = a1.onSearchOpen,
        }
    )
    v7.CloseButtonContainer = if not FFlagAlignSideSheetWindowCloseRight then nil else v4
    v6.Trailing = createElement_8(
        View,
        {tag = "row align-y-center gap-small auto-xy", LayoutOrder = 3},
        v7
    )

    return createElement_5(
        View,
        {
            tag = "row flex-between align-y-center size-full-1200 padding-x-xlarge radius-medium bg-surface-0",
        },
        v6
    )
end