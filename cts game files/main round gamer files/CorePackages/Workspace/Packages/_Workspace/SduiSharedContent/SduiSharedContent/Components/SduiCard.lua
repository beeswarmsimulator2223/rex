-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiSharedContent.SduiSharedContent.Components.SduiCard
-- Decompile time: 15.90 ms

local Parent = script:FindFirstAncestor("SduiSharedContent").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local LoadableImage = require(Parent.UIBlox).App.Loading.LoadableImage
local TextSize = require(Parent.TextSize)
local SignalsReact = require(Parent.SignalsReact)

require(Parent.SduiCompat)

local View = Foundation.View
local Text = Foundation.Text
local Button = Foundation.Button
local useTokens = Foundation.Hooks.useTokens
local useCursor = Foundation.Hooks.useCursor
local ButtonVariant = Foundation.Enums.ButtonVariant
local InputSize = Foundation.Enums.InputSize
local CursorType = Foundation.Enums.CursorType
local StateLayerAffordance = Foundation.Enums.StateLayerAffordance
local SharedFlags = require(Parent.SharedFlags)
local FFlagFixSduiCardFocusNavScroll = SharedFlags.FFlagFixSduiCardFocusNavScroll
local FFlagLuaAppConfigureSduiCardImageScaleType = SharedFlags.FFlagLuaAppConfigureSduiCardImageScaleType
local FFlagSduiCardBackgroundClickable = SharedFlags.FFlagSduiCardBackgroundClickable

local function u48() -- Line: 35
end

return React.memo(function(a1)
    -- Line: 64
    -- upvalues: useTokens (val), FFlagFixSduiCardFocusNavScroll (val), useCursor (val), CursorType (val)
    -- upvalues: SignalsReact (val), TextSize (val), React (val), View (val), u48 (val)
    -- upvalues: FFlagSduiCardBackgroundClickable (val), StateLayerAffordance (val), Text (val), Button (val)
    -- upvalues: ButtonVariant (val), InputSize (val), LoadableImage (val)
    -- upvalues: FFlagLuaAppConfigureSduiCardImageScaleType (val)
    -- types: a1: table
    local v1, v2, v3
    local v4 = useTokens()
    local u8 = if not FFlagFixSduiCardFocusNavScroll then nil else useCursor(CursorType.RoundedRect)
    local Size_2500 = v4.Size.Size_2500
    local v5 = SignalsReact.useSignalState(function(a1) -- Line: 69; upvalues: TextSize (upval)
        return TextSize.getTextSizeStore(a1).getTextSizeOffset(a1)
    end)
    local v6 = nil

    if a1.descriptionMaxLines and 0 < a1.descriptionMaxLines then
        local BodyMedium = v4.Typography.BodyMedium
        v6 = math.ceil(a1.descriptionMaxLines * (BodyMedium.FontSize + v5) * BodyMedium.LineHeight)
    end

    local v7, u36 = React.useState(0)
    local v8 = React.useCallback(
        function(a1) -- Line: 81; upvalues: u36 (val); types: a1: userdata
            u36(a1.AbsoluteSize.Y)
        end,
        {}
    )

    if not FFlagFixSduiCardFocusNavScroll then
        v3 = nil
    else
        local useMemo = React.useMemo
        local v9 = {u8, a1.selectionOrder}
        v3 = useMemo(
            function() -- Line: 86; upvalues: u8 (val), a1 (val)
                return {
                    Selectable = true,
                    SelectionImageObject = u8,
                    SelectionOrder = a1.selectionOrder,
                }
            end,
            v9
        )
    end

    local createElement = React.createElement
    local v10 = {tag = "size-full-0 row auto-y stroke-default"}
    local backgroundStyle = a1.backgroundStyle or v4.Color.Surface.Surface_100
    v10.backgroundStyle = backgroundStyle
    local cornerRadius = a1.cornerRadius or UDim.new(0, v4.Radius.Medium)
    v10.cornerRadius = cornerRadius
    v10.selection = v3
    v10.onStateChanged = if not FFlagFixSduiCardFocusNavScroll then nil else u48
    v10.stateLayer = if not FFlagFixSduiCardFocusNavScroll
        or not (if not FFlagSduiCardBackgroundClickable then true else a1.backgroundOnActivated == nil) then
        nil
    else
        {affordance = StateLayerAffordance.None}
    v10.onActivated = if not FFlagSduiCardBackgroundClickable then nil else a1.backgroundOnActivated
    v10.AnchorPoint = a1.anchorPoint
    v10.LayoutOrder = a1.layoutOrder
    v10.Position = a1.position
    v10.Size = a1.size
    v10.ZIndex = a1.zIndex
    v10.testId = a1.testId
    local v11 = {}
    local createElement_2 = React.createElement
    local v12 = {
        tag = "flex-between size-full-0 auto-y col gap-xsmall padding-top-large padding-bottom-large padding-left-large padding-right-small",
        LayoutOrder = 1,
    }
    local new = UDim2.new
    local v13 = UDim.new(1, -Size_2500)
    v12.Size = new(v13, a1.size and a1.size.Height or UDim.new(0, 0))
    v12.onAbsoluteSizeChanged = v8
    local v14 = {}
    local createElement_3 = React.createElement
    local v15 = {}
    local createElement_4 = React.createElement
    local v16 = {
        tag = "size-full-0 auto-y text-align-x-left text-wrap text-label-large content-emphasis",
        LayoutOrder = 1,
        Text = a1.titleText,
    }
    v15.Title = createElement_4(Text, v16)

    if not a1.descriptionText then
        v2 = nil
    else
        local createElement_5 = React.createElement
        v2 = createElement_5(
            Text,
            {
                LayoutOrder = 2,
                Text = a1.descriptionText,
                fontStyle = v4.Typography.BodyMedium,
                sizeConstraint = if not v6 then nil else {MaxSize = Vector2.new((1 / 0), v6)},
                tag = {
                    ["size-full-0 auto-y text-align-x-left text-wrap"] = true,
                    ["text-truncate-split"] = not not v6,
                },
            }
        )
            or nil
    end

    v15.Subtitle = v2
    v14.TopContent = createElement_3(
        View,
        {tag = "col size-full-0 auto-y gap-xsmall", LayoutOrder = 1},
        v15
    )

    if not a1.ctaText or not a1.ctaOnActivated then
        v13 = nil
    else
        local createElement_6 = React.createElement
        v15 = {}
        local createElement_7 = React.createElement
        v16 = {text = a1.ctaText, onActivated = a1.ctaOnActivated}
        local ctaVariant = a1.ctaVariant or ButtonVariant.SoftEmphasis
        v16.variant = ctaVariant
        local ctaSize = a1.ctaSize or InputSize.Small
        v16.size = ctaSize
        v16.testId = if not a1.testId then nil else ("%*--cta"):format(a1.testId)
        v15.CTAButton = createElement_7(Button, v16)
        v13 = createElement_6(
            View,
            {tag = "auto-xy padding-top-medium", LayoutOrder = 2},
            v15
        )
    end

    v14.CTAContainer = v13
    v11.ContentSection = createElement_2(View, v12, v14)

    if not a1.image then
        v1 = nil
    else
        local createElement_8 = React.createElement
        v12 = {
            LayoutOrder = 2,
            BackgroundTransparency = 1,
            showFailedStateWhenLoadingFailed = false,
            useShimmerAnimationWhileLoading = true,
            Image = a1.image,
            Size = UDim2.new(0, Size_2500, 0, v7),
        }
        local Color3 = a1.imageStyle and a1.imageStyle.Color3
            or v4.Color.Content.Emphasis.Color3
        v12.ImageColor3 = Color3
        v12.ImageTransparency = a1.imageStyle and a1.imageStyle.Transparency or 0
        v12.ScaleType = FFlagLuaAppConfigureSduiCardImageScaleType and a1.imageScaleType
            or Enum.ScaleType.Crop
        local cornerRadius_2 = a1.cornerRadius or UDim.new(0, v4.Radius.Medium)
        v12.cornerRadius = cornerRadius_2
        v1 = createElement_8(LoadableImage, v12)
    end

    v11.ImageSection = v1

    return createElement(View, v10, v11)
end)