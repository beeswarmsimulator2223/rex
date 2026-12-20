-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceTimedOptions.AvatarExperienceTimedOptions.Components.WearTimeOptionButton
-- Decompile time: 7.49 ms

local Parent = script:FindFirstAncestor("AvatarExperienceTimedOptions").Parent
require(Parent.AvatarExperienceCommon)

local AvatarExperienceFlags = require(Parent.AvatarExperienceFlags)
local React = require(Parent.React)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local Foundation = require(Parent.Foundation)
local useTokens = Foundation.Hooks.useTokens
local Text = Foundation.Text
local Enums = Foundation.Enums
local FFlagAXDurables2Option = AvatarExperienceFlags.FFlagAXDurables2Option

return (React.forwardRef(function(a1, a2)
    -- Line: 28
    -- upvalues: useTokens (val), useLocalization (val), FFlagAXDurables2Option (val), React (val), Foundation (val)
    -- upvalues: Enums (val), Text (val)
    -- types: a1: table
    local v1
    local v2 = useTokens()
    local v3 = useLocalization({
        infinite = "Feature.Durables.ItemDetails.WearTimeOptions.Button.Infinite",
        xDay = {"Feature.Durables.ItemDetails.WearTimeOptions.Button.XDay", num = a1.option.days},
        xDays = {"Feature.Durables.ItemDetails.WearTimeOptions.Button.XDays", num = a1.option.days},
        buy = if not FFlagAXDurables2Option then nil else "Feature.Catalog.Action.Buy",
        rent = if not FFlagAXDurables2Option then nil else "Feature.Catalog.Action.Rent",
    })
    local buy = if a1.option.days ~= 0 then
        if a1.option.days ~= 1 then
            if not FFlagAXDurables2Option then v3.xDays else v3.rent
        else
            if not FFlagAXDurables2Option then v3.xDay else v3.rent
    else
        if not FFlagAXDurables2Option then v3.infinite else v3.buy
    local createElement = React.createElement
    local View = Foundation.View
    local v4 = {
        tag = {
            ["row align-y-center gap-small padding-medium radius-medium stroke-standard"] = true,
            ["align-x-center"] = if not FFlagAXDurables2Option then nil else a1.isFullWidth,
            ["stroke-thick"] = a1.option.selected,
            ["stroke-system-contrast"] = a1.option.selected,
            ["stroke-emphasis"] = not a1.option.selected,
        },
        onActivated = a1.onActivated,
    }
    v4.AutomaticSize = if not FFlagAXDurables2Option then
        Enum.AutomaticSize.X
    else
        if not a1.isFullWidth then Enum.AutomaticSize.X else Enum.AutomaticSize.None
    local v5 = if not FFlagAXDurables2Option then
        UDim2.new(0, 0, 0, v2.Size.Size_1000)
    else
        if not a1.isFullWidth then
            UDim2.new(0, 0, 0, v2.Size.Size_1000)
        else
            UDim2.new(1, 0, 0, v2.Size.Size_800)
    v4.Size = v5
    v4.stateLayer = {affordance = Enums.StateLayerAffordance.None}
    v4.selection = {Selectable = true}
    v5 = {
        DaysLabel = React.createElement(
            Text,
            {
                tag = "auto-xy text-title-small content-emphasis",
                LayoutOrder = 1,
                Text = buy,
                RichText = if not FFlagAXDurables2Option then nil else true,
                selection = {Selectable = false},
            }
        ),
    }
    local createElement_3 = React.createElement
    local View_2 = Foundation.View
    local v6 = {
        RobuxIcon = React.createElement(
            Foundation.Icon,
            {
                LayoutOrder = 1,
                name = Enums.IconName.Robux,
                variant = Enums.IconVariant.Filled,
                size = Enums.IconSize.XSmall,
            }
        ),
    }
    local createElement_5 = React.createElement
    local v7 = {tag = "auto-xy text-body-small", LayoutOrder = 2}
    local v8 = if not FFlagAXDurables2Option
        or not a1.option.selected or not a1.option.priceInRobuxDiscountedByOffers then
        tostring(a1.option.price)
    else
        tostring(a1.option.priceInRobuxDiscountedByOffers)
    v7.Text = v8
    v7.selection = {Selectable = false}
    v6.PriceLabel = createElement_5(Text, v7)
    v5.PriceTag = createElement_3(
        View_2,
        {
            LayoutOrder = 2,
            tag = if not FFlagAXDurables2Option then
                "row align-y-center gap-xsmall auto-xy"
            else
                "row align-y-center gap-xxsmall auto-xy",
        },
        v6
    )

    if not FFlagAXDurables2Option then
        v1 = nil
    else
        local View_3, View_4, createElement_6, createElement_7, createElement_9, v9, v10

        if a1.option.discountInformation then
            createElement_6 = React.createElement
            View_3 = Foundation.View
            v6 = {}
            createElement_7 = React.createElement
            View_4 = Foundation.View
            v8 = {
                RobuxIcon = React.createElement(
                    Foundation.Icon,
                    {
                        LayoutOrder = 1,
                        name = Enums.IconName.Robux,
                        variant = Enums.IconVariant.Filled,
                        size = Enums.IconSize.XSmall,
                        style = v2.Color.Content.Muted,
                    }
                ),
            }
            createElement_9 = React.createElement
            v9 = {tag = "auto-xy text-body-small content-muted", LayoutOrder = 2}
            v10 = if not a1.option.discountInformation then
                tostring(a1.option.price)
            else
                tostring(a1.option.discountInformation.originalPrice)
            v9.Text = v10
            v9.selection = {Selectable = false}
            v8.PriceLabel = createElement_9(Text, v9)
            v6.PriceContent = createElement_7(
                View_4,
                {tag = "row align-y-center gap-xxsmall auto-xy"},
                v8
            )
            v6.Strikethrough = React.createElement(
                Foundation.View,
                {
                    tag = "position-center-center anchor-center-center bg-system-neutral",
                    Size = UDim2.new(1, 0, 0, 1),
                }
            )
            v1 = createElement_6(
                View_3,
                {tag = "auto-xy", LayoutOrder = 3},
                v6
            )
        elseif not a1.option.priceInRobuxDiscountedByOffers
            or not a1.option.selected
            or not (a1.option.priceInRobuxDiscountedByOffers < a1.option.price) then
            v1 = nil
        else
            createElement_6 = React.createElement
            View_3 = Foundation.View
            v6 = {}
            createElement_7 = React.createElement
            View_4 = Foundation.View
            v8 = {
                RobuxIcon = React.createElement(
                    Foundation.Icon,
                    {
                        LayoutOrder = 1,
                        name = Enums.IconName.Robux,
                        variant = Enums.IconVariant.Filled,
                        size = Enums.IconSize.XSmall,
                        style = v2.Color.Content.Muted,
                    }
                ),
            }
            createElement_9 = React.createElement
            v9 = {tag = "auto-xy text-body-small content-muted", LayoutOrder = 2}
            v10 = if not a1.option.discountInformation then
                tostring(a1.option.price)
            else
                tostring(a1.option.discountInformation.originalPrice)
            v9.Text = v10
            v9.selection = {Selectable = false}
            v8.PriceLabel = createElement_9(Text, v9)
            v6.PriceContent = createElement_7(
                View_4,
                {tag = "row align-y-center gap-xxsmall auto-xy"},
                v8
            )
            v6.Strikethrough = React.createElement(
                Foundation.View,
                {
                    tag = "position-center-center anchor-center-center bg-system-neutral",
                    Size = UDim2.new(1, 0, 0, 1),
                }
            )
            v1 = createElement_6(
                View_3,
                {tag = "auto-xy", LayoutOrder = 3},
                v6
            )
        end
    end

    v5.OriginalPriceTag = v1

    return createElement(View, v4, v5)
end))