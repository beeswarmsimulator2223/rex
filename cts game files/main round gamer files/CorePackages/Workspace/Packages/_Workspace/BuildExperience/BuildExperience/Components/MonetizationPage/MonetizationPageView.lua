-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.MonetizationPage.MonetizationPageView
-- Decompile time: 110.18 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local Foundation = require(Parent.Foundation)
local FoundationCloudAssets = require(Parent.FoundationCloudAssets)
local React = require(Parent.React)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local LocalizationStrings = require(BuildExperience.LocalizationStrings)
local OverflowMenuPageShell = require(BuildExperience.Components.BuildPillMenu.OverflowMenuPageShell)
local ChatActions = require(BuildExperience.Components.Chat.ChatActions)
local FFlagBuildExperienceMonetizationNativeUI = require(BuildExperience.Flags.FFlagBuildExperienceMonetizationNativeUI)
local FFlagBuildExperienceMonetizationMultiKind = require(BuildExperience.Flags.FFlagBuildExperienceMonetizationMultiKind)
local FFlagBuildCheckGamePermissions = require(BuildExperience.Flags.FFlagBuildCheckGamePermissions)
local FFlagBuildExperienceDeveloperProductContext = require(BuildExperience.Flags.FFlagBuildExperienceDeveloperProductContext)
local FFlagBuildExperienceMonetizationPageFixes = require(BuildExperience.Flags.FFlagBuildExperienceMonetizationPageFixes)
local Badge = Foundation.Badge
local Button = Foundation.Button
local Dialog = Foundation.Dialog
local Icon = Foundation.Icon
local IconButton = Foundation.IconButton
local Image = Foundation.Image
local ScrollView = Foundation.ScrollView
local Text = Foundation.Text
local TextArea = Foundation.TextArea
local TextInput = Foundation.TextInput
local Toggle = Foundation.Toggle
local View = Foundation.View
local Menu = Foundation.Menu
local Skeleton = Foundation.Skeleton
local BadgeShape = Foundation.Enums.BadgeShape
local BadgeSize = Foundation.Enums.BadgeSize
local BadgeVariant = Foundation.Enums.BadgeVariant
local ButtonVariant = Foundation.Enums.ButtonVariant
local DialogSize = Foundation.Enums.DialogSize
local FillBehavior = Foundation.Enums.FillBehavior
local IconName = Foundation.Enums.IconName
local IconSize = Foundation.Enums.IconSize
local InputSize = Foundation.Enums.InputSize
local Radius = Foundation.Enums.Radius
local StateLayerAffordance = Foundation.Enums.StateLayerAffordance
local useTokens = Foundation.Hooks.useTokens
local assetId = if not FFlagBuildExperienceMonetizationNativeUI then
    nil
else
    FoundationCloudAssets.Assets["pictograms/robux"].assetId
local u100 = UDim2.new(0.3333333333333333, -8, 0, 0)

local function ProductActionsMenu(a1)
    -- Line: 200
    -- upvalues: React (val), useLocalization (val), LocalizationStrings (val), IconName (val), Menu (val)
    -- upvalues: Foundation (val), IconButton (val), InputSize (val), ButtonVariant (val)
    -- types: a1: table
    local u4, u5 = React.useState(false)
    local u10 = React.useCallback(
        function() -- Line: 202; upvalues: u5 (val)
            u5(false)
        end,
        {}
    )
    local u15 = useLocalization({archive = LocalizationStrings.ARCHIVE_GAME_ARCHIVE})

    return React.createElement(
        Menu,
        {
            testId = "monetization-product-actions-menu",
            align = Foundation.Enums.PopoverAlign.End,
            isOpen = u4,
            items = React.useMemo(
                function() -- Line: 206; upvalues: a1 (val), IconName (upval), u15 (val)
                    return {
                        {
                            id = "edit",
                            text = a1.editLabel,
                            icon = IconName.Pencil,
                            isDisabled = a1.isDisabled,
                        },
                        {
                            id = "archive",
                            isDisabled = true,
                            text = u15.archive,
                            icon = IconName.TrashCan,
                        },
                    }
                end,
                {u15.archive, a1.editLabel, a1.isDisabled}
            ),
            onActivated = function(a1_2) -- Line: 221; upvalues: u10 (val), a1 (val)
                u10()

                if a1_2 == "edit" and not a1.isDisabled then
                    a1.onEdit()
                end
            end,
            onPressedOutside = u10,
            side = Foundation.Enums.PopoverSide.Bottom,
        },
        {
            Trigger = React.createElement(
                IconButton,
                {
                    isCircular = true,
                    testId = "monetization-product-actions",
                    icon = IconName.ThreeDotsHorizontal,
                    isDisabled = a1.isDisabled,
                    onActivated = function() -- Line: 235; upvalues: u5 (val), u4 (val)
                        u5(not u4)
                    end,
                    size = InputSize.Medium,
                    variant = ButtonVariant.Utility,
                }
            ),
        }
    )
end

local function ProductCard(a1)
    -- Line: 245
    -- upvalues: useTokens (val), FFlagBuildExperienceMonetizationNativeUI (val), assetId (val), React (val), View (val)
    -- upvalues: u100 (val), StateLayerAffordance (val), FFlagBuildExperienceMonetizationMultiKind (val), Badge (val)
    -- upvalues: BadgeShape (val), BadgeSize (val), BadgeVariant (val), Image (val), Text (val), Icon (val)
    -- upvalues: IconName (val), IconSize (val)
    -- types: a1: table
    local v1
    local product = a1.product
    local v2 = useTokens()
    local image = product.image or (if not FFlagBuildExperienceMonetizationNativeUI then nil else assetId)
    local identity = product.identity or product.id
    local createElement = React.createElement
    local v3 = {
        tag = "col auto-y radius-medium",
        LayoutOrder = a1.LayoutOrder,
        onActivated = a1.onActivated,
    }
    v3.selection = {Selectable = true}
    v3.Size = if a1.tileWidth == nil then u100 else UDim2.new(0, a1.tileWidth, 0, 0)
    v3.stateLayer = {affordance = StateLayerAffordance.None}
    v3.testId = ("monetization-product-%*"):format(identity)
    local v4 = {}
    local createElement_2 = React.createElement
    local v5 = {LayoutOrder = 1, aspectRatio = 1}
    local v6 = if a1.tileWidth == nil then
        if not FFlagBuildExperienceMonetizationNativeUI then
            if not FFlagBuildExperienceMonetizationMultiKind then
                UDim2.new(1, 0, 0, 109)
            else
                UDim2.fromScale(1, 0)
        else
            if FFlagBuildExperienceMonetizationMultiKind then
                if not FFlagBuildExperienceMonetizationMultiKind then
                    UDim2.new(1, 0, 0, 109)
                else
                    UDim2.fromScale(1, 0)
            else
                UDim2.fromOffset(v2.Size.Size_2800, v2.Size.Size_2800)
    else
        UDim2.fromOffset(a1.tileWidth, a1.tileWidth)
    v5.Size = v6
    v5.tag = if a1.tileWidth == nil then
        "radius-medium clip bg-surface-200"
    else
        "radius-medium clip bg-shift-200"
    v6 = {
        SaleStatus = if product.saleStatus == nil then
            nil
        else
            if FFlagBuildExperienceMonetizationMultiKind or not FFlagBuildExperienceMonetizationNativeUI then
                React.createElement(
                    Badge,
                    {
                        ZIndex = 2,
                        Position = UDim2.fromOffset(v2.Gap.Small, v2.Gap.Small),
                        shape = BadgeShape.Pill,
                        size = BadgeSize.Small,
                        text = product.saleStatus,
                        testId = ("monetization-product-sale-status-%*"):format(identity),
                        variant = BadgeVariant.OverMedia,
                    }
                )
            else
                if product.isForSale ~= true then
                    nil
                else
                    React.createElement(
                        Badge,
                        {
                            ZIndex = 2,
                            Position = UDim2.fromOffset(v2.Gap.Small, v2.Gap.Small),
                            shape = BadgeShape.Pill,
                            size = BadgeSize.Small,
                            text = product.saleStatus,
                            testId = ("monetization-product-sale-status-%*"):format(identity),
                            variant = BadgeVariant.OverMedia,
                        }
                    ),
    }

    if image == nil then
        v1 = nil
    else
        local createElement_4 = React.createElement
        local v7 = {Image = image}
        v7.imageStyle = if not FFlagBuildExperienceMonetizationNativeUI then
            nil
        else
            if product.image ~= nil then nil else v2.Color.Content.Emphasis
        v7.ScaleType = Enum.ScaleType.Fit
        v7.tag = if not FFlagBuildExperienceMonetizationNativeUI then "size-full" else "size-full radius-medium"
        v7.testId = ("monetization-product-image-%*"):format(identity)
        v1 = createElement_4(Image, v7)
    end

    v6.Image = v1
    v4.Media = createElement_2(View, v5, v6)
    v4.Title = React.createElement(
        Text,
        {
            LayoutOrder = 2,
            Text = product.name,
            sizeConstraint = if not FFlagBuildExperienceMonetizationNativeUI then
                nil
            else
                {
                    MaxSize = Vector2.new(v2.Size.Size_2800, v2.Size.Size_1000 + v2.Gap.Small),
                },
            tag = {
                ["size-full-0 auto-y padding-top-small text-title-medium text-align-x-left text-truncate-end content-emphasis"] = true,
                ["text-wrap"] = FFlagBuildExperienceMonetizationNativeUI,
            },
            testId = if not FFlagBuildExperienceMonetizationNativeUI then
                nil
            else
                ("monetization-product-title-%*"):format(identity),
        }
    )
    v4.Kind = if not FFlagBuildExperienceMonetizationMultiKind
        or product.kind == nil or a1.tileWidth ~= nil then
        nil
    else
        React.createElement(
            Text,
            {
                LayoutOrder = 3,
                tag = "size-full-0 auto-y padding-top-xsmall text-body-small text-wrap text-align-x-left content-muted",
                Text = product.kind,
                testId = ("monetization-product-kind-%*"):format(identity),
            }
        )
    local createElement_7 = React.createElement
    v5 = {
        LayoutOrder = 4,
        sizeConstraint = if not FFlagBuildExperienceMonetizationNativeUI then
            nil
        else
            {MaxSize = Vector2.new(v2.Size.Size_2800, (1 / 0))},
        tag = {
            ["row align-y-center gap-xsmall size-full-0 auto-y"] = true,
            ["padding-top-xsmall"] = FFlagBuildExperienceMonetizationNativeUI,
        },
    }
    v6 = {
        Kind = if FFlagBuildExperienceMonetizationNativeUI or product.kind == nil then
            nil
        else
            React.createElement(
                Text,
                {
                    LayoutOrder = 1,
                    tag = "auto-xy text-body-medium content-default",
                    Text = product.kind,
                }
            ),
    }
    v6.PriceIcon = if not FFlagBuildExperienceMonetizationMultiKind then
        React.createElement(
            Icon,
            {LayoutOrder = 2, name = IconName.Robux, size = IconSize.Small}
        )
    else
        if product.showRobuxIcon == false then
            nil
        else
            React.createElement(
                Icon,
                {LayoutOrder = 2, name = IconName.Robux, size = IconSize.Small}
            )
    v6.Price = React.createElement(
        Text,
        {
            LayoutOrder = 3,
            Text = product.price,
            tag = if not FFlagBuildExperienceMonetizationNativeUI then
                "auto-xy text-body-medium content-default"
            else
                "fill auto-y text-body-medium text-wrap text-align-x-left content-default",
        }
    )
    v6.Spacer = if FFlagBuildExperienceMonetizationNativeUI then
        nil
    else
        React.createElement(
            View,
            {LayoutOrder = 4, tag = "fill"}
        )
    v6.Age = if FFlagBuildExperienceMonetizationNativeUI or product.age == nil then
        nil
    else
        React.createElement(
            Text,
            {
                LayoutOrder = 5,
                tag = "auto-xy text-body-medium content-default",
                Text = product.age,
            }
        )
    v4.Metadata = createElement_7(View, v5, v6)

    return createElement(View, v3, v4)
end

local function ProductRow(a1) -- Line: 383; upvalues: React (val), ProductCard (val), View (val); types: a1: table
    local v1
    local v2 = {}

    for i = a1.startIndex, (math.min(a1.startIndex + 2, #a1.products)) do
        v1 = a1.products[i]
        local identity = v1.identity

        if not identity then
            identity = v1.id
        end

        v2[identity] = (React.createElement(
            ProductCard,
            {
                LayoutOrder = i - a1.startIndex + 1,
                product = v1,
                onActivated = function() -- Line: 391; upvalues: a1 (val), identity (val)
                    a1.onProductActivated(identity)
                end,
            }
        ))
    end

    return React.createElement(
        View,
        {tag = "row gap-medium size-full-0 auto-y", LayoutOrder = a1.LayoutOrder},
        v2
    )
end

local function OptionRow(a1)
    -- Line: 414
    -- upvalues: React (val), View (val), FFlagBuildExperienceMonetizationNativeUI (val), Text (val), Toggle (val)
    -- upvalues: InputSize (val)
    -- types: a1: table
    return React.createElement(
        View,
        {
            tag = "row align-y-center gap-large size-full-0 auto-y padding-x-large padding-y-medium",
            LayoutOrder = a1.LayoutOrder,
        },
        {
            Copy = React.createElement(
                View,
                {
                    LayoutOrder = 1,
                    tag = if not FFlagBuildExperienceMonetizationNativeUI then
                        "col fill gap-xxsmall auto-y"
                    else
                        "col fill gap-xsmall auto-y",
                },
                {
                    Title = React.createElement(
                        Text,
                        {
                            LayoutOrder = 1,
                            Text = a1.title,
                            tag = {
                                ["size-full-0 auto-y text-title-medium text-align-x-left content-emphasis"] = true,
                                ["text-wrap"] = FFlagBuildExperienceMonetizationNativeUI,
                            },
                        }
                    ),
                    Description = React.createElement(
                        Text,
                        {
                            LayoutOrder = 2,
                            tag = "size-full-0 auto-y text-body-medium text-wrap text-align-x-left content-default",
                            Text = a1.description,
                        }
                    ),
                    Supporting = if a1.supportingText == nil then
                        nil
                    else
                        React.createElement(
                            Text,
                            {
                                LayoutOrder = 3,
                                tag = "size-full-0 auto-y text-body-small text-wrap text-align-x-left content-muted",
                                Text = a1.supportingText,
                            }
                        ),
                }
            ),
            Toggle = React.createElement(
                Toggle,
                {
                    LayoutOrder = 2,
                    label = "",
                    isChecked = a1.isChecked,
                    isDisabled = a1.isDisabled,
                    onActivated = a1.onActivated,
                    size = InputSize.Medium,
                    testId = a1.testId,
                }
            ),
        }
    )
end

local function OptionsStatusContent(a1)
    -- Line: 458
    -- upvalues: React (val), Text (val), View (val), Button (val), InputSize (val), ButtonVariant (val)
    -- types: a1: table
    if a1.optionsLoadStatus == "NotReady" then
        return React.createElement(
            Text,
            {
                tag = "size-full-0 auto-y padding-large text-body-medium text-align-x-center content-muted",
                testId = "monetization-options-loading",
                Text = a1.labels.loading,
            }
        )
    end

    if a1.optionsLoadStatus == "Failed" then
        return React.createElement(
            View,
            {
                tag = "col align-x-center gap-medium size-full-0 auto-y padding-large",
                testId = "monetization-options-error",
            },
            {
                Message = React.createElement(
                    Text,
                    {
                        LayoutOrder = 1,
                        tag = "size-full-0 auto-y text-body-medium text-wrap text-align-x-center content-default",
                        Text = a1.labels.optionsLoadError,
                    }
                ),
                Retry = React.createElement(
                    Button,
                    {
                        LayoutOrder = 2,
                        onActivated = a1.onRetryOptions,
                        size = InputSize.Medium,
                        text = a1.labels.retry,
                        variant = ButtonVariant.Standard,
                    }
                ),
            }
        )
    end

    return nil
end

local function OptionsContent(a1)
    -- Line: 490
    -- upvalues: OptionsStatusContent (val), ButtonVariant (val), React (val), View (val), Text (val)
    -- upvalues: FFlagBuildExperienceMonetizationNativeUI (val), OptionRow (val), Dialog (val), DialogSize (val)
    -- types: a1: table
    local v1 = OptionsStatusContent(a1)

    if v1 ~= nil then
        return v1
    end

    local managedPricingSupportingText = a1.managedPricingSupportingText
        or (if a1.managedPricingState ~= "Mixed" then
            if a1.managedPricingState ~= "Unavailable" then nil else a1.labels.unavailable
        else
            a1.labels.mixed)
    local v2 = {
        actions = {
            {
                isDisabled = false,
                text = a1.labels.agree,
                variant = ButtonVariant.Emphasis,
                onActivated = a1.onConfirmManagedPricing,
                isLoading = a1.isOptionsManagedPricingPending,
            },
            {
                isLoading = false,
                text = a1.labels.cancel,
                variant = ButtonVariant.Standard,
                onActivated = a1.onCancelManagedPricing,
                isDisabled = a1.isOptionsManagedPricingPending,
            },
        },
    }
    local createElement = React.createElement
    local v3 = {
        Permission = if a1.canMonetize then
            nil
        else
            React.createElement(
                Text,
                {
                    LayoutOrder = 1,
                    tag = "size-full-0 auto-y padding-medium text-body-medium text-wrap radius-medium bg-surface-100 content-default",
                    Text = a1.labels.permissionDenied,
                }
            ),
    }
    v3.Pricing = React.createElement(
        View,
        {LayoutOrder = 2, tag = "col gap-large size-full-0 auto-y"},
        {
            Header = React.createElement(
                View,
                {LayoutOrder = 1, tag = "col gap-xsmall size-full-0 auto-y"},
                {
                    Title = React.createElement(
                        Text,
                        {
                            LayoutOrder = 1,
                            Text = a1.labels.pricingOptions,
                            tag = {
                                ["size-full-0 auto-y text-title-large text-align-x-left content-emphasis"] = true,
                                ["text-wrap"] = FFlagBuildExperienceMonetizationNativeUI,
                            },
                        }
                    ),
                    Description = React.createElement(
                        Text,
                        {
                            LayoutOrder = 2,
                            Text = a1.labels.pricingOptionsDescription,
                            tag = {
                                ["size-full-0 auto-y text-body-small text-align-x-left content-default"] = true,
                                ["text-wrap"] = FFlagBuildExperienceMonetizationNativeUI,
                            },
                        }
                    ),
                }
            ),
            Rows = React.createElement(
                View,
                {
                    LayoutOrder = 2,
                    tag = "col size-full-0 auto-y stroke-standard stroke-default radius-large clip",
                },
                {
                    ManagedPricing = React.createElement(
                        OptionRow,
                        {
                            LayoutOrder = 1,
                            testId = "monetization-managed-pricing",
                            description = a1.labels.managedPricingDescription,
                            isChecked = a1.managedPricingState == "AllOn",
                            isDisabled = not a1.canChangeManagedPricing or a1.isOptionsManagedPricingPending,
                            onActivated = a1.onManagedPricingChanged,
                            supportingText = managedPricingSupportingText,
                            title = a1.labels.managedPricing,
                        }
                    ),
                    Error = if a1.managedPricingError == nil then
                        nil
                    else
                        React.createElement(
                            Text,
                            {
                                LayoutOrder = 2,
                                tag = "size-full-0 auto-y padding-x-large padding-bottom-medium text-body-small text-wrap content-alert",
                                Text = a1.managedPricingError,
                            }
                        ),
                }
            ),
        }
    )
    v3.Shop = React.createElement(
        View,
        {LayoutOrder = 3, tag = "col gap-large size-full-0 auto-y"},
        {
            Header = React.createElement(
                Text,
                {
                    LayoutOrder = 1,
                    Text = a1.labels.shopUI,
                    tag = {
                        ["size-full-0 auto-y text-title-large text-align-x-left content-emphasis"] = true,
                        ["text-wrap"] = FFlagBuildExperienceMonetizationNativeUI,
                    },
                }
            ),
            Rows = React.createElement(
                View,
                {
                    LayoutOrder = 2,
                    tag = "col size-full-0 auto-y stroke-standard stroke-default radius-large clip",
                },
                {
                    ShopButton = React.createElement(
                        OptionRow,
                        {
                            LayoutOrder = 1,
                            testId = "monetization-shop-button",
                            description = a1.labels.shopButtonDescription,
                            isChecked = a1.shopButtonEnabled,
                            isDisabled = not a1.canMonetize or a1.isShopButtonPending,
                            onActivated = a1.onShopButtonChanged,
                            title = a1.labels.shopButton,
                        }
                    ),
                    Error = if a1.shopButtonError == nil then
                        nil
                    else
                        React.createElement(
                            Text,
                            {
                                LayoutOrder = 2,
                                tag = "size-full-0 auto-y padding-x-large padding-bottom-medium text-body-small text-wrap content-alert",
                                Text = a1.shopButtonError,
                            }
                        ),
                }
            ),
        }
    )
    v3.Acknowledgement = if not a1.showManagedPricingAcknowledgement then
        nil
    else
        React.createElement(
            Dialog.Root,
            {
                disablePortal = a1.disableDialogPortal == true,
                hasBackdrop = a1.disableDialogPortal ~= true,
                size = DialogSize.Small,
            },
            {
                Title = React.createElement(
                    Dialog.Title,
                    {LayoutOrder = 1, text = a1.labels.acknowledgementTitle}
                ),
                Content = React.createElement(
                    Dialog.Content,
                    {LayoutOrder = 2},
                    {
                        Description = React.createElement(
                            Dialog.Text,
                            {Text = a1.labels.acknowledgementDescription}
                        ),
                    }
                ),
                Actions = React.createElement(Dialog.Actions, v2),
            }
        )

    return createElement(
        View,
        {tag = "col gap-xxlarge size-full-0 auto-y padding-y-medium", testId = "monetization-options"},
        v3
    )
end

local function ProductCarousel(a1)
    -- Line: 644
    -- upvalues: useTokens (val), React (val), ProductCard (val), ScrollView (val), Foundation (val), View (val)
    -- types: a1: table
    local Size_2800 = useTokens().Size.Size_2800
    local v1 = {}
    local v2 = nil
    local v3 = nil

    for i, j in a1.products, v2, v3 do
        local identity = j.identity

        if not identity then
            identity = j.id
        end

        v1[identity] = (React.createElement(
            ProductCard,
            {
                LayoutOrder = i,
                product = j,
                tileWidth = Size_2800,
                onActivated = function() -- Line: 655; upvalues: a1 (val), identity (val)
                    a1.onProductActivated(identity)
                end,
            }
        ))
    end

    return React.createElement(
        ScrollView,
        {
            LayoutOrder = a1.LayoutOrder,
            Size = UDim2.fromScale(1, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
            testId = a1.testId,
            scroll = {
                AutomaticSize = Enum.AutomaticSize.Y,
                AutomaticCanvasSize = Enum.AutomaticSize.XY,
                CanvasSize = UDim2.new(),
                ScrollingDirection = Enum.ScrollingDirection.X,
                scrollBarVisibility = Foundation.Enums.Visibility.None,
            },
        },
        {
            Row = React.createElement(
                View,
                {tag = "row gap-medium auto-xy"},
                v1
            ),
        }
    )
end

local u136 = {}
u136.GamePass = {
    icon = IconName.Tag,
    title = LocalizationStrings.MONETIZATION_EMPTY_PASSES_TITLE,
    description = LocalizationStrings.MONETIZATION_EMPTY_PASSES_DESCRIPTION,
}
u136.DeveloperProduct = {
    icon = IconName.ShoppingCart,
    title = LocalizationStrings.MONETIZATION_EMPTY_DEVELOPER_PRODUCTS_TITLE,
    description = LocalizationStrings.MONETIZATION_EMPTY_DEVELOPER_PRODUCTS_DESCRIPTION,
}
u136.Subscription = {
    icon = IconName.CircleStar,
    title = LocalizationStrings.MONETIZATION_EMPTY_SUBSCRIPTIONS_TITLE,
    description = LocalizationStrings.MONETIZATION_EMPTY_SUBSCRIPTIONS_DESCRIPTION,
}

local function EmptyKindCard(a1)
    -- Line: 711
    -- upvalues: u136 (val), useLocalization (val), React (val), View (val), Icon (val), IconSize (val), Text (val)
    -- types: a1: table
    local v1 = u136[a1.kind]
    local v2 = useLocalization({title = v1.title, description = v1.description})

    return React.createElement(
        View,
        {
            tag = "col align-x-center gap-small size-full-0 auto-y padding-large bg-surface-0 stroke-standard stroke-default radius-large",
            LayoutOrder = a1.LayoutOrder,
            testId = ("monetization-empty-%*"):format(a1.kind),
        },
        {
            Icon = React.createElement(
                Icon,
                {LayoutOrder = 1, name = v1.icon, size = IconSize.XLarge}
            ),
            Title = React.createElement(
                Text,
                {
                    LayoutOrder = 2,
                    tag = "size-full-0 auto-y text-title-small text-wrap text-align-x-center content-emphasis",
                    Text = v2.title,
                }
            ),
            Description = React.createElement(
                Text,
                {
                    LayoutOrder = 3,
                    tag = "size-full-0 auto-y text-body-small text-wrap text-align-x-center content-default",
                    Text = v2.description,
                }
            ),
        }
    )
end

local function KindLoadingTiles(a1)
    -- Line: 743
    -- upvalues: useTokens (val), React (val), View (val), Skeleton (val), Radius (val)
    -- types: a1: table
    local v1
    local v2 = useTokens()
    local Size_2800 = v2.Size.Size_2800
    local v3 = {}

    for i = 1, 3 do
        v1 = ("tile-%*"):format(i)
        v3[v1] = (React.createElement(
            View,
            {
                tag = "col gap-small auto-y",
                LayoutOrder = i,
                Size = UDim2.fromOffset(Size_2800, 0),
            },
            {
                Media = React.createElement(
                    Skeleton,
                    {
                        LayoutOrder = 1,
                        Size = UDim2.fromOffset(Size_2800, Size_2800),
                        radius = Radius.Medium,
                    }
                ),
                Title = React.createElement(
                    Skeleton,
                    {
                        LayoutOrder = 2,
                        Size = UDim2.new(0.7, 0, 0, v2.Size.Size_400),
                        radius = Radius.Small,
                    }
                ),
                Price = React.createElement(
                    Skeleton,
                    {
                        LayoutOrder = 3,
                        Size = UDim2.new(0.4, 0, 0, v2.Size.Size_300),
                        radius = Radius.Small,
                    }
                ),
            }
        ))
    end

    return React.createElement(
        View,
        {
            tag = "row gap-medium size-full-0 auto-y clip",
            LayoutOrder = a1.LayoutOrder,
            testId = ("monetization-section-loading-%*"):format(a1.kind),
        },
        v3
    )
end

local function getKindProducts(a1, a2) -- Line: 777; types: a1: table, a2: string
    local v1 = {}

    for i, j in a1 do
        if j.productKind == a2 then
            table.insert(v1, j)
        end
    end

    return v1
end

local function EmptyKindSection(a1)
    -- Line: 793
    -- upvalues: React (val), View (val), Text (val), EmptyKindCard (val)
    -- types: a1: table
    return React.createElement(
        View,
        {
            tag = "col gap-medium size-full-0 auto-y",
            LayoutOrder = a1.LayoutOrder,
            testId = ("monetization-empty-section-%*"):format(a1.kind),
        },
        {
            Title = React.createElement(
                Text,
                {
                    LayoutOrder = 1,
                    tag = "size-full-0 auto-y text-title-large text-align-x-left content-emphasis",
                    Text = a1.label,
                    testId = ("monetization-section-title-%*"):format(a1.kind),
                }
            ),
            Card = React.createElement(
                EmptyKindCard,
                {LayoutOrder = 2, kind = a1.kind}
            ),
        }
    )
end

local function KindLoadFailure(a1)
    -- Line: 814
    -- upvalues: React (val), View (val), Text (val), Button (val), InputSize (val), ButtonVariant (val)
    -- types: a1: table
    local onRetryCatalogSource = a1.page.onRetryCatalogSource
    return React.createElement(
        View,
        {
            tag = "col gap-small size-full-0 auto-y padding-medium radius-medium bg-surface-100",
            LayoutOrder = a1.LayoutOrder,
            testId = ("monetization-catalog-source-%*"):format(a1.kind),
        },
        {
            Message = React.createElement(
                Text,
                {
                    LayoutOrder = 1,
                    tag = "size-full-0 auto-y text-body-medium text-wrap text-align-x-left content-default",
                    Text = a1.page.labels.loadErrorDescription,
                }
            ),
            Retry = if onRetryCatalogSource == nil then
                nil
            else
                React.createElement(
                    Button,
                    {
                        LayoutOrder = 2,
                        onActivated = function() -- Line: 829; upvalues: onRetryCatalogSource (val), a1 (val)
                            onRetryCatalogSource(a1.kind)
                        end,
                        size = InputSize.Medium,
                        text = a1.page.labels.retry,
                        variant = ButtonVariant.Standard,
                        testId = ("monetization-button-retry-%*"):format(a1.kind),
                    }
                ),
        }
    )
end

local function hasLoadingSource(a1) -- Line: 841; types: a1: table
    for i, j in a1 do
        if j.status == "NotReady" then
            return true
        end
    end

    return false
end

local function createEmptyKindSection(a1, a2, a3)
    -- Line: 850
    -- upvalues: React (val), EmptyKindSection (val)
    -- types: a1: table, a2: table, a3: number
    return React.createElement(
        EmptyKindSection,
        {kind = a2.kind, label = a2.label, LayoutOrder = a3}
    )
end

local function GroupedCatalogContent(a1)
    -- Line: 858
    -- upvalues: FFlagBuildExperienceMonetizationPageFixes (val), getKindProducts (val), React (val)
    -- upvalues: EmptyKindSection (val), Text (val), KindLoadingTiles (val), ProductCarousel (val)
    -- upvalues: KindLoadFailure (val), View (val)
    -- types: a1: table
    local v1 = {}
    local v2 = 0
    local v3 = {}

    if a1.catalogSources ~= nil then
        local kind_2, v4, v5, v6, v7, v8, v9, v10, v11
        local v12 = FFlagBuildExperienceMonetizationPageFixes

        if v12 then
            v10 = a1.catalogSources
            v11 = nil

            for i, j in v10, v11 do
                if j.status == "NotReady" then
                    v12 = true
                    v10 = nil
                    v11 = nil

                    for k, n in a1.catalogSources, v10, v11 do
                        kind_2 = n.kind
                        v5 = getKindProducts(a1.products, kind_2)
                        v6 = FFlagBuildExperienceMonetizationPageFixes

                        if v6 then
                            v6 = false

                            if #v5 == 0 then
                                v6 = n.status == "NotReady"
                            end
                        end

                        v7 = FFlagBuildExperienceMonetizationPageFixes and n.status == "Failed"

                        if #v5 ~= 0 or v6 or v7 then
                            v2 = v2 + 1
                            v8 = {
                                Title = React.createElement(
                                    Text,
                                    {
                                        LayoutOrder = 1,
                                        tag = "size-full-0 auto-y text-title-large text-align-x-left content-emphasis",
                                        Text = n.label,
                                        testId = ("monetization-section-title-%*"):format(kind_2),
                                    }
                                ),
                            }
                            v8.Products = if not FFlagBuildExperienceMonetizationPageFixes or #v5 ~= 0 then
                                React.createElement(
                                    ProductCarousel,
                                    {
                                        LayoutOrder = 2,
                                        onProductActivated = a1.onProductActivated,
                                        products = v5,
                                        testId = ("monetization-section-products-%*"):format(kind_2),
                                    }
                                )
                            else
                                if not v6 then
                                    nil
                                else
                                    React.createElement(
                                        KindLoadingTiles,
                                        {LayoutOrder = 2, kind = kind_2}
                                    )
                            v8.Failure = if not v7 then
                                nil
                            else
                                React.createElement(
                                    KindLoadFailure,
                                    {LayoutOrder = 3, page = a1, kind = kind_2}
                                )
                            v9 = ("section-%*"):format(kind_2)
                            v1[v9] = (React.createElement(
                                View,
                                {
                                    tag = "col gap-medium size-full-0 auto-y",
                                    LayoutOrder = if not v12 then v2 else k,
                                    testId = ("monetization-section-%*"):format(kind_2),
                                },
                                v8
                            ))
                        elseif n.status == "Ready" and not n.isIncomplete then
                            if not v12 then
                                table.insert(v3, n)
                            else
                                v8 = ("empty-section-%*"):format(kind_2)
                                v1[v8] = (React.createElement(
                                    EmptyKindSection,
                                    {kind = n.kind, label = n.label, LayoutOrder = k}
                                ))
                            end
                        end
                    end

                    for m, i5 in v3 do
                        v2 = v2 + 1
                        v4 = ("empty-section-%*"):format(i5.kind)
                        v1[v4] = (React.createElement(
                            EmptyKindSection,
                            {kind = i5.kind, label = i5.label, LayoutOrder = v2}
                        ))
                    end

                    return React.createElement(
                        View,
                        {
                            tag = "col gap-large size-full-0 auto-y padding-top-medium",
                            testId = "MonetizationPageView",
                        },
                        v1
                    )
                end
            end

            v12 = false
        end

        v10 = nil
        v11 = nil

        for i6, i7 in a1.catalogSources, v10, v11 do
            kind_2 = i7.kind
            v5 = getKindProducts(a1.products, kind_2)
            v6 = FFlagBuildExperienceMonetizationPageFixes

            if v6 then
                v6 = false

                if #v5 == 0 then
                    v6 = i7.status == "NotReady"
                end
            end

            v7 = FFlagBuildExperienceMonetizationPageFixes and i7.status == "Failed"

            if #v5 ~= 0 or v6 or v7 then
                v2 = v2 + 1
                v8 = {
                    Title = React.createElement(
                        Text,
                        {
                            LayoutOrder = 1,
                            tag = "size-full-0 auto-y text-title-large text-align-x-left content-emphasis",
                            Text = i7.label,
                            testId = ("monetization-section-title-%*"):format(kind_2),
                        }
                    ),
                }
                v8.Products = if not FFlagBuildExperienceMonetizationPageFixes or #v5 ~= 0 then
                    React.createElement(
                        ProductCarousel,
                        {
                            LayoutOrder = 2,
                            onProductActivated = a1.onProductActivated,
                            products = v5,
                            testId = ("monetization-section-products-%*"):format(kind_2),
                        }
                    )
                else
                    if not v6 then
                        nil
                    else
                        React.createElement(
                            KindLoadingTiles,
                            {LayoutOrder = 2, kind = kind_2}
                        )
                v8.Failure = if not v7 then
                    nil
                else
                    React.createElement(
                        KindLoadFailure,
                        {LayoutOrder = 3, page = a1, kind = kind_2}
                    )
                v9 = ("section-%*"):format(kind_2)
                v1[v9] = (React.createElement(
                    View,
                    {
                        tag = "col gap-medium size-full-0 auto-y",
                        LayoutOrder = if not v12 then v2 else i6,
                        testId = ("monetization-section-%*"):format(kind_2),
                    },
                    v8
                ))
            elseif i7.status == "Ready" and not i7.isIncomplete then
                if not v12 then
                    table.insert(v3, i7)
                else
                    v8 = ("empty-section-%*"):format(kind_2)
                    v1[v8] = (React.createElement(
                        EmptyKindSection,
                        {kind = i7.kind, label = i7.label, LayoutOrder = i6}
                    ))
                end
            end
        end

        for i8, i9 in v3 do
            v2 = v2 + 1
            v4 = ("empty-section-%*"):format(i9.kind)
            v1[v4] = (React.createElement(
                EmptyKindSection,
                {kind = i9.kind, label = i9.label, LayoutOrder = v2}
            ))
        end
    end

    return React.createElement(
        View,
        {tag = "col gap-large size-full-0 auto-y padding-top-medium", testId = "MonetizationPageView"},
        v1
    )
end

local function CatalogContent(a1)
    -- Line: 922
    -- upvalues: FFlagBuildExperienceMonetizationMultiKind (val), React (val), GroupedCatalogContent (val)
    -- upvalues: ProductRow (val), View (val), FFlagBuildExperienceMonetizationNativeUI (val)
    -- types: a1: table
    local v1

    if FFlagBuildExperienceMonetizationMultiKind
        and a1.catalogSources ~= nil
        and #a1.catalogSources > 0 then
        return React.createElement(GroupedCatalogContent, a1)
    end

    local v2 = {}
    local v3 = 0
    local v4 = #a1.products

    for i = 1, v4, 3 do
        v3 = v3 + 1
        v1 = ("row-%*"):format(v3)
        v2[v1] = (React.createElement(
            ProductRow,
            {
                LayoutOrder = v3,
                onProductActivated = a1.onProductActivated,
                products = a1.products,
                startIndex = i,
            }
        ))
    end

    return React.createElement(
        View,
        {
            testId = "MonetizationPageView",
            tag = if not FFlagBuildExperienceMonetizationNativeUI then
                "col gap-large size-full-0 auto-y padding-y-medium"
            else
                "col gap-large size-full-0 auto-y padding-top-medium",
        },
        v2
    )
end

local function EmptyContent(a1)
    -- Line: 947
    -- upvalues: FFlagBuildExperienceMonetizationNativeUI (val), useTokens (val), React (val), View (val), Image (val)
    -- upvalues: assetId (val), Text (val), ScrollView (val)
    -- types: a1: table
    local v1 = if not FFlagBuildExperienceMonetizationNativeUI then nil else useTokens()
    local Emphasis = if not FFlagBuildExperienceMonetizationNativeUI then
        nil
    else
        v1.Color.Content.Emphasis
    local Scale = if not FFlagBuildExperienceMonetizationNativeUI then 1 else v1.Config.UI.Scale
    local createElement = React.createElement
    local v2 = {}
    local createElement_2 = React.createElement
    local v3 = {
        LayoutOrder = 1,
        testId = "monetization-empty-illustration",
        Image = if not FFlagBuildExperienceMonetizationNativeUI then
            "rbxasset://textures/ui/LuaApp/graphic/BuildExperience/NativeMonetization/EmptyCatalog.png"
        else
            assetId,
        imageStyle = Emphasis,
        ScaleType = Enum.ScaleType.Fit,
    }
    local v4 = if not FFlagBuildExperienceMonetizationNativeUI then
        UDim2.fromOffset(298, 168)
    else
        UDim2.fromOffset(320 * Scale, 180 * Scale)
    v3.Size = v4
    v2.Illustration = createElement_2(Image, v3)
    v2.Copy = React.createElement(
        View,
        {
            LayoutOrder = 2,
            tag = if not FFlagBuildExperienceMonetizationNativeUI then
                "col align-x-center size-full-0 auto-y"
            else
                "col align-x-center size-full-0 auto-y padding-large",
        },
        {
            Title = React.createElement(
                Text,
                {
                    LayoutOrder = 1,
                    Text = a1.emptyTitle,
                    tag = if not FFlagBuildExperienceMonetizationNativeUI then
                        "size-full-0 auto-y text-title-medium text-wrap text-align-x-center content-emphasis"
                    else
                        "size-full-0 auto-y text-heading-medium text-wrap text-align-x-center content-emphasis",
                }
            ),
            Description = React.createElement(
                Text,
                {
                    LayoutOrder = 2,
                    Text = a1.emptyDescription,
                    tag = if not FFlagBuildExperienceMonetizationNativeUI then
                        "size-full-0 auto-y text-body-medium text-wrap text-align-x-center content-default"
                    else
                        "size-full-0 auto-y text-body-large text-wrap text-align-x-center content-default",
                }
            ),
        }
    )
    local v5 = createElement(
        View,
        {
            testId = "MonetizationPageView",
            tag = if not FFlagBuildExperienceMonetizationNativeUI then
                "col align-x-center gap-xxlarge size-full-0 auto-y padding-y-medium"
            else
                "col align-x-center align-y-center size-full auto-y",
        },
        v2
    )

    if FFlagBuildExperienceMonetizationNativeUI then
        return React.createElement(
            ScrollView,
            {
                tag = "size-full",
                testId = "monetization-empty-scroll",
                scroll = {
                    AutomaticCanvasSize = Enum.AutomaticSize.Y,
                    CanvasSize = UDim2.new(1, 0, 0, 0),
                    ScrollingDirection = Enum.ScrollingDirection.Y,
                },
            },
            {Content = v5}
        )
    end

    return v5
end

local function CatalogStatusContent(a1)
    -- Line: 1003
    -- upvalues: React (val), Text (val), View (val), Button (val), InputSize (val), ButtonVariant (val)
    -- types: a1: table
    if a1.catalogStatus == "NotReady" then
        return React.createElement(
            Text,
            {
                tag = "size-full-0 auto-y padding-large text-body-medium text-align-x-center content-muted",
                testId = "monetization-catalog-loading",
                Text = a1.labels.loading,
            }
        )
    end

    return React.createElement(
        View,
        {
            tag = "col align-x-center gap-large size-full-0 auto-y padding-large",
            testId = "monetization-catalog-error",
        },
        {
            Copy = React.createElement(
                View,
                {LayoutOrder = 1, tag = "col align-x-center gap-small size-full-0 auto-y"},
                {
                    Title = React.createElement(
                        Text,
                        {
                            LayoutOrder = 1,
                            tag = "size-full-0 auto-y text-title-medium text-wrap text-align-x-center content-emphasis",
                            Text = a1.labels.loadErrorTitle,
                        }
                    ),
                    Description = React.createElement(
                        Text,
                        {
                            LayoutOrder = 2,
                            tag = "size-full-0 auto-y text-body-medium text-wrap text-align-x-center content-default",
                            Text = a1.labels.loadErrorDescription,
                        }
                    ),
                }
            ),
            Retry = React.createElement(
                Button,
                {
                    LayoutOrder = 2,
                    onActivated = a1.onRetryCatalog,
                    size = InputSize.Medium,
                    text = a1.labels.retry,
                    variant = ButtonVariant.Standard,
                }
            ),
        }
    )
end

local function CatalogRefreshWarning(a1)
    -- Line: 1041
    -- upvalues: React (val), View (val), Text (val), Button (val), InputSize (val), ButtonVariant (val)
    -- types: a1: table
    return React.createElement(
        View,
        {
            tag = "col align-x-center gap-medium size-full-0 auto-y padding-medium radius-medium bg-surface-100",
            testId = "monetization-catalog-refresh-error",
        },
        {
            Message = React.createElement(
                Text,
                {
                    LayoutOrder = 1,
                    tag = "size-full-0 auto-y text-body-medium text-wrap text-align-x-center content-default",
                    Text = a1.labels.loadErrorDescription,
                }
            ),
            Retry = React.createElement(
                Button,
                {
                    LayoutOrder = 2,
                    onActivated = a1.onRetryCatalog,
                    size = InputSize.Medium,
                    text = a1.labels.retry,
                    variant = ButtonVariant.Standard,
                }
            ),
        }
    )
end

local function CatalogSourcesStatus(a1)
    -- Line: 1061
    -- upvalues: React (val), View (val), Text (val), Button (val), InputSize (val), ButtonVariant (val)
    -- types: a1: table
    local createElement, createElement_3, kind, loadErrorDescription, v1, v2, v3
    local v4 = {}
    local catalogSources = a1.catalogSources

    if catalogSources == nil then
        return nil
    end

    local v5 = nil
    local v6 = nil

    for i, j in catalogSources, v5, v6 do
        if j.status ~= "Ready" then
            kind = j.kind
            createElement = React.createElement
            v1 = {
                tag = "col gap-small size-full-0 auto-y padding-medium radius-medium bg-surface-100",
                LayoutOrder = i,
            }
            v1.testId = ("monetization-catalog-source-%*"):format(j.kind)
            v2 = {
                Label = React.createElement(
                    Text,
                    {
                        LayoutOrder = 1,
                        tag = "size-full-0 auto-y text-title-medium text-wrap text-align-x-left content-emphasis",
                        Text = j.label,
                    }
                ),
            }
            createElement_3 = React.createElement
            v3 = {
                LayoutOrder = 2,
                tag = "size-full-0 auto-y text-body-medium text-wrap text-align-x-left content-default",
            }
            loadErrorDescription = if j.status ~= "Failed" then
                a1.labels.loading
            else
                a1.labels.loadErrorDescription
            v3.Text = loadErrorDescription
            v2.Message = createElement_3(Text, v3)
            v2.Retry = if j.status ~= "Failed" or a1.onRetryCatalogSource == nil then
                nil
            else
                React.createElement(
                    Button,
                    {
                        LayoutOrder = 3,
                        onActivated = function() -- Line: 1089; upvalues: a1 (val), j (val)
                            a1.onRetryCatalogSource(j.kind)
                        end,
                        size = InputSize.Medium,
                        text = a1.labels.retry,
                        variant = ButtonVariant.Standard,
                    }
                )
            v4[kind] = (createElement(View, v1, v2))
        end
    end

    return React.createElement(
        View,
        {tag = "col gap-medium size-full-0 auto-y", testId = "monetization-catalog-sources-status"},
        v4
    )
end

local function DetailContent(a1)
    -- Line: 1106
    -- upvalues: FFlagBuildExperienceMonetizationNativeUI (val), useTokens (val), React (val), View (val), Image (val)
    -- upvalues: assetId (val), Text (val), FFlagBuildExperienceMonetizationMultiKind (val), Icon (val), IconName (val)
    -- upvalues: IconSize (val), Toggle (val), InputSize (val)
    -- types: a1: table
    local createElement_13, createElement_14, createElement_16, createElement_17, createElement_18, createElement_20,
        createElement_22, createElement_23, createElement_3, image, isProductDisabled, isProductDisabled_2,
        productManagedPricingErrorLabel, productSaleStatusErrorLabel, v1, v2, v3
    local Emphasis = if not FFlagBuildExperienceMonetizationNativeUI then
        nil
    else
        useTokens().Color.Content.Emphasis
    local selectedProduct = a1.selectedProduct

    if selectedProduct == nil then
        return React.createElement(
            View,
            {tag = "size-full", testId = "MonetizationPageView"}
        )
    end

    local createElement = React.createElement
    local v4 = {}
    local createElement_2 = React.createElement
    local v5 = {}

    if selectedProduct.image ~= nil then
        createElement_3 = React.createElement
        v2 = {testId = "monetization-detail-image"}
        image = selectedProduct.image or assetId
        v2.Image = image
        v2.imageStyle = if selectedProduct.image ~= nil then nil else Emphasis
        v2.ScaleType = Enum.ScaleType.Fit
        v2.Size = UDim2.fromOffset(195, 196)
        v1 = createElement_3(Image, v2)
    elseif not FFlagBuildExperienceMonetizationNativeUI then
        v1 = nil
    else
        createElement_3 = React.createElement
        v2 = {testId = "monetization-detail-image"}
        image = selectedProduct.image or assetId
        v2.Image = image
        v2.imageStyle = if selectedProduct.image ~= nil then nil else Emphasis
        v2.ScaleType = Enum.ScaleType.Fit
        v2.Size = UDim2.fromOffset(195, 196)
        v1 = createElement_3(Image, v2)
    end

    v5.Image = v1
    v4.Media = createElement_2(
        View,
        {
            LayoutOrder = 1,
            tag = if not FFlagBuildExperienceMonetizationNativeUI then
                "row align-x-center size-full-0 auto-y padding-y-medium"
            else
                "row align-x-center size-full-0 auto-y padding-y-xlarge radius-medium bg-surface-200",
        },
        v5
    )
    local createElement_4 = React.createElement
    v5 = {}
    local createElement_5 = React.createElement
    local v6 = {
        Name = React.createElement(
            Text,
            {
                LayoutOrder = 1,
                Text = selectedProduct.name,
                tag = {
                    ["size-full-0 auto-y text-heading-small text-align-x-left content-emphasis"] = true,
                    ["text-wrap"] = FFlagBuildExperienceMonetizationNativeUI,
                },
            }
        ),
    }
    v6.Kind = if not FFlagBuildExperienceMonetizationMultiKind or selectedProduct.kind == nil then
        nil
    else
        React.createElement(
            Text,
            {
                LayoutOrder = 2,
                tag = "size-full-0 auto-y padding-top-xsmall text-body-medium text-wrap text-align-x-left content-muted",
                testId = "monetization-detail-kind",
                Text = selectedProduct.kind,
            }
        )
    local createElement_8 = React.createElement
    local v7 = {LayoutOrder = 3, tag = "row align-y-center gap-xsmall size-full-0 auto-y"}
    local v8 = {
        Icon = if not FFlagBuildExperienceMonetizationMultiKind then
            React.createElement(
                Icon,
                {LayoutOrder = 1, name = IconName.Robux, size = IconSize.Small}
            )
        else
            if selectedProduct.showRobuxIcon == false then
                nil
            else
                React.createElement(
                    Icon,
                    {LayoutOrder = 1, name = IconName.Robux, size = IconSize.Small}
                ),
    }
    local createElement_10 = React.createElement
    local v9 = {
        LayoutOrder = 2,
        tag = "auto-xy text-body-medium content-default",
        Text = selectedProduct.price,
    }
    v8.Value = createElement_10(Text, v9)
    v6.Price = createElement_8(View, v7, v8)
    v6.Status = if selectedProduct.canManage ~= false
        or selectedProduct.saleStatus == nil or a1.canChangeSaleStatus == true then
        nil
    else
        React.createElement(
            Text,
            {
                LayoutOrder = 4,
                tag = "size-full-0 auto-y padding-top-xsmall text-body-medium text-wrap text-align-x-left content-muted",
                testId = "monetization-detail-sale-status",
                Text = selectedProduct.saleStatus,
            }
        )
    v5.Title = createElement_5(
        View,
        {LayoutOrder = 1, tag = "col size-full-0 auto-y"},
        v6
    )
    v5.Description = React.createElement(
        Text,
        {
            LayoutOrder = 2,
            tag = "size-full-0 auto-y text-body-medium text-wrap text-align-x-left content-default",
            Text = selectedProduct.description,
        }
    )

    if a1.canManageProduct then
        createElement_13 = React.createElement
        v6 = {}
        createElement_14 = React.createElement
        v8 = {
            Label = React.createElement(
                Text,
                {
                    LayoutOrder = 1,
                    tag = "fill auto-y text-body-medium text-align-x-left content-default",
                    Text = a1.labels.availableForPurchase,
                }
            ),
        }
        createElement_16 = React.createElement
        v9 = {
            LayoutOrder = 2,
            label = "",
            testId = "monetization-detail-sale-status",
            isChecked = selectedProduct.isForSale == true,
        }
        isProductDisabled = a1.isProductDisabled
            or a1.isProductSaleStatusPending or a1.isProductManagedPricingPending
        v9.isDisabled = isProductDisabled
        v9.onActivated = a1.onProductSaleStatusChanged
        v9.size = InputSize.Medium
        v8.Toggle = createElement_16(Toggle, v9)
        v6.Row = createElement_14(
            View,
            {LayoutOrder = 1, tag = "row align-y-center gap-large size-full-0 auto-y padding-y-large"},
            v8
        )

        if not a1.productSaleStatusError then
            v3 = nil
        else
            createElement_17 = React.createElement
            v7 = {
                LayoutOrder = 2,
                tag = "size-full-0 auto-y text-body-small content-alert",
                testId = "monetization-sale-status-error",
            }
            productSaleStatusErrorLabel = a1.productSaleStatusErrorLabel
                or (if selectedProduct.priceInRobux ~= nil then
                    a1.labels.updateError
                else
                    a1.labels.priceRequiredForSale)
            v7.Text = productSaleStatusErrorLabel
            v3 = createElement_17(Text, v7)
        end

        v6.Error = v3
        v1 = createElement_13(
            View,
            {LayoutOrder = 3, tag = "col gap-small size-full-0 auto-y"},
            v6
        )
    elseif a1.canChangeSaleStatus ~= true then
        v1 = nil
    else
        createElement_13 = React.createElement
        v6 = {}
        createElement_14 = React.createElement
        v8 = {
            Label = React.createElement(
                Text,
                {
                    LayoutOrder = 1,
                    tag = "fill auto-y text-body-medium text-align-x-left content-default",
                    Text = a1.labels.availableForPurchase,
                }
            ),
        }
        createElement_16 = React.createElement
        v9 = {
            LayoutOrder = 2,
            label = "",
            testId = "monetization-detail-sale-status",
            isChecked = selectedProduct.isForSale == true,
        }
        isProductDisabled = a1.isProductDisabled
            or a1.isProductSaleStatusPending or a1.isProductManagedPricingPending
        v9.isDisabled = isProductDisabled
        v9.onActivated = a1.onProductSaleStatusChanged
        v9.size = InputSize.Medium
        v8.Toggle = createElement_16(Toggle, v9)
        v6.Row = createElement_14(
            View,
            {LayoutOrder = 1, tag = "row align-y-center gap-large size-full-0 auto-y padding-y-large"},
            v8
        )

        if not a1.productSaleStatusError then
            v3 = nil
        else
            createElement_17 = React.createElement
            v7 = {
                LayoutOrder = 2,
                tag = "size-full-0 auto-y text-body-small content-alert",
                testId = "monetization-sale-status-error",
            }
            productSaleStatusErrorLabel = a1.productSaleStatusErrorLabel
                or (if selectedProduct.priceInRobux ~= nil then
                    a1.labels.updateError
                else
                    a1.labels.priceRequiredForSale)
            v7.Text = productSaleStatusErrorLabel
            v3 = createElement_17(Text, v7)
        end

        v6.Error = v3
        v1 = createElement_13(
            View,
            {LayoutOrder = 3, tag = "col gap-small size-full-0 auto-y"},
            v6
        )
    end

    v5.SaleStatus = v1

    if selectedProduct.productKind == nil or selectedProduct.productKind == "DeveloperProduct" then
        createElement_18 = React.createElement
        v6 = {
            Title = React.createElement(
                Text,
                {
                    LayoutOrder = 1,
                    tag = "size-full-0 auto-y padding-bottom-small text-heading-small text-align-x-left content-emphasis",
                    Text = a1.labels.pricing,
                }
            ),
        }
        createElement_20 = React.createElement
        v8 = {
            Label = React.createElement(
                Text,
                {
                    LayoutOrder = 1,
                    tag = "fill auto-y text-body-medium text-align-x-left content-default",
                    Text = a1.labels.regionalPricing,
                }
            ),
        }
        createElement_22 = React.createElement
        v9 = {
            LayoutOrder = 2,
            label = "",
            testId = "monetization-detail-managed-pricing",
            isChecked = selectedProduct.isManagedPricingEnabled == true,
        }
        isProductDisabled_2 = a1.isProductDisabled
            or a1.isProductManagedPricingPending
                or a1.isProductSaleStatusPending or not a1.canUpdateProductManagedPricing
        v9.isDisabled = isProductDisabled_2
        v9.onActivated = a1.onProductManagedPricingChanged
        v9.size = InputSize.Medium
        v8.Toggle = createElement_22(Toggle, v9)
        v6.Regional = createElement_20(
            View,
            {LayoutOrder = 2, tag = "row align-y-center gap-large size-full-0 auto-y padding-y-large"},
            v8
        )

        if not a1.productManagedPricingError then
            v3 = nil
        else
            createElement_23 = React.createElement
            v7 = {
                LayoutOrder = 3,
                tag = "size-full-0 auto-y text-body-small content-alert",
                testId = "monetization-managed-pricing-error",
            }
            productManagedPricingErrorLabel = a1.productManagedPricingErrorLabel
                or (if selectedProduct.priceInRobux ~= nil then
                    a1.labels.updateError
                else
                    a1.labels.priceRequiredForSale)
            v7.Text = productManagedPricingErrorLabel
            v3 = createElement_23(Text, v7)
        end

        v6.UpdateError = v3
        v1 = createElement_18(
            View,
            {LayoutOrder = 4, tag = "col size-full-0 auto-y"},
            v6
        )
    elseif a1.canChangeKindManagedPricing ~= true then
        v1 = nil
    else
        createElement_18 = React.createElement
        v6 = {
            Title = React.createElement(
                Text,
                {
                    LayoutOrder = 1,
                    tag = "size-full-0 auto-y padding-bottom-small text-heading-small text-align-x-left content-emphasis",
                    Text = a1.labels.pricing,
                }
            ),
        }
        createElement_20 = React.createElement
        v8 = {
            Label = React.createElement(
                Text,
                {
                    LayoutOrder = 1,
                    tag = "fill auto-y text-body-medium text-align-x-left content-default",
                    Text = a1.labels.regionalPricing,
                }
            ),
        }
        createElement_22 = React.createElement
        v9 = {
            LayoutOrder = 2,
            label = "",
            testId = "monetization-detail-managed-pricing",
            isChecked = selectedProduct.isManagedPricingEnabled == true,
        }
        isProductDisabled_2 = a1.isProductDisabled
            or a1.isProductManagedPricingPending
                or a1.isProductSaleStatusPending or not a1.canUpdateProductManagedPricing
        v9.isDisabled = isProductDisabled_2
        v9.onActivated = a1.onProductManagedPricingChanged
        v9.size = InputSize.Medium
        v8.Toggle = createElement_22(Toggle, v9)
        v6.Regional = createElement_20(
            View,
            {LayoutOrder = 2, tag = "row align-y-center gap-large size-full-0 auto-y padding-y-large"},
            v8
        )

        if not a1.productManagedPricingError then
            v3 = nil
        else
            createElement_23 = React.createElement
            v7 = {
                LayoutOrder = 3,
                tag = "size-full-0 auto-y text-body-small content-alert",
                testId = "monetization-managed-pricing-error",
            }
            productManagedPricingErrorLabel = a1.productManagedPricingErrorLabel
                or (if selectedProduct.priceInRobux ~= nil then
                    a1.labels.updateError
                else
                    a1.labels.priceRequiredForSale)
            v7.Text = productManagedPricingErrorLabel
            v3 = createElement_23(Text, v7)
        end

        v6.UpdateError = v3
        v1 = createElement_18(
            View,
            {LayoutOrder = 4, tag = "col size-full-0 auto-y"},
            v6
        )
    end

    v5.Pricing = v1
    v4.Summary = createElement_4(
        View,
        {LayoutOrder = 2, tag = "col gap-xxlarge size-full-0 auto-y"},
        v5
    )

    return createElement(
        View,
        {tag = "col gap-xxlarge size-full-0 auto-y padding-y-large", testId = "MonetizationPageView"},
        v4
    )
end

local function EditContent(a1)
    -- Line: 1281
    -- upvalues: FFlagBuildExperienceMonetizationNativeUI (val), useTokens (val), React (val), View (val), Image (val)
    -- upvalues: assetId (val), TextInput (val), TextArea (val), Text (val)
    -- types: a1: table
    local v1
    local v2 = if not FFlagBuildExperienceMonetizationNativeUI then nil else useTokens()
    local selectedProduct = a1.selectedProduct
    local createElement = React.createElement
    local v3 = {}

    if not FFlagBuildExperienceMonetizationNativeUI or selectedProduct == nil then
        v1 = nil
    else
        local createElement_2 = React.createElement
        local v4 = {}
        local createElement_3 = React.createElement
        local v5 = {testId = "monetization-edit-image"}
        local image = selectedProduct.image or assetId
        v5.Image = image
        v5.imageStyle = if selectedProduct.image ~= nil then
            nil
        else
            v2.Color.Content.Emphasis
        v5.ScaleType = Enum.ScaleType.Fit
        v5.Size = UDim2.fromOffset(v2.Size.Size_3000, v2.Size.Size_3000)
        v4.Image = createElement_3(Image, v5)
        v1 = createElement_2(
            View,
            {
                LayoutOrder = 0,
                tag = "row align-x-center size-full-0 auto-y padding-y-xlarge radius-medium bg-surface-200",
            },
            v4
        )
    end

    v3.Media = v1
    v3.Name = if a1.canEditName == false then
        nil
    else
        React.createElement(
            TextInput,
            {
                LayoutOrder = 1,
                testId = "monetization-edit-name",
                isDisabled = a1.isProductEditPending,
                label = a1.labels.name,
                onChanged = a1.onEditNameChanged,
                text = a1.editName,
                width = UDim.new(1, 0),
            }
        )
    v3.Description = React.createElement(
        TextArea,
        {
            LayoutOrder = 2,
            numLines = 4,
            testId = "monetization-edit-description",
            isDisabled = a1.isProductEditPending,
            label = a1.labels.description,
            onChanged = a1.onEditDescriptionChanged,
            text = a1.editDescription,
            width = UDim.new(1, 0),
        }
    )
    v3.Price = if a1.canEditPrice == false then
        nil
    else
        React.createElement(
            TextInput,
            {
                LayoutOrder = 3,
                testId = "monetization-edit-price",
                isDisabled = a1.isProductEditPending,
                label = a1.labels.price,
                onChanged = a1.onEditPriceChanged,
                text = a1.editPrice,
                textInputType = Enum.TextInputType.Number,
                width = UDim.new(1, 0),
            }
        )
    v3.Error = if a1.productEditError == nil then
        nil
    else
        React.createElement(
            Text,
            {
                LayoutOrder = 4,
                tag = "size-full-0 auto-y text-body-small text-wrap content-alert",
                testId = "monetization-product-edit-error",
                Text = a1.productEditError,
            }
        )

    return createElement(
        View,
        {
            tag = "col gap-xlarge size-full-0 auto-y padding-y-large",
            testId = "monetization-product-edit",
        },
        v3
    )
end

local function showsPageCreate(a1, a2) -- Line: 1347; types: a1: table, a2: boolean
    local v1 = not a2

    if v1 then
        v1 = true

        if a1.mode ~= "empty" then
            v1 = a1.mode == "catalog"
        end
    end

    return v1
end

return function(a1)
    -- Line: 1351
    -- upvalues: FFlagBuildExperienceMonetizationPageFixes (val), FFlagBuildExperienceMonetizationMultiKind (val)
    -- upvalues: FFlagBuildExperienceMonetizationNativeUI (val), React (val), ProductActionsMenu (val), Button (val)
    -- upvalues: InputSize (val), ButtonVariant (val), IconButton (val), IconName (val), DetailContent (val)
    -- upvalues: GroupedCatalogContent (val), CatalogSourcesStatus (val), CatalogStatusContent (val), EditContent (val)
    -- upvalues: OptionsContent (val), EmptyContent (val), CatalogContent (val), View (val), CatalogRefreshWarning (val)
    -- upvalues: FillBehavior (val), FFlagBuildCheckGamePermissions (val)
    -- upvalues: FFlagBuildExperienceDeveloperProductContext (val), ChatActions (val), OverflowMenuPageShell (val)
    -- types: a1: table
    local TwoSwitchesHorizontal, createElement_3, v1, v2, v3, v4, v5
    local v6 = a1.mode == "detail"
    local v7 = a1.mode == "edit"
    local v8 = a1.mode == "options"
    local v9 = #a1.products > 0
    local v10 = a1.catalogSources ~= nil
    local v11 = true

    if v10 then
        for i, j in a1.catalogSources do
            if j.status ~= "Ready" then
                v11 = false
                break
            end
        end
    end

    local v12 = not v6

    if v12 then
        v12 = not v7

        if v12 then
            v12 = not v8

            if v12 then
                if not v10 then
                    v12 = false

                    if a1.catalogStatus ~= "Ready" then
                        v5 = false

                        if a1.catalogStatus == "Failed" then
                            v5 = v9
                        end

                        v12 = not v5
                    end
                else
                    v12 = not v11 and not v9
                end
            end
        end
    end

    v5 = false

    if a1.mode == "empty" then
        v5 = not v12
    end

    local v13 = FFlagBuildExperienceMonetizationPageFixes
        and FFlagBuildExperienceMonetizationMultiKind and v10 and #a1.catalogSources > 0
    local v14 = not v10

    if v14 then
        v14 = not v6

        if v14 then
            v14 = not v7

            if v14 then
                v14 = not v8

                if v14 then
                    v14 = false

                    if a1.catalogStatus == "Failed" then
                        v14 = v9
                    end
                end
            end
        end
    end

    if not v6 then
        if v6 or v7 or v8 or v12 or not a1.showOptions then
            v1 = nil
        else
            createElement_3 = React.createElement
            v2 = {isCircular = true, testId = "monetization-open-options"}
            TwoSwitchesHorizontal = if not FFlagBuildExperienceMonetizationNativeUI then
                IconName.ThreeSlidersHorizontal
            else
                IconName.TwoSwitchesHorizontal
            v2.icon = TwoSwitchesHorizontal
            v2.onActivated = a1.onOpenOptions
            v2.size = InputSize.Medium
            v2.variant = ButtonVariant.Utility
            v1 = createElement_3(IconButton, v2)
        end
    else
        local createElement, createElement_2, isProductDisabled, isProductDisabled_2

        if a1.canManageProduct then
            if not FFlagBuildExperienceMonetizationNativeUI then
                createElement_2 = React.createElement
                v2 = {testId = "monetization-edit-product"}
                isProductDisabled_2 = a1.isProductDisabled
                    or a1.isProductSaleStatusPending or a1.isProductManagedPricingPending
                v2.isDisabled = isProductDisabled_2
                v2.onActivated = a1.onOpenProductEdit
                v2.size = InputSize.Medium
                v2.text = a1.labels.edit
                v2.variant = ButtonVariant.Standard
                v1 = createElement_2(Button, v2)
            else
                createElement = React.createElement
                v2 = {}
                isProductDisabled = a1.isProductDisabled
                    or a1.isProductSaleStatusPending or a1.isProductManagedPricingPending
                v2.isDisabled = isProductDisabled
                v2.editLabel = a1.labels.edit
                v2.onEdit = a1.onOpenProductEdit
                v1 = createElement(ProductActionsMenu, v2)
            end
        elseif a1.canEditKindProduct ~= true then
            if v6 or v7 or v8 or v12 or not a1.showOptions then
                v1 = nil
            else
                createElement_3 = React.createElement
                v2 = {isCircular = true, testId = "monetization-open-options"}
                TwoSwitchesHorizontal = if not FFlagBuildExperienceMonetizationNativeUI then
                    IconName.ThreeSlidersHorizontal
                else
                    IconName.TwoSwitchesHorizontal
                v2.icon = TwoSwitchesHorizontal
                v2.onActivated = a1.onOpenOptions
                v2.size = InputSize.Medium
                v2.variant = ButtonVariant.Utility
                v1 = createElement_3(IconButton, v2)
            end
        elseif not FFlagBuildExperienceMonetizationNativeUI then
            createElement_2 = React.createElement
            v2 = {testId = "monetization-edit-product"}
            isProductDisabled_2 = a1.isProductDisabled
                or a1.isProductSaleStatusPending or a1.isProductManagedPricingPending
            v2.isDisabled = isProductDisabled_2
            v2.onActivated = a1.onOpenProductEdit
            v2.size = InputSize.Medium
            v2.text = a1.labels.edit
            v2.variant = ButtonVariant.Standard
            v1 = createElement_2(Button, v2)
        else
            createElement = React.createElement
            v2 = {}
            isProductDisabled = a1.isProductDisabled
                or a1.isProductSaleStatusPending or a1.isProductManagedPricingPending
            v2.isDisabled = isProductDisabled
            v2.editLabel = a1.labels.edit
            v2.onEdit = a1.onOpenProductEdit
            v1 = createElement(ProductActionsMenu, v2)
        end
    end

    local v15 = if not a1.isProductDisabled then
        React.createElement(DetailContent, a1)
    else
        React.createElement(
            "CanvasGroup",
            {
                [React.Tag] = "data-testid=monetization-disabled-detail",
                ["AutomaticSize"] = Enum.AutomaticSize.Y,
                ["BackgroundTransparency"] = 1,
                ["GroupTransparency"] = 0.55,
                ["Size"] = UDim2.new(1, 0, 0, 0),
            },
            {Content = React.createElement(DetailContent, a1)}
        )
    v2 = if not v12 then
        if not v6 then
            if not v7 then
                if not v8 then
                    if a1.mode ~= "empty" then
                        React.createElement(CatalogContent, a1)
                    else
                        React.createElement(EmptyContent, a1)
                else
                    React.createElement(OptionsContent, a1)
            else
                React.createElement(EditContent, a1)
        else
            v15
    else
        if not v13 then
            if not v10 then
                React.createElement(CatalogStatusContent, a1)
            else
                React.createElement(CatalogSourcesStatus, a1)
        else
            React.createElement(GroupedCatalogContent, a1)

    if v10 and not v13 and not v11 and v9 and not v6 and not v7 and not v8 then
        v2 = React.createElement(
            View,
            {tag = "col gap-large size-full-0 auto-y"},
            {Status = React.createElement(CatalogSourcesStatus, a1), Content = v2}
        )
    end

    if v14 then
        v2 = React.createElement(
            View,
            {tag = "col gap-medium size-full-0 auto-y"},
            {Warning = React.createElement(CatalogRefreshWarning, a1), Content = v2}
        )
    end

    local v16 = not v12

    if v16 then
        v16 = true

        if a1.mode ~= "empty" then
            v16 = a1.mode == "catalog"
        end
    end

    if v7 then
        v3 = React.createElement(
            View,
            {
                tag = {
                    ["row gap-medium size-full-0 auto-y"] = true,
                    ["padding-y-medium"] = FFlagBuildExperienceMonetizationNativeUI,
                },
            },
            {
                Cancel = React.createElement(
                    Button,
                    {
                        LayoutOrder = 1,
                        testId = "monetization-cancel-product-edit",
                        fillBehavior = FillBehavior.Fill,
                        isDisabled = a1.isProductEditPending,
                        onActivated = a1.onCancelProductEdit,
                        size = InputSize.Large,
                        text = a1.labels.cancel,
                        variant = ButtonVariant.Standard,
                        width = UDim.new(0.5, -6),
                    }
                ),
                Save = React.createElement(
                    Button,
                    {
                        LayoutOrder = 2,
                        testId = "monetization-save-product-edit",
                        fillBehavior = FillBehavior.Fill,
                        isLoading = a1.isProductEditPending,
                        onActivated = a1.onSaveProductEdit,
                        size = InputSize.Large,
                        text = a1.labels.save,
                        variant = ButtonVariant.Emphasis,
                        width = UDim.new(0.5, -6),
                    }
                ),
            }
        )
    elseif not v16 then
        v3 = nil
    else
        local createElement_10 = React.createElement
        v4 = {}
        local createElement_11 = React.createElement
        local v17 = {
            testId = "monetization-create",
            isDisabled = if FFlagBuildExperienceMonetizationMultiKind then
                not a1.canCreateProduct
            else
                if not FFlagBuildCheckGamePermissions then nil else not a1.canCreateProduct,
            onActivated = a1.onOpenCreate,
        }
        local Large = if not FFlagBuildExperienceMonetizationNativeUI then
            InputSize.Medium
        else
            InputSize.Large
        v17.size = Large
        v17.text = a1.labels.emptyCreateProduct
        v17.variant = ButtonVariant.Emphasis
        local v18 = if not FFlagBuildExperienceMonetizationNativeUI then
            UDim.new(0, 240)
        else
            UDim.new(1, 0)
        v17.width = v18
        v4.Create = createElement_11(Button, v17)
        v3 = createElement_10(
            View,
            {
                tag = {
                    ["row align-x-center size-full-0 auto-y"] = true,
                    ["padding-y-medium"] = FFlagBuildExperienceMonetizationNativeUI,
                },
            },
            v4
        )
    end

    if FFlagBuildExperienceDeveloperProductContext and v6 and a1.chatActions ~= nil then
        v3 = React.createElement(
            View,
            {tag = "size-full-0 auto-y padding-y-medium", testId = "monetization-detail-composer"},
            {Composer = React.createElement(ChatActions, a1.chatActions)}
        )
    end

    local createElement_13 = React.createElement
    v4 = {
        footerDivider = false,
        testId = "MonetizationPage",
        closeIcon = IconName.ChevronLargeLeft,
        content = v2,
        footer = v3,
        disableScrolling = FFlagBuildExperienceMonetizationNativeUI and v5,
        headerTrailing = v1,
        onClose = a1.onClose,
    }
    local name = if not v6 then
        if not v7 then
            if not v8 then a1.labels.title else a1.labels.options
        else
            a1.labels.editProduct
    else
        if a1.selectedProduct == nil then a1.labels.title else a1.selectedProduct.name
    v4.title = name
    local v19 = createElement_13(OverflowMenuPageShell, v4)

    if FFlagBuildExperienceDeveloperProductContext then
        return React.createElement(
            View,
            {
                tag = "size-full",
                padding = {bottom = UDim.new(0, a1.keyboardHeight or 0)},
            },
            {Page = v19}
        )
    end

    return v19
end