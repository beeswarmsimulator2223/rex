-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.Feed.Items.Moment.TopContent.ActionRail.ReactionButton.ReactionButton
-- Decompile time: 16.44 ms

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local BuilderIcons = require(Parent.BuilderIcons)
local Foundation = require(Parent.Foundation)
local MomentsCommon = require(Parent.MomentsCommon)
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)
local ReactOtter = require(Parent.ReactOtter)
local FFlagMomentsFeedHeartReactions = require(Moments.Flags.FFlagMomentsFeedHeartReactions)
local FFlagMomentsUseSharedReactions = require(Moments.Flags.FFlagMomentsUseSharedReactions)
local Icon = Foundation.Icon
local View = Foundation.View
local Popover = Foundation.Popover
local IconSize = Foundation.Enums.IconSize
local PopoverAlign = Foundation.Enums.PopoverAlign
local PopoverSide = Foundation.Enums.PopoverSide
local Radius = Foundation.Enums.Radius
local useTokens = Foundation.Hooks.useTokens
local useSignalState = SignalsReact.useSignalState
local Reaction = if not FFlagMomentsUseSharedReactions then
    MomentsCommon.Components.Reaction
else
    require(Parent.Reactions.Reaction)
local ReactionPickerPopover = if not FFlagMomentsUseSharedReactions then
    nil
else
    require(Parent.Reactions.ReactionPickerPopover)
local ReactionSize = MomentsCommon.Enums.ReactionSize
local ReactionType = MomentsCommon.Enums.ReactionType
local RailItem = require(script.Parent.Parent.RailItem)
local ReactionPicker = require(script.Parent.ReactionPicker)
local usePickerReactions = require(script.Parent.usePickerReactions)
local MomentContext = require(script.Parent.Parent.Parent.Parent.MomentContext)
local reactionTruthTable = require(script.Parent.Parent.Parent.Parent.Reactions.reactionTruthTable)
local useReactionCommit = require(script.Parent.Parent.Parent.Parent.Reactions.useReactionCommit)
local useMomentGestures = require(script.Parent.Parent.Parent.Parent.Reactions.useMomentGestures)
local getColorStyleWithTransparency = require(Moments.Utils.getColorStyleWithTransparency)
local usePreferredInput = require(Moments.Hooks.usePreferredInput)
local FFlagLuaSupportMicroGamepadPreferredInput = require(Parent.SharedFlags).FFlagLuaSupportMicroGamepadPreferredInput
local Heart = if not FFlagMomentsFeedHeartReactions then
    BuilderIcons.Icon.ThumbUp
else
    BuilderIcons.Icon.Heart
local u139 = {Transparency = 0}
u139.Color3 = Color3.new(1, 1, 1)

local function u145() -- Line: 50
end

return React.memo(function(a1)
    -- Line: 58
    -- upvalues: useTokens (val), usePreferredInput (val), FFlagLuaSupportMicroGamepadPreferredInput (val)
    -- upvalues: MomentContext (val), useReactionCommit (val), useSignalState (val)
    -- upvalues: FFlagMomentsFeedHeartReactions (val), reactionTruthTable (val), React (val), ReactOtter (val)
    -- upvalues: ReactionType (val), useMomentGestures (val), FFlagMomentsUseSharedReactions (val)
    -- upvalues: usePickerReactions (val), getColorStyleWithTransparency (val), u139 (val), RailItem (val), u145 (val)
    -- upvalues: View (val), Icon (val), Heart (val), IconSize (val), Reaction (val), ReactionPickerPopover (val)
    -- upvalues: ReactionSize (val), PopoverSide (val), PopoverAlign (val), Popover (val), Radius (val)
    -- upvalues: ReactionPicker (val)
    -- types: a1: table
    local v1
    local u2 = useTokens()
    local v2 = usePreferredInput()
    local v3 = true

    if v2 ~= Enum.PreferredInput.Gamepad then
        v3 = FFlagLuaSupportMicroGamepadPreferredInput and v2 == Enum.PreferredInput.MicroGamepad
    end

    local store = MomentContext.useMoment().store
    local u16 = useReactionCommit()
    local v4 = useSignalState(store.getIsReactionPickerOpen)
    local v5 = useSignalState(store.getSelectedReaction)
    local u28 = if not FFlagMomentsFeedHeartReactions then
        v5
    else
        reactionTruthTable.normalizeDisplayReaction(v5)
    local u31 = u28 ~= nil
    local v6 = {store}
    local v7 = React.useCallback(
        function() -- Line: 75; upvalues: store (val)
            store.setReactionPickerOpen(false)
        end,
        v6
    )
    v6 = if not u31 then 0 else 1
    local v8, u48 = ReactOtter.useAnimatedBinding(v6)
    local v9 = {u31}

    React.useEffect(
        function() -- Line: 80; upvalues: u48 (val), ReactOtter (upval), u31 (val)
            local v1 = if not u31 then 0 else 1
            u48(
                ReactOtter.spring(
                    v1,
                    {frequency = 6, dampingRatio = 1}
                )
            )
        end,
        v9
    )

    local v10 = React.useRef(if not FFlagMomentsFeedHeartReactions then ReactionType.ThumbsUp else reactionTruthTable.DEFAULT_REACTION)

    if u28 ~= nil then
        v10.current = u28
    end

    local current = u28 or v10.current
    local v11 = {store, u16}
    v9 = React.useCallback(
        function() -- Line: 101; upvalues: store (val), u16 (val)
            if store.getIsReacted(false) then
                u16("tapButton", nil, nil)
            end

            store.setReactionPickerOpen(true)
        end,
        v11
    )
    local v12 = not v3 and not a1.isDisabled
    v11 = useMomentGestures(
        not FFlagMomentsUseSharedReactions and v12,
        {onTap = v9}
    )
    local v13 = nil
    local v14 = nil
    local v15 = nil
    local v16 = nil
    local v17 = nil

    if FFlagMomentsUseSharedReactions then
        v13 = React.useRef(nil)
        v14 = usePickerReactions()
        v1 = {store}
        v15 = React.useCallback(
            function() -- Line: 128; upvalues: store (val)
                store.setReactionPickerOpen(true)
            end,
            v1
        )
        v1 = {store, u16}
        v16 = React.useCallback(
            function(a1, a2) -- Line: 132; upvalues: u16 (val), store (val); types: a2: userdata
                u16("pickerSelect", a2, a1)
                store.setReactionPickerOpen(false)
            end,
            v1
        )
        v1 = {u28}
        v17 = React.useMemo(
            function() -- Line: 137; upvalues: u28 (val)
                if u28 == nil then
                    return nil
                end

                return {[u28] = true}
            end,
            v1
        )
    end

    local v18 = (React.joinBindings({transition = v8, scrub = a1.animationRatio})):map(function(a1)
        -- Line: 152
        -- upvalues: getColorStyleWithTransparency (upval), u2 (val)
        -- types: a1: table
        return getColorStyleWithTransparency(u2.Color.Content.Emphasis, 1 - (1 - a1.transition) * (1 - a1.scrub))
    end)
    local v19 = (React.joinBindings({transition = v8, scrub = a1.animationRatio})):map(function(a1)
        -- Line: 159
        -- upvalues: getColorStyleWithTransparency (upval), u139 (upval)
        -- types: a1: table
        return getColorStyleWithTransparency(u139, 1 - a1.transition * (1 - a1.scrub))
    end)
    v1 = React.createElement(
        RailItem,
        {
            animationRatio = a1.animationRatio,
            isDisabled = a1.isDisabled,
            onActivated = if not v3 then u145 else v9,
            LayoutOrder = a1.LayoutOrder,
            nativeRef = if not FFlagMomentsUseSharedReactions then v11.ref else v13,
            slot = React.createElement(
                View,
                {tag = "size-800-800"},
                {
                    Thumb = React.createElement(
                        Icon,
                        {
                            name = Heart,
                            size = IconSize.Large,
                            style = v18,
                            AnchorPoint = Vector2.new(0.5, 0.5),
                            Position = UDim2.fromScale(0.5, 0.5),
                        }
                    ),
                    Reacted = React.createElement(
                        Reaction,
                        {
                            reactionType = current,
                            size = IconSize.Medium,
                            imageStyle = v19,
                            AnchorPoint = Vector2.new(0.5, 0.5),
                            Position = UDim2.fromScale(0.5, 0.5),
                        }
                    ),
                }
            ),
        }
    )

    if not FFlagMomentsUseSharedReactions then
        return React.createElement(
            Popover.Root,
            {isOpen = v4},
            {
                Anchor = React.createElement(
                    Popover.Anchor,
                    nil,
                    {ReactButton = v1}
                ),
                Content = React.createElement(
                    Popover.Content,
                    {
                        hasArrow = false,
                        side = {offset = 8, position = PopoverSide.Top},
                        align = PopoverAlign.End,
                        radius = Radius.Circle,
                        backgroundStyle = u2.Color.OverMedia.OverMedia_100,
                        onPressedOutside = v7,
                    },
                    {ReactionPicker = React.createElement(ReactionPicker)}
                ),
            }
        )
    end

    assert(ReactionPickerPopover ~= nil, "expected ReactionPickerPopover when FFlagMomentsUseSharedReactions is on")

    local v20 = false

    if v13 ~= nil then
        v20 = v16 ~= nil
    end

    assert(v20, "expected the shared picker hooks when FFlagMomentsUseSharedReactions is on")

    return React.createElement(
        React.Fragment,
        nil,
        {
            ReactButton = v1,
            Picker = React.createElement(
                ReactionPickerPopover,
                {
                    isOpen = v4,
                    anchorRef = v13,
                    onReactionSelected = v16,
                    onDismiss = v7,
                    onOpen = if not v12 then nil else v15,
                    onTap = if not v12 then nil else v9,
                    reactions = v14,
                    reactionSize = ReactionSize.Medium,
                    selectedReactions = v17,
                    side = {offset = 8, position = PopoverSide.Top},
                    align = PopoverAlign.End,
                    backgroundStyle = u2.Color.OverMedia.OverMedia_100,
                }
            ),
        }
    )
end)