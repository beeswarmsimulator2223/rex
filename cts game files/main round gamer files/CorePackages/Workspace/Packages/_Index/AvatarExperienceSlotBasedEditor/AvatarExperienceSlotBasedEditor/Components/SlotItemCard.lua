-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceSlotBasedEditor.AvatarExperienceSlotBasedEditor.Components.SlotItemCard
-- Decompile time: 6.14 ms

local Parent = script:FindFirstAncestor("AvatarExperienceSlotBasedEditor").Parent
local React = require(Parent.React)
local AXTooltip = require(Parent.AXCommon).Components.AXTooltip
local AvatarExperienceUIKit = require(Parent.AvatarExperienceUIKit)
local ItemCard = AvatarExperienceUIKit.ItemCardComponents.ItemCard
local ItemCardHeader = AvatarExperienceUIKit.ItemCardComponents.ItemCardHeader
local SlotItemCardFooter = require(script.Parent.SlotItemCardFooter)
local Foundation = require(Parent.Foundation)
local View = Foundation.View
local useTokens = Foundation.Hooks.useTokens
local ReactOtter = require(Parent.ReactOtter)
local FFlagAXSlotBasedEditorCategoryTooltip = (require(Parent.AvatarExperienceFlags)).FFlagAXSlotBasedEditorCategoryTooltip
local u44 = game:DefineFastString("AXSlotBasedEditorCategoryTooltipKey", "SlotEditorSecondCategory")
local u45 = {dampingRatio = 1, frequency = 1}

return (React.forwardRef(function(a1, a2)
    -- Line: 46
    -- upvalues: useTokens (val), ReactOtter (val), React (val), Foundation (val), u45 (val)
    -- upvalues: FFlagAXSlotBasedEditorCategoryTooltip (val), ItemCard (val), ItemCardHeader (val), View (val)
    -- upvalues: AXTooltip (val), u44 (val), SlotItemCardFooter (val)
    -- types: a1: table
    local v1
    local u3 = useTokens()
    local v2, u8 = ReactOtter.useAnimatedBinding(1)
    local u12, u13 = React.useState(false)
    local v3 = React.useCallback(
        function(a1) -- Line: 52; upvalues: Foundation (upval), u13 (val)
            if a1 == Foundation.Enums.ControlState.Default then
                u13(false)
                return
            end

            if a1 == Foundation.Enums.ControlState.Hover then
                u13(true)
            end
        end,
        {}
    )
    local v4 = {u12}

    React.useEffect(
        function() -- Line: 62; upvalues: u12 (val), u3 (val), u8 (val), ReactOtter (upval), u45 (upval)
            local Transparency = if not u12 then 1 else u3.Color.Stroke.Emphasis.Transparency
            u8(ReactOtter.spring(Transparency, u45))
        end,
        v4
    )

    local u31 = nil
    local v5 = nil

    if FFlagAXSlotBasedEditorCategoryTooltip then
        u31 = React.createRef()
        local useCallback_2 = React.useCallback
        v1 = {a1.onActivated}
        v5 = useCallback_2(
            function() -- Line: 71; upvalues: u31 (ref), a1 (val)
                if u31.current then
                    u31.current()
                end

                if a1.onActivated then
                    a1.onActivated()
                end
            end,
            v1
        )
    end

    local createElement = React.createElement
    v1 = {}
    local Size = a1.Size or UDim2.fromOffset(u3.Size.Size_2500, 0)
    v1.Size = Size
    v1.LayoutOrder = a1.LayoutOrder
    v1.AutomaticSize = Enum.AutomaticSize.Y
    v1.onActivated = if not FFlagAXSlotBasedEditorCategoryTooltip then a1.onActivated else v5
    v1.ref = a2
    local createElement_2 = React.createElement
    local createElement_3 = React.createElement
    local v6 = {
        onStateChanged = v3,
        stateLayer = {affordance = Foundation.Enums.StateLayerAffordance.None},
        onActivated = if not FFlagAXSlotBasedEditorCategoryTooltip then a1.onActivated else v5,
        Size = UDim2.fromScale(1, 1),
        backgroundStyle = {Transparency = 1},
        selection = {Selectable = false},
        padding = {
            top = UDim.new(0, u3.Padding.XXSmall),
            bottom = UDim.new(0, u3.Padding.XXSmall),
            left = UDim.new(0, u3.Padding.XXSmall),
            right = UDim.new(0, u3.Padding.XXSmall),
        },
    }
    local v7 = {
        CornerRadius = React.createElement(
            "UICorner",
            {CornerRadius = UDim.new(0, u3.Radius.Medium)}
        ),
        HeaderSlot = a1.renderHeaderSlot(),
        HoverFrame = React.createElement(
            "Frame",
            {ZIndex = 2, Size = UDim2.fromScale(1, 1), BackgroundTransparency = v2},
            {
                CornerRadius = React.createElement(
                    "UICorner",
                    {CornerRadius = UDim.new(0, u3.Radius.Medium)}
                ),
            }
        ),
    }
    local createElement_7 = React.createElement
    local v8 = {
        Size = UDim2.fromScale(1, 1),
        BackgroundColor3 = u3.Color.Surface.Surface_200.Color3,
        BackgroundTransparency = a1.BackgroundTransparency or 0,
    }
    local v9 = {
        CornerRadius = React.createElement(
            "UICorner",
            {CornerRadius = UDim.new(0, u3.Radius.Medium)}
        ),
    }
    local createElement_9 = React.createElement
    local v10 = {Color = u3.Color.Stroke.Default.Color3}
    local Transparency = if not a1.isActive then
        u3.Color.State.Press.Transparency
    else
        u3.Color.Selection.End.Transparency
    v10.Transparency = Transparency
    v10.Thickness = u3.Stroke.Thick
    v9.Stroke = createElement_9("UIStroke", v10)
    v7.BorderFrame = createElement_7("Frame", v8, v9)
    v7.AXTooltip = FFlagAXSlotBasedEditorCategoryTooltip
        and React.createElement(
            AXTooltip,
            {
                popoverSide = "Top",
                tooltipLocalizationKey = "Feature.Avatar.Tooltip.CustomizeOverhaulSubcategories",
                tooltipStorageKey = u44,
                dismissTooltipRef = u31,
                showTooltip = a1.showSecondCategoryTooltip,
            }
        )
    v1.headerSlot = createElement_2(
        ItemCardHeader,
        {LayoutOrder = 1, BackgroundTransparency = 1},
        createElement_3(View, v6, v7)
    )
    v1.footerSlot = React.createElement(
        SlotItemCardFooter,
        {
            LayoutOrder = 2,
            title = a1.title,
            TextXAlignment = Enum.TextXAlignment.Center,
        }
    )

    return (createElement(ItemCard, v1))
end))