-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceCatalog.AvatarExperienceCatalog.Components.Checkout.CheckoutActionBar
-- Decompile time: 8.36 ms

local Parent = script:FindFirstAncestor("AvatarExperienceCatalog").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local AvatarExperienceCommon = require(Parent.AvatarExperienceCommon)
local Responsive = require(Parent.Responsive)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local useSelector = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector
local Constants = AvatarExperienceCommon.Constants
local SharedFlags = require(Parent.SharedFlags)
local FFlagStackedBottomNavMarketplaceCTA = SharedFlags.FFlagStackedBottomNavMarketplaceCTA
local FFlagAXFixBottomNavCTAHeight = SharedFlags.FFlagAXFixBottomNavCTAHeight
local FFlagEnableSplitPane = SharedFlags.FFlagEnableSplitPane
local Constants_2 = require(Parent.AppSystemBar).Constants
local useNavBarSize = require(Parent.AppNavBar).useNavBarSize
local SplitPaneStore = if not FFlagEnableSplitPane then
    nil
else
    require(Parent.SplitPane).SplitPaneStore
local useSignalState = if not FFlagEnableSplitPane then
    nil
else
    require(Parent.SignalsReact).useSignalState

local function selectDeviceOrientation(a1) -- Line: 26
    return a1.DeviceOrientation
end

return React.memo(
    (React.forwardRef(function(a1, a2)
        -- Line: 41
        -- upvalues: Foundation (val), FFlagStackedBottomNavMarketplaceCTA (val), FFlagAXFixBottomNavCTAHeight (val)
        -- upvalues: useNavBarSize (val), FFlagEnableSplitPane (val), useSignalState (val), SplitPaneStore (val)
        -- upvalues: useSelector (val), selectDeviceOrientation (val), Responsive (val), useLocalization (val)
        -- upvalues: React (val), Constants (val), Constants_2 (val)
        -- types: a1: table
        local v1 = Foundation.Hooks.useTokens()
        local u10 = if not FFlagStackedBottomNavMarketplaceCTA then
            nil
        else
            if FFlagAXFixBottomNavCTAHeight then nil else useNavBarSize()
        local u18 = if not FFlagEnableSplitPane then
            false
        else
            useSignalState(SplitPaneStore.getStore().getIsBreakpointEnabled)
        local u26 = if not FFlagEnableSplitPane then
            nil
        else
            useSignalState(SplitPaneStore.getStore().getSupportWidthFraction)
        local v2 = useSelector(selectDeviceOrientation)
        local u43 = (if not FFlagEnableSplitPane then
            v2
        else
            if not u18 then v2 else Responsive.Keys.Landscape)
            == Responsive.Keys.Portrait
        local v3 = useLocalization({
            checkoutItemSingular = "Feature.Catalog.Action.CheckoutSingular",
            checkoutButtonFtuxTooltip = "Feature.Catalog.Label.Checkout.CheckoutButtonFtuxTooltip",
            checkoutItemPlural = {"Feature.Catalog.Action.CheckoutPlural", count = a1.itemCount},
        })
        local v4 = React.useRef(nil)
        local v5 = {u43, u18, u26}
        local v6 = React.useMemo(
            function()
                -- Line: 70
                -- upvalues: u43 (val), FFlagEnableSplitPane (upval), u18 (val), u26 (val), Constants (upval)
                if u43 then
                    return UDim2.fromScale(1, 0)
                end

                if FFlagEnableSplitPane then
                    return UDim2.fromScale(if not u18 then Constants.LANDSCAPE_SCENE_WIDTH_PERCENTAGE else u26, 0)
                end

                return UDim2.fromScale(Constants.LANDSCAPE_SCENE_WIDTH_PERCENTAGE, 0)
            end,
            v5
        )
        local v7 = {u43, u18, u26}
        local u84 = React.useMemo(
            function()
                -- Line: 83
                -- upvalues: u43 (val), FFlagEnableSplitPane (upval), u18 (val), u26 (val), Constants (upval)
                if u43 then
                    return UDim2.fromScale(0, 1)
                end

                if FFlagEnableSplitPane then
                    return UDim2.fromScale(if not u18 then Constants.LANDSCAPE_UI_WIDTH_PERCENTAGE else 1 - u26, 1)
                end

                return UDim2.fromScale(Constants.LANDSCAPE_UI_WIDTH_PERCENTAGE, 1)
            end,
            v7
        )

        if not FFlagStackedBottomNavMarketplaceCTA then
            v5 = u84
        else
            local useMemo_3 = React.useMemo
            local v8 = {u84, a1.footerVisibilityBinding, u10}
            v5 = useMemo_3(
                function()
                    -- Line: 97
                    -- upvalues: a1 (val), FFlagAXFixBottomNavCTAHeight (upval), Constants_2 (upval), u84 (val)
                    -- upvalues: u10 (val)
                    if a1.footerVisibilityBinding then
                        return (a1.footerVisibilityBinding:map(function(a1)
                            -- Line: 99
                            -- upvalues: FFlagAXFixBottomNavCTAHeight (upval), Constants_2 (upval), u84 (upval)
                            -- upvalues: u10 (upval)
                            if not FFlagAXFixBottomNavCTAHeight then
                                return u84 + UDim2.new(0, 0, 0, -(u10 - 8) * a1)
                            end

                            local v1 = math.max(0, Constants_2.BOTTOM_BAR_SIZE * a1 - 8)

                            return u84 + UDim2.new(0, 0, 0, -v1)
                        end))
                    end

                    return u84
                end,
                v8
            )
        end

        local createElement = React.createElement
        local View = Foundation.View
        local v9 = {
            tag = "row items-center gap-medium auto-y padding-y-large padding-x-xlarge bg-surface-0 anchor-bottom-left",
            ZIndex = 3,
            testId = if not FFlagEnableSplitPane then nil else "CheckoutActionBar",
            ref = a2,
            Visible = a1.Visible,
            Size = v6,
            Position = v5,
            onAbsoluteSizeChanged = a1.onAbsoluteSizeChanged,
        }
        local v10 = {}
        local createElement_2 = React.createElement
        local Button = Foundation.Button
        local v11 = {LayoutOrder = 1}
        local checkoutItemSingular = if not (a1.itemCount <= 1) then
            v3.checkoutItemPlural
        else
            v3.checkoutItemSingular
        v11.text = checkoutItemSingular
        v11.onActivated = a1.onCheckoutButtonActivated
        v11.variant = Foundation.Enums.ButtonVariant.Emphasis
        v11.size = Foundation.Enums.ButtonSize.Medium
        v11.fillBehavior = Foundation.Enums.FillBehavior.Fill
        v11.ref = v4
        v10.ActionButton = createElement_2(Button, v11)
        local createElement_3 = React.createElement
        local Root = Foundation.Popover.Root
        v11 = {isOpen = a1.showCheckoutButtonTooltip}
        local v12 = {
            Anchor = React.createElement(
                Foundation.Popover.Anchor,
                {anchorRef = v4}
            ),
        }
        local createElement_5 = React.createElement
        local Content = Foundation.Popover.Content
        local v13 = {
            align = Foundation.Enums.PopoverAlign.Center,
            side = Foundation.Enums.PopoverSide.Top,
            radius = Foundation.Enums.Radius.Medium,
            backgroundStyle = v1.Color.System.Contrast,
        }
        local v14 = {}
        local createElement_6 = React.createElement
        local View_2 = Foundation.View
        local v15 = {}
        local createElement_7 = React.createElement
        local Text = Foundation.Text
        local v16 = {
            tag = "auto-xy text-title-medium text-truncate-end content-inverse-emphasis",
            Text = v3.checkoutButtonFtuxTooltip,
        }
        local v17 = {}
        local createElement_8 = React.createElement
        local v18 = {Transparency = 1}
        v18[React.Event.Activated] = a1.onTooltipButtonActivated
        v18.Size = UDim2.fromScale(1, 1)
        v17.TooltipOverlayButton = createElement_8("TextButton", v18)
        v15.CategoryButtonTooltipTitle = createElement_7(Text, v16, v17)
        v14.PopCoverContent = createElement_6(
            View_2,
            {tag = "col gap-xsmall padding-y-small padding-x-medium auto-xy"},
            v15
        )
        v12.Content = createElement_5(Content, v13, v14)
        v10.ActionButtonPopover = createElement_3(Root, v11, v12)
        v10.ClearButton = React.createElement(
            Foundation.Button,
            {
                icon = "trash-can",
                LayoutOrder = 2,
                onActivated = a1.onClearButtonActivated,
                variant = Foundation.Enums.ButtonVariant.Standard,
                size = Foundation.Enums.ButtonSize.Medium,
            }
        )

        return createElement(View, v9, v10)
    end))
)