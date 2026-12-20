-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatConversation.Bubble.ChatBubbleContainer
-- Decompile time: 18.35 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local React = require(Parent.React)
local UIBlox = require(Parent.UIBlox)
local ColorSystem = UIBlox.Common.Style.ColorSystem
local Cryo = require(Parent.Cryo)
local ChatBubbleEnum = require(script.Parent.ChatBubbleEnum)
local ChatBubbleGroupable = require(script.Parent.ChatBubbleGroupable)
local useStyle = UIBlox.Core.Style.useStyle
local useSelectedTheme = require(Parent.RoactUtils).Hooks.useSelectedTheme
local RepliedToMarker = require(script.Parent.RepliedToMarker)
local FocusedBubbleContext = require(script.Parent.FocusedBubbleContext)
local Foundation = require(Parent.Foundation)
local useTokens = Foundation.Hooks.useTokens
local useCursor = Foundation.Hooks.useCursor
local ColorMode = Foundation.Enums.ColorMode
local unfilteredMessageColorConfig = require(AppChat.Flags.unfilteredMessageColorConfig)
local FFlagAppChatConsoleFocusFixes = require(AppChat.Flags.FFlagAppChatConsoleFocusFixes)
local FFlagAppChatBubbleThemeTokens = require(AppChat.Flags.FFlagAppChatBubbleThemeTokens)
local FFlagAppChatEnableReactions = (require(Parent.SharedFlags)).FFlagAppChatEnableReactions
local BUBBLE_VARIANTS = ChatBubbleEnum.BUBBLE_VARIANTS
local u72 = {
    isIncoming = false,
    hasTail = false,
    padding = 12,
    LayoutOrder = 0,
    isPending = false,
    isAssetCard = false,
    isRepliedTo = false,
    isPressed = false,
    isLastMessageInMessageGroup = false,
}

u72[React.Change.AbsoluteSize] = function(a1) -- Line: 51
end

return React.memo(function(a1)
    -- Line: 54
    -- upvalues: Cryo (val), u72 (val), useTokens (val), useCursor (val), FFlagAppChatConsoleFocusFixes (val)
    -- upvalues: Foundation (val), useStyle (val), useSelectedTheme (val), React (val)
    -- upvalues: FFlagAppChatEnableReactions (val), FocusedBubbleContext (val), FFlagAppChatBubbleThemeTokens (val)
    -- upvalues: ColorMode (val), ColorSystem (val), unfilteredMessageColorConfig (val), BUBBLE_VARIANTS (val)
    -- upvalues: ChatBubbleEnum (val), ChatBubbleGroupable (val), RepliedToMarker (val)
    -- types: a1: table
    local SINGLE
    local u6 = Cryo.Dictionary.join(u72, a1)
    local u8 = useTokens()
    local v1 = useCursor(
        if not FFlagAppChatConsoleFocusFixes then
            Foundation.Enums.CursorType.RoundedSlot
        else
            {radius = UDim.new(0, u8.Size.Size_500)}
    )
    local v2 = useStyle()
    local children = u6.children or {}
    local isIncoming = u6.isIncoming
    local isPending = u6.isPending
    local u33 = useSelectedTheme()
    local v3, u40 = React.useState(v2.Theme.UIDefault)
    local v4 = if not FFlagAppChatEnableReactions then nil else React.useContext(FocusedBubbleContext)

    local function setBubbleStyle()
        -- Line: 73
        -- upvalues: u6 (val), FFlagAppChatBubbleThemeTokens (upval), u8 (val), u33 (val), ColorMode (upval)
        -- upvalues: ColorSystem (upval), isIncoming (val), u40 (val)
        local v1, v2, v3

        if not u6.isRepliedTo then
            if u6.isRepliedTo then
                v2 = {Transparency = 0}
                v3 = if u33 ~= string.lower(ColorMode.Light) then
                    ColorSystem.Gray[90]
                else
                    ColorSystem.Gray[30]
                v2.Color = v3
                v1 = v2
            else
                v1 = if u6.isAssetCard then
                    {
                        Color = u8.Color.Shift.Shift_400.Color3,
                        Transparency = u8.Color.Shift.Shift_400.Transparency,
                    }
                else
                    if not isIncoming then
                        {
                            Color = u8.Color.System.Emphasis.Color3,
                            Transparency = u8.Color.System.Emphasis.Transparency,
                        }
                    else
                        {
                            Color = u8.Color.Shift.Shift_400.Color3,
                            Transparency = u8.Color.Shift.Shift_400.Transparency,
                        }
            end
        elseif FFlagAppChatBubbleThemeTokens then
            v1 = {
                Color = u8.Color.Shift.Shift_200.Color3,
                Transparency = u8.Color.Shift.Shift_200.Transparency,
            }
        elseif u6.isRepliedTo then
            v2 = {Transparency = 0}
            v3 = if u33 ~= string.lower(ColorMode.Light) then
                ColorSystem.Gray[90]
            else
                ColorSystem.Gray[30]
            v2.Color = v3
            v1 = v2
        else
            v1 = if u6.isAssetCard then
                {
                    Color = u8.Color.Shift.Shift_400.Color3,
                    Transparency = u8.Color.Shift.Shift_400.Transparency,
                }
            else
                if not isIncoming then
                    {
                        Color = u8.Color.System.Emphasis.Color3,
                        Transparency = u8.Color.System.Emphasis.Transparency,
                    }
                else
                    {
                        Color = u8.Color.Shift.Shift_400.Color3,
                        Transparency = u8.Color.Shift.Shift_400.Transparency,
                    }
        end

        u40(v1)
    end

    local function setPressedBubbleStyle()
        -- Line: 110
        -- upvalues: u6 (val), FFlagAppChatBubbleThemeTokens (upval), isIncoming (val), u8 (val), u40 (val), u33 (val)
        -- upvalues: ColorMode (upval), ColorSystem (upval), unfilteredMessageColorConfig (upval)
        if not u6.isRepliedTo and not u6.isPending then
            local v1, v2

            if FFlagAppChatBubbleThemeTokens then
                local Press, v3

                if isIncoming then
                    Press = u8.Color.State.Press
                    v3 = {Color = Press.Color3, Transparency = Press.Transparency}
                elseif not u6.isAssetCard then
                    v3 = {
                        Color = u8.Color.Extended.Blue.Blue_1000.Color3,
                        Transparency = u8.Color.Extended.Blue.Blue_1000.Transparency,
                    }
                else
                    Press = u8.Color.State.Press
                    v3 = {Color = Press.Color3, Transparency = Press.Transparency}
                end

                u40(v3)

                return
            end

            if isIncoming then
                v1 = {Transparency = 0.35}
                v2 = if u33 ~= string.lower(ColorMode.Light) then
                    ColorSystem.Gray[70]
                else
                    ColorSystem.Gray[50]
                v1.Color = v2
            elseif u6.isAssetCard then
                v1 = {Transparency = 0.4}
                v2 = if u33 ~= string.lower(ColorMode.Light) then
                    ColorSystem.Gray[70]
                else
                    ColorSystem.Gray[50]
                v1.Color = v2
            else
                v1 = {}
                local UnfilteredMessagePressedLightColor3 = if u33 ~= ColorMode.Light then
                    unfilteredMessageColorConfig.UnfilteredMessagePressedDarkColor3
                else
                    unfilteredMessageColorConfig.UnfilteredMessagePressedLightColor3
                v1.Color = UnfilteredMessagePressedLightColor3
                v1.Transparency = unfilteredMessageColorConfig.UnfilteredMessageTransparency
            end

            u40(v1)
        end
    end

    local useLayoutEffect = React.useLayoutEffect
    local v5 = {
        u6.isPressed,
        u6.isRepliedTo,
        u33,
        isIncoming,
        isPending,
        u6.isAssetCard,
    }

    useLayoutEffect(
        function() -- Line: 169; upvalues: u6 (val), setPressedBubbleStyle (val), setBubbleStyle (val)
            if u6.isPressed then
                setPressedBubbleStyle()
                return
            end

            setBubbleStyle()
        end,
        v5
    )

    local function getBubbleVariant(a1, a2, a3) -- Line: 186; upvalues: BUBBLE_VARIANTS (upval)
        if a1 and a2 then
            return BUBBLE_VARIANTS.SINGLE
        end

        if a3 then
            return BUBBLE_VARIANTS.SINGLE
        end

        if a1 then
            return BUBBLE_VARIANTS.TOP
        end

        if a2 then
            return BUBBLE_VARIANTS.BOTTOM
        end

        return BUBBLE_VARIANTS.MIDDLE
    end

    local v6 = {Color3 = v3.Color, Transparency = v3.Transparency}

    if v4 then
        v6 = {
            Transparency = 0,
            Color3 = u8.Color.Surface.Surface_0.Color3:Lerp(v3.Color, 1 - v3.Transparency),
        }
    end

    local createElement = React.createElement
    local View = Foundation.View
    local v7 = {tag = "size-0-0 auto-xy", BackgroundTransparency = 1, LayoutOrder = u6.LayoutOrder}
    v7.selection = {
        Selectable = if not FFlagAppChatConsoleFocusFixes then true else not u6.isRepliedTo,
        SelectionImageObject = v1,
    }
    local v8 = {FillDirection = Enum.FillDirection.Horizontal}
    v8.HorizontalAlignment = isIncoming and Enum.HorizontalAlignment.Left
        or Enum.HorizontalAlignment.Right
    v8.Padding = UDim.new(0, ChatBubbleEnum.REPLIED_TO_MARKER_GAP)
    v7.layout = v8
    v7.ref = if not FFlagAppChatConsoleFocusFixes then nil else u6.bubbleRef
    v8 = {}
    local createElement_2 = React.createElement
    local v9 = {
        layoutOrder = 1,
        alignment = isIncoming and Enum.HorizontalAlignment.Left or Enum.HorizontalAlignment.Right,
        children = children,
        imageStyle = v6,
        padding = u6.padding,
    }

    if not v4 or not v4.isUngrouped then
        local hasTail = u6.hasTail
        local isLastMessageInMessageGroup = u6.isLastMessageInMessageGroup
        local isRepliedTo = u6.isRepliedTo
        SINGLE = if not hasTail then
            if not isRepliedTo then
                if not hasTail then
                    if not isLastMessageInMessageGroup then
                        BUBBLE_VARIANTS.MIDDLE
                    else
                        BUBBLE_VARIANTS.BOTTOM
                else
                    BUBBLE_VARIANTS.TOP
            else
                BUBBLE_VARIANTS.SINGLE
        else
            if isLastMessageInMessageGroup then
                BUBBLE_VARIANTS.SINGLE
            else
                if not isRepliedTo then
                    if not hasTail then
                        if not isLastMessageInMessageGroup then
                            BUBBLE_VARIANTS.MIDDLE
                        else
                            BUBBLE_VARIANTS.BOTTOM
                    else
                        BUBBLE_VARIANTS.TOP
                else
                    BUBBLE_VARIANTS.SINGLE
    else
        SINGLE = BUBBLE_VARIANTS.SINGLE
    end

    v9.variant = SINGLE
    v8.bubble = createElement_2(ChatBubbleGroupable, v9)
    v8.repliedToMarker = if not u6.isRepliedTo then
        nil
    else
        React.createElement(
            RepliedToMarker,
            {isIncoming = isIncoming, layoutOrder = if not u6.isIncoming then 2 else 0}
        )

    return createElement(View, v7, v8)
end)