-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceShop.InExperienceShop.Components.ItemDetails.ItemDetailsView
-- Decompile time: 12.80 ms

local InExperienceShop = script:FindFirstAncestor("InExperienceShop")
local Parent = InExperienceShop.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local VerifiedBadges = require(Parent.VerifiedBadges)
local useLocalization = require(Parent.Localization).Hooks.useLocalization

require(InExperienceShop.Types)

local formatPrice = require(InExperienceShop.Utils.formatPrice)
local View = Foundation.View
local Text = Foundation.Text
local Image = Foundation.Image
local Icon = Foundation.Icon
local Button = Foundation.Button
local IconButton = Foundation.IconButton
local Divider = Foundation.Divider
local Menu = Foundation.Menu
local ButtonVariant = Foundation.Enums.ButtonVariant
local IconName = Foundation.Enums.IconName
local InputSize = Foundation.Enums.InputSize
local IconSize = Foundation.Enums.IconSize
local FillBehavior = Foundation.Enums.FillBehavior
local PopoverSide = Foundation.Enums.PopoverSide
local PopoverAlign = Foundation.Enums.PopoverAlign
local Constants = require(InExperienceShop.Constants)
local shopOverflowConstants = require(InExperienceShop.Components.Shared.shopOverflowConstants)

require(InExperienceShop.Hooks.useShopReportOverflow)

local OVERFLOW_ICON = shopOverflowConstants.OVERFLOW_ICON
local REPORT_ICON = shopOverflowConstants.REPORT_ICON
local REPORT_MENU_ITEM_ID = shopOverflowConstants.REPORT_MENU_ITEM_ID
local u64 = {
    owned = "Feature.Catalog.Label.Owned",
    buy = "Feature.Catalog.Action.Buy",
    try = "Feature.Catalog.Action.Try",
    total = "Feature.Catalog.Label.TotalUnformatted",
    category = "Feature.Catalog.Label.Category",
    updated = "Feature.GameDetails.Label.Updated",
    report = "Feature.Catalog.Action.Report",
    noDescription = "Feature.InExperienceShop.Label.NoDescription",
}

local function CreatorRow(a1) -- Line: 86; upvalues: VerifiedBadges (val), React (val), Text (val); types: a1: table
    local creator = a1.creator
    return React.createElement(
        Text,
        {
            tag = "size-full-0 auto-y text-body-large text-align-x-left text-truncate-end content-muted",
            testId = "ItemDetailsView_CreatorRow",
            Text = if not creator.hasVerifiedBadge then
                creator.name
            else
                creator.name .. VerifiedBadges.emoji.verified,
            LayoutOrder = a1.LayoutOrder,
        }
    )
end

local function DetailRow(a1) -- Line: 98; upvalues: React (val), View (val), Text (val); types: a1: table
    return React.createElement(
        View,
        {
            tag = "row flex-x-between align-y-center size-full-0 auto-y padding-y-medium",
            LayoutOrder = a1.LayoutOrder,
        },
        {
            Label = React.createElement(
                Text,
                {
                    tag = "auto-xy text-body-medium content-muted",
                    LayoutOrder = 1,
                    Text = a1.label,
                }
            ),
            Value = React.createElement(
                Text,
                {
                    tag = "auto-xy text-caption-large content-emphasis",
                    LayoutOrder = 2,
                    Text = a1.value,
                }
            ),
        }
    )
end

return function(a1)
    -- Line: 120
    -- upvalues: useLocalization (val), u64 (val), React (val), DetailRow (val), Divider (val), View (val), Text (val)
    -- upvalues: CreatorRow (val), Icon (val), Constants (val), IconSize (val), formatPrice (val)
    -- upvalues: REPORT_MENU_ITEM_ID (val), REPORT_ICON (val), Menu (val), InputSize (val), PopoverSide (val)
    -- upvalues: PopoverAlign (val), IconButton (val), OVERFLOW_ICON (val), ButtonVariant (val), Button (val)
    -- upvalues: FillBehavior (val), Image (val), IconName (val)
    -- types: a1: table
    local v1
    local v2 = useLocalization(u64)
    local description = if a1.description == nil then
        v2.noDescription
    else
        if a1.description == "" then v2.noDescription else a1.description
    local v3 = a1.isOwned == true
    local v4 = a1.isBuyDisabled == true
    local v5 = a1.price ~= nil
    local isCompact = a1.isCompact
    local v6 = {
        Category = React.createElement(
            DetailRow,
            {LayoutOrder = 1, label = v2.category, value = a1.categoryLabel}
        ),
        CategoryDivider = React.createElement(
            Divider,
            {LayoutOrder = 2}
        ),
    }

    if a1.updated ~= nil and a1.updated ~= "" then
        v6.Updated = React.createElement(
            DetailRow,
            {LayoutOrder = 3, label = v2.updated, value = a1.updated}
        )
        v6.UpdatedDivider = React.createElement(
            Divider,
            {LayoutOrder = 4}
        )
    end

    local v7 = false

    if a1.creator ~= nil then
        v7 = false

        if a1.creator.name ~= nil then
            v7 = a1.creator.name ~= ""
        end
    end

    local v8 = React.createElement(
        View,
        {tag = "col gap-xxsmall size-full-0 auto-y", LayoutOrder = 1},
        {
            Name = React.createElement(
                Text,
                {
                    tag = "size-full-0 auto-y text-heading-small text-align-x-left text-truncate-end content-emphasis",
                    LayoutOrder = 1,
                    Text = a1.name,
                }
            ),
            Creator = if not v7 then
                nil
            else
                React.createElement(
                    CreatorRow,
                    {LayoutOrder = 2, creator = a1.creator}
                ),
        }
    )
    local v9 = React.createElement(
        Text,
        {
            tag = "size-full-0 auto-y text-body-medium text-wrap text-align-x-left content-default",
            LayoutOrder = 2,
            Text = description,
        }
    )
    local v10 = React.createElement(
        View,
        {tag = "col size-full-0 auto-y", LayoutOrder = 3},
        v6
    )
    local v11 = React.createElement(
        View,
        {tag = "row flex-x-between align-y-center size-full-0 auto-y", LayoutOrder = 2},
        {
            TotalLabel = React.createElement(
                Text,
                {
                    tag = "auto-xy text-title-medium content-emphasis",
                    LayoutOrder = 1,
                    Text = v2.total,
                }
            ),
            Price = if not v5 then
                nil
            else
                React.createElement(
                    View,
                    {tag = "row align-y-center gap-xsmall auto-xy", LayoutOrder = 2},
                    {
                        RobuxIcon = React.createElement(
                            Icon,
                            {
                                LayoutOrder = 1,
                                name = Constants.ROBUX_ICON,
                                size = IconSize.Small,
                            }
                        ),
                        PriceLabel = React.createElement(
                            Text,
                            {
                                tag = "auto-xy text-body-medium content-default",
                                LayoutOrder = 2,
                                Text = formatPrice(a1.price),
                            }
                        ),
                    }
                ),
        }
    )
    local v12 = {}

    if a1.isReportingEnabled then
        table.insert(
            v12,
            {id = REPORT_MENU_ITEM_ID, icon = REPORT_ICON, text = v2.report}
        )
    end

    local v13 = if not a1.isReportingEnabled then
        React.createElement(
            IconButton,
            {
                LayoutOrder = 3,
                testId = "ItemDetailsView_OverflowButton",
                icon = OVERFLOW_ICON,
                size = InputSize.Medium,
                variant = ButtonVariant.Standard,
                onActivated = a1.onOverflowActivated,
            }
        )
    else
        React.createElement(
            Menu,
            {
                LayoutOrder = 3,
                testId = "ItemDetailsView_OverflowMenu",
                isOpen = a1.isOverflowMenuOpen,
                items = v12,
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
                        testId = "ItemDetailsView_OverflowButton",
                        icon = OVERFLOW_ICON,
                        size = InputSize.Medium,
                        variant = ButtonVariant.Standard,
                        onActivated = a1.onOverflowActivated,
                    }
                ),
            }
        )
    local createElement_15 = React.createElement
    local v14 = {}
    local createElement_16 = React.createElement
    local v15 = {LayoutOrder = 1}
    local owned = if not v3 then v2.buy else v2.owned
    v15.text = owned
    local Standard = if not v3 then ButtonVariant.Emphasis else ButtonVariant.Standard
    v15.variant = Standard
    v15.size = InputSize.Medium
    v15.fillBehavior = FillBehavior.Fill
    local v16 = v3 or v4 or a1.isActionDisabled == true
    v15.isDisabled = v16
    v15.onActivated = a1.onBuyActivated
    v14.Buy = createElement_16(Button, v15)

    if not a1.showTry or v3 then
        v1 = nil
    else
        local createElement_17 = React.createElement
        v15 = {
            LayoutOrder = 2,
            text = v2.try,
            variant = ButtonVariant.Standard,
            size = InputSize.Medium,
            fillBehavior = FillBehavior.Fill,
        }
        local onTryActivated = a1.onTryActivated
            or function() -- Line: 276
            end
        v15.onActivated = onTryActivated
        v15.isLoading = a1.isActionLoading
        v16 = false

        if a1.isActionDisabled == true then
            v16 = a1.isActionLoading ~= true
        end

        v15.isDisabled = v16
        v1 = createElement_17(Button, v15)
    end

    v14.Try = v1
    v14.Overflow = v13
    local v17 = createElement_15(
        View,
        {tag = "row align-y-center gap-small size-full-0 auto-y", LayoutOrder = 3},
        v14
    )
    local v18 = React.createElement(
        View,
        {
            tag = "col gap-medium size-full-0 auto-y padding-x-large padding-y-medium",
            LayoutOrder = if not isCompact then 2 else 3,
        },
        {
            TopDivider = React.createElement(
                Divider,
                {LayoutOrder = 1}
            ),
            TotalRow = v11,
            ActionRow = v17,
        }
    )

    return React.createElement(
        View,
        {
            tag = "col size-full",
            testId = "ItemDetailsView",
            onAbsoluteSizeChanged = a1.onAbsoluteSizeChanged,
        },
        {
            TopBarRow = React.createElement(
                View,
                {
                    tag = "row align-y-center size-full-0 auto-y padding-x-medium padding-top-medium",
                    LayoutOrder = 1,
                },
                {
                    BackButton = React.createElement(
                        IconButton,
                        {
                            isCircular = true,
                            LayoutOrder = 1,
                            testId = "ItemDetailsView_BackButton",
                            icon = IconName.ChevronLargeLeft,
                            size = InputSize.Medium,
                            variant = ButtonVariant.Utility,
                            onActivated = a1.onClose,
                        }
                    ),
                }
            ),
            Body = if not isCompact then
                React.createElement(
                    View,
                    {tag = "row align-y-top fill size-full-0", LayoutOrder = 2},
                    {
                        LeftPane = React.createElement(
                            View,
                            {
                                tag = "col fill gap-large size-full padding-x-xlarge padding-y-large",
                                LayoutOrder = 1,
                            },
                            {TitleBlock = v8, Description = v9, DetailsList = v10}
                        ),
                        RightPane = React.createElement(
                            View,
                            {tag = "col", LayoutOrder = 2, Size = UDim2.new(0, 236, 1, 0)},
                            {
                                Preview = React.createElement(
                                    View,
                                    {tag = "fill size-full-0 padding-large", LayoutOrder = 1},
                                    {
                                        Thumbnail = React.createElement(
                                            Image,
                                            {
                                                tag = "size-full radius-medium",
                                                Image = a1.thumbnail,
                                                ScaleType = Enum.ScaleType.Fit,
                                            }
                                        ),
                                    }
                                ),
                                BuyBar = v18,
                            }
                        ),
                    }
                )
            else
                React.createElement(
                    View,
                    {tag = "col fill size-full-0", LayoutOrder = 2},
                    {
                        Preview = React.createElement(
                            View,
                            {
                                tag = "col align-x-center size-full-0 auto-y padding-x-xlarge padding-bottom-medium padding-top-large",
                                LayoutOrder = 1,
                            },
                            {
                                Thumbnail = React.createElement(
                                    Image,
                                    {
                                        tag = "radius-medium",
                                        Size = UDim2.fromOffset(180, 180),
                                        Image = a1.thumbnail,
                                        ScaleType = Enum.ScaleType.Fit,
                                    }
                                ),
                            }
                        ),
                        Info = React.createElement(
                            View,
                            {
                                tag = "col fill gap-large size-full-0 padding-x-xlarge padding-bottom-large",
                                LayoutOrder = 2,
                            },
                            {TitleBlock = v8, Description = v9, DetailsList = v10}
                        ),
                        BuyBar = v18,
                    }
                ),
        }
    )
end