-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatConversation.MessageReactions.MessageReactionPicker
-- Decompile time: 20.94 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local ReactOtter = require(Parent.ReactOtter)
local ReactRoblox = require(Parent.ReactRoblox)
local Reactions = require(Parent.Reactions)
local SignalsReact = require(Parent.SignalsReact)
local GetMessageReactionPickerStore = require(AppChat.Stores.GetMessageReactionPickerStore)
local FocusedBubbleContext = require(script.Parent.Parent.Bubble.FocusedBubbleContext)
local MessageReactionChip = require(script.Parent.MessageReactionChip)
local getFocusedMessageOffset = require(script.Parent.Parent.Utils.getFocusedMessageOffset)
local useMessageReactionPickerViewModel = require(script.Parent.useMessageReactionPickerViewModel)
local StateLayerAffordance = Foundation.Enums.StateLayerAffordance
local u57 = Vector2.new(1, 0)
local u58 = {frequency = 3, dampingRatio = 1, restingVelocityLimit = 0.05, restingPositionLimit = 0.0005}

local function ignorePress() -- Line: 54
end

local function getAnchorPosition(a1, a2, a3) -- Line: 56; types: a1: userdata, a2: boolean, a3: userdata
    local X = a1.AbsolutePosition.X
    return (Vector2.new(X + (if not a2 then a1.AbsoluteSize.X else 0), a1.AbsolutePosition.Y))
        - a3.AbsolutePosition
end

local function toScale(a1, a2) -- Line: 61; types: a1: userdata, a2: userdata
    local v1 = a1 / a2
    return UDim2.fromScale(v1.X, v1.Y)
end

local function getSlot(a1) -- Line: 66; types: a1: userdata
    local Parent = a1.Parent

    if Parent ~= nil and Parent:IsA("GuiObject") then
        return Parent
    end

    return nil
end

local function OpenReactionPickerContent(a1)
    -- Line: 71
    -- upvalues: Foundation (val), React (val), ReactOtter (val), u58 (val), useMessageReactionPickerViewModel (val)
    -- upvalues: getFocusedMessageOffset (val), toScale (val), u57 (val), ReactRoblox (val), StateLayerAffordance (val)
    -- upvalues: FocusedBubbleContext (val), MessageReactionChip (val), ignorePress (val), Reactions (val)
    local u4 = Foundation.Hooks.useTokens()
    local reducedMotion = Foundation.Hooks.usePreferences().reducedMotion
    local openPicker = a1.openPicker
    local isOpen = a1.isOpen
    local onClosed = a1.onClosed
    local v1 = {onClosed}
    local v2 = React.useCallback(
        function(a1) -- Line: 78; upvalues: onClosed (val); types: a1: number
            if a1 == 0 then
                onClosed()
            end
        end,
        v1
    )
    local u23, u24 = ReactOtter.useAnimatedBinding(0, v2)
    local v3 = {isOpen, reducedMotion}

    React.useEffect(
        function()
            -- Line: 84
            -- upvalues: isOpen (val), reducedMotion (val), ReactOtter (upval), u58 (upval), u24 (val)
            local v1 = if not isOpen then 0 else 1
            u24(if not reducedMotion then ReactOtter.spring(v1, u58) else ReactOtter.instant(v1))
        end,
        v3
    )

    local u35, v4 = React.useState(nil)
    local v5 = {u35}
    local v6 = useMessageReactionPickerViewModel(
        openPicker,
        isOpen,
        (React.useMemo(
            function() -- Line: 93; upvalues: u35 (val)
                return {current = u35}
            end,
            v5
        ))
    )
    local useMemo_2 = React.useMemo
    local v7 = {openPicker, a1.overlay, a1.messageAreaRef, u4}
    local u56 = useMemo_2(
        function() -- Line: 99; upvalues: openPicker (val), a1 (val), u4 (val), getFocusedMessageOffset (upval)
            local zero_2
            local bubble = openPicker.bubble
            local isIncoming = openPicker.isIncoming
            local overlay = a1.overlay
            local X = bubble.AbsolutePosition.X
            local v1 = (Vector2.new(X + (if not isIncoming then bubble.AbsoluteSize.X else 0), bubble.AbsolutePosition.Y))
                - overlay.AbsolutePosition
            local current = a1.messageAreaRef.current
            local zero = if not current then
                Vector2.zero
            else
                current.AbsolutePosition - a1.overlay.AbsolutePosition
            local AbsoluteSize = if not current then
                a1.overlay.AbsoluteSize
            else
                current.AbsoluteSize
            local v2 = u4.Size.Size_1000 + 2 * u4.Padding.Small
                + u4.Size.Size_300
            local v3 = math.max(getFocusedMessageOffset(v1.Y, bubble.AbsoluteSize.Y, v2, u4.Padding.Large, zero.Y + AbsoluteSize.Y), zero.Y - v1.Y)
            local v4 = if not openPicker.isIncoming then
                v1.X - u4.Padding.XSmall
            else
                zero.X + u4.Padding.XLarge
            local Parent = bubble.Parent
            local v5 = if Parent == nil then nil else if not Parent:IsA("GuiObject") then nil else Parent
            local v6 = {
                homePosition = v1,
                openPosition = Vector2.new(v4, v1.Y + v3),
                slot = v5,
            }

            if not v5 then
                zero_2 = Vector2.zero
            else
                local isIncoming_2 = openPicker.isIncoming
                local overlay_2 = a1.overlay
                local X_3 = v5.AbsolutePosition.X
                zero_2 = v1
                    - ((Vector2.new(X_3 + (if not isIncoming_2 then v5.AbsoluteSize.X else 0), v5.AbsolutePosition.Y))
                        - overlay_2.AbsolutePosition)
            end

            v6.slotOffset = zero_2
            v6.areaPosition = zero
            v6.areaSize = AbsoluteSize
            v6.bubbleSize = bubble.AbsoluteSize

            return v6
        end,
        v7
    )
    local useMemo_3 = React.useMemo
    local v8 = {u23, u56, isOpen, openPicker, a1.overlay}
    local v9 = useMemo_3(
        function()
            -- Line: 135
            -- upvalues: u56 (val), u23 (val), isOpen (val), openPicker (val), a1 (val), toScale (upval)
            local slot = u56.slot
            return u23:map(function(a1_2)
                -- Line: 137
                -- upvalues: isOpen (upval), slot (val), u56 (upval), openPicker (upval), a1 (upval), toScale (upval)
                -- types: a1_2: number
                local homePosition

                if isOpen then
                    homePosition = u56.homePosition
                elseif slot ~= nil then
                    local v1 = slot
                    local isIncoming = openPicker.isIncoming
                    local overlay = a1.overlay
                    local X = v1.AbsolutePosition.X
                    homePosition = (Vector2.new(X + (if not isIncoming then v1.AbsoluteSize.X else 0), v1.AbsolutePosition.Y))
                        - overlay.AbsolutePosition
                        + u56.slotOffset
                else
                    homePosition = u56.homePosition
                end

                local v2 = homePosition:Lerp(u56.openPosition, a1_2)
                local openPosition_2 = if not isOpen then homePosition else u56.openPosition

                if (v2 - openPosition_2).Magnitude < 0.5 then
                    v2 = openPosition_2
                end

                return toScale(v2 - u56.areaPosition, u56.areaSize)
            end)
        end,
        v8
    )
    local u70 = false

    if u56.openPosition ~= u56.homePosition then
        u70 = isOpen
    end

    local v10 = {u70}
    v8 = React.useMemo(
        function() -- Line: 151; upvalues: u70 (val)
            return {isUngrouped = u70}
        end,
        v10
    )
    local v11 = {u4, u23}
    local v12 = React.useMemo(
        function() -- Line: 155; upvalues: u4 (val), u23 (val)
            local Backdrop = u4.Color.Common.Backdrop
            return u23:map(function(a1) -- Line: 157; upvalues: Backdrop (val); types: a1: number
                return {
                    Color3 = Backdrop.Color3,
                    Transparency = math.lerp(1, Backdrop.Transparency, a1),
                }
            end)
        end,
        v11
    )
    v10 = if not openPicker.isIncoming then u57 else nil
    local createElement = React.createElement
    local Fragment = React.Fragment
    local v13 = {}
    local createPortal = ReactRoblox.createPortal
    local v14 = {
        ReactionPickerBackdrop = React.createElement(
            Foundation.View,
            {
                tag = "size-full",
                ZIndex = 1,
                testId = "MessageReactionPickerBackdrop",
                backgroundStyle = v12,
                stateLayer = {affordance = StateLayerAffordance.None},
                onActivated = v6.onDismiss,
                isDisabled = not isOpen,
            }
        ),
        ReactionPickerBarAnchor = React.createElement(
            Foundation.View,
            {
                Position = UDim2.fromOffset(u56.openPosition.X, u56.openPosition.Y),
                Size = UDim2.fromOffset(u56.bubbleSize.X, u56.bubbleSize.Y),
                AnchorPoint = v10,
                ref = v4,
            }
        ),
    }
    local createElement_4 = React.createElement
    local View_3 = Foundation.View
    local v15 = {tag = "clip", ZIndex = 2}
    local v16 = u56.areaPosition / a1.overlay.AbsoluteSize
    v15.Position = UDim2.fromScale(v16.X, v16.Y)
    v16 = u56.areaSize / a1.overlay.AbsoluteSize
    v15.Size = UDim2.fromScale(v16.X, v16.Y)
    v14.ReactionPickerArea = createElement_4(
        View_3,
        v15,
        {
            ReactionPickerBubble = React.createElement(
                Foundation.View,
                {
                    tag = "auto-xy",
                    testId = "MessageReactionPickerBubble",
                    Position = v9,
                    AnchorPoint = v10,
                },
                {
                    Message = React.createElement(
                        Foundation.View,
                        {
                            tag = {
                                ["col auto-xy"] = true,
                                ["align-x-left"] = openPicker.isIncoming,
                                ["align-x-right"] = not openPicker.isIncoming,
                            },
                        },
                        {
                            Bubble = React.createElement(
                                FocusedBubbleContext.Provider,
                                {value = v8},
                                openPicker.renderBubble()
                            ),
                            ReactionChip = React.createElement(
                                MessageReactionChip,
                                {
                                    layoutOrder = 1,
                                    isDisabled = true,
                                    conversationId = openPicker.conversationId,
                                    messageId = openPicker.messageId,
                                    isIncoming = openPicker.isIncoming,
                                }
                            ),
                        }
                    ),
                    InputShield = React.createElement(
                        Foundation.View,
                        {
                            tag = "size-full",
                            ZIndex = 2,
                            testId = "MessageReactionPickerBubbleShield",
                            stateLayer = {affordance = StateLayerAffordance.None},
                            onActivated = ignorePress,
                        }
                    ),
                }
            ),
        }
    )
    v13.Overlay = createPortal(v14, a1.overlay)
    v13.Picker = React.createElement(Reactions.ReactionPickerPopover, v6)

    return createElement(Fragment, nil, v13)
end

local function OpenReactionPicker(a1)
    -- Line: 233
    -- upvalues: Foundation (val), React (val), OpenReactionPickerContent (val)
    local v1 = Foundation.Hooks.useOverlay()

    if v1 == nil then
        return nil
    end

    return React.createElement(
        OpenReactionPickerContent,
        {
            messageAreaRef = a1.messageAreaRef,
            openPicker = a1.openPicker,
            isOpen = a1.isOpen,
            onClosed = a1.onClosed,
            overlay = v1,
        }
    )
end

return React.memo(function(a1)
    -- Line: 249
    -- upvalues: GetMessageReactionPickerStore (val), SignalsReact (val), React (val), OpenReactionPicker (val)
    -- types: a1: table
    local v1 = GetMessageReactionPickerStore(false)
    local v2 = SignalsReact.useSignalState(v1.getOpenPicker)
    local v3 = SignalsReact.useSignalState(v1.getShownPicker)

    if v3 == nil then
        return nil
    end

    return React.createElement(
        OpenReactionPicker,
        {
            messageAreaRef = a1.messageAreaRef,
            openPicker = v3,
            isOpen = v2 ~= nil,
            onClosed = v1.onPickerClosed,
        }
    )
end)