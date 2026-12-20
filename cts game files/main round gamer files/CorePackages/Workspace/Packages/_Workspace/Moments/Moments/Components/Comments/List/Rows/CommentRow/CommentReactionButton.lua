-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.Comments.List.Rows.CommentRow.CommentReactionButton
-- Decompile time: 14.32 ms

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local BuilderIcons = require(Parent.BuilderIcons)
local Foundation = require(Parent.Foundation)
local MomentsCommon = require(Parent.MomentsCommon)
local React = require(Parent.React)
local ReactOtter = require(Parent.ReactOtter)
local FFlagMomentsCommentHeartReactions = require(Moments.Flags.FFlagMomentsCommentHeartReactions)
local FFlagMomentsCommentRowRedesign = require(Moments.Flags.FFlagMomentsCommentRowRedesign)
local getColorStyleWithTransparency = require(Moments.Utils.getColorStyleWithTransparency)
local FFlagMomentsUseSharedReactions = require(Moments.Flags.FFlagMomentsUseSharedReactions)
local Icon = Foundation.Icon
local Text = Foundation.Text
local View = Foundation.View
local IconSize = Foundation.Enums.IconSize
local useTokens = Foundation.Hooks.useTokens
local Reaction = if not FFlagMomentsUseSharedReactions then
    MomentsCommon.Components.Reaction
else
    require(Parent.Reactions.Reaction)
local ReactionAssets = MomentsCommon.Components.ReactionAssets
local ReactionSize = MomentsCommon.Enums.ReactionSize
local ReactionType = MomentsCommon.Enums.ReactionType
local u57 = {Transparency = 0}
u57.Color3 = Color3.new(1, 1, 1)
local u63 = {frequency = 5, dampingRatio = 0.5}
local u64 = {frequency = 6, dampingRatio = 1}

return React.memo(function(a1)
    -- Line: 52
    -- upvalues: useTokens (val), ReactOtter (val), React (val), u63 (val), u64 (val)
    -- upvalues: FFlagMomentsCommentRowRedesign (val), getColorStyleWithTransparency (val), u57 (val)
    -- upvalues: ReactionAssets (val), ReactionSize (val), FFlagMomentsUseSharedReactions (val), View (val), Icon (val)
    -- upvalues: FFlagMomentsCommentHeartReactions (val), BuilderIcons (val), IconSize (val), Reaction (val)
    -- upvalues: ReactionType (val), Text (val)
    -- types: a1: table
    local u2 = useTokens()
    local v1 = ("moments-comment-reaction-button-%*"):format(a1.commentId)
    local v2, u16 = ReactOtter.useAnimatedBinding(if not a1.isReactionSelected then 0 else 1)
    local u23 = React.useRef({commentId = a1.commentId, isReactionSelected = a1.isReactionSelected})
    local useLayoutEffect = React.useLayoutEffect
    local v3 = {a1.commentId, a1.isReactionSelected}

    useLayoutEffect(
        function() -- Line: 58; upvalues: u23 (val), a1 (val), u16 (val), ReactOtter (upval), u63 (upval), u64 (upval)
            local current = u23.current
            u23.current = {commentId = a1.commentId, isReactionSelected = a1.isReactionSelected}
            local v1 = if not a1.isReactionSelected then 0 else 1

            if current.commentId ~= a1.commentId then
                u16((ReactOtter.instant(v1)))
                return
            end

            if current.isReactionSelected ~= a1.isReactionSelected then
                u16(ReactOtter.spring(v1, if not a1.isReactionSelected then u64 else u63))
            end
        end,
        v3
    )

    local Emphasis = if not FFlagMomentsCommentRowRedesign then
        u2.Color.Content.Default
    else
        u2.Color.Content.Emphasis
    local v4 = v2:map(function(a1)
        -- Line: 74
        -- upvalues: getColorStyleWithTransparency (upval), Emphasis (val)
        -- types: a1: number
        return getColorStyleWithTransparency(Emphasis, (math.clamp(a1, 0, 1)))
    end)
    v3 = v2:map(function(a1) -- Line: 77; types: a1: number
        return (math.lerp(1, 0.6, (math.clamp(a1, 0, 1))))
    end)
    local v5 = v2:map(function(a1)
        -- Line: 80
        -- upvalues: getColorStyleWithTransparency (upval), u57 (upval)
        -- types: a1: number
        return getColorStyleWithTransparency(u57, 1 - math.clamp(a1, 0, 1))
    end)
    local u63_2 = if not FFlagMomentsCommentRowRedesign then
        1
    else
        u2.Size.Size_400 / ReactionAssets.getSizePixels(ReactionSize.XSmall)

    if FFlagMomentsUseSharedReactions and FFlagMomentsCommentRowRedesign then
        u63_2 = u2.Size.Size_400 / u2.Size.Size_500
    end

    local v6 = v2:map(function(a1) -- Line: 91; upvalues: u63_2 (ref); types: a1: number
        return (math.lerp(0.6, 1, a1)) * u63_2
    end)
    local Small = u2.Padding.Small
    local v7 = a1.rightInset or Small
    local v8 = if not FFlagMomentsCommentRowRedesign then
        Small
    else
        Small - (u2.Size.Size_600 - u2.Size.Size_400) / 2
    local v9 = {u2}
    local v10 = React.useMemo(
        function() -- Line: 108; upvalues: u2 (val)
            return {
                offset = 0,
                radius = UDim.new(0, u2.Radius.Medium),
                borderWidth = u2.Stroke.Thicker,
            }
        end,
        v9
    )
    local createElement = React.createElement
    local v11 = {
        tag = {
            ["size-0-600 auto-x"] = FFlagMomentsCommentRowRedesign,
            ["auto-xy"] = not FFlagMomentsCommentRowRedesign,
        },
        LayoutOrder = a1.LayoutOrder,
    }
    v11.testId = ("moments-comment-reaction-%*"):format(a1.commentId)
    local v12 = {}
    local createElement_2 = React.createElement
    local v13 = {
        tag = "auto-xy",
        AnchorPoint = if not FFlagMomentsCommentRowRedesign then nil else Vector2.new(0, 0.5),
    }
    v13.Position = if not FFlagMomentsCommentRowRedesign then nil else UDim2.new(0, 0, 0.5, -1)
    v13.padding = {
        right = UDim.new(0, v7),
        bottom = if not FFlagMomentsCommentRowRedesign then UDim.new(0, Small) else nil,
    }
    local v14 = {}
    local createElement_3 = React.createElement
    local v15 = {
        tag = "row align-y-center gap-xsmall auto-xy",
        testId = ("moments-comment-reaction-content-%*"):format(a1.commentId),
    }
    v15.GroupTransparency = if not a1.isReactionDisabled then nil else 0.5
    local v16 = {}
    local createElement_4 = React.createElement
    local v17 = {
        LayoutOrder = 1,
        tag = {
            ["size-400-400"] = FFlagMomentsCommentRowRedesign,
            ["size-500-500"] = not FFlagMomentsCommentRowRedesign,
        },
        testId = ("moments-comment-reaction-icon-slot-%*"):format(a1.commentId),
    }
    local v18 = {}
    local createElement_5 = React.createElement
    local v19 = {}
    local createElement_6 = React.createElement
    local v20 = {}
    local Heart = if not FFlagMomentsCommentHeartReactions then
        BuilderIcons.Icon.ThumbUp
    else
        BuilderIcons.Icon.Heart
    v20.name = Heart
    local Small_2 = if not FFlagMomentsCommentRowRedesign then IconSize.Medium else IconSize.Small
    v20.size = Small_2
    v20.style = v4
    v20.AnchorPoint = Vector2.new(0.5, 0.5)
    v20.Position = UDim2.fromScale(0.5, 0.5)
    v20.testId = ("%*--icon"):format(v1)
    v19.Icon = createElement_6(Icon, v20)
    v18.Thumb = createElement_5(
        View,
        {tag = "position-center-center anchor-center-center size-full", scale = v3},
        v19
    )
    local createElement_7 = React.createElement
    local v21 = {}
    local Heart_2 = if not FFlagMomentsCommentHeartReactions then
        ReactionType.ThumbsUp
    else
        ReactionType.Heart
    v21.reactionType = Heart_2
    v21.size = ReactionSize.XSmall
    v21.imageStyle = v5
    v21.scale = v6
    v21.AnchorPoint = Vector2.new(0.5, 0.5)
    v21.Position = UDim2.fromScale(0.5, 0.5)
    v21.testId = ("%*--image"):format(v1)
    v18.Reacted = createElement_7(Reaction, v21)
    v16.IconSlot = createElement_4(View, v17, v18)
    v16.Count = if not a1.isReactionCountHidden then
        React.createElement(
            Text,
            {
                LayoutOrder = 2,
                tag = {
                    ["auto-xy"] = true,
                    ["text-label-small content-emphasis"] = FFlagMomentsCommentRowRedesign,
                    ["text-title-small content-emphasis"] = not FFlagMomentsCommentRowRedesign and a1.isReactionSelected,
                    ["text-body-small content-default"] = not FFlagMomentsCommentRowRedesign and not a1.isReactionSelected,
                },
                Text = a1.reactionCountLabel,
                testId = ("moments-comment-reaction-count-%*"):format(a1.commentId),
            }
        )
    else
        nil
    v14.Content = createElement_3(View, v15, v16)
    v12.PaddedContent = createElement_2(View, v13, v14)
    local createElement_9 = React.createElement
    v13 = {tag = "radius-medium", ZIndex = 2, Position = UDim2.fromOffset(-Small, -v8)}
    v14 = if not FFlagMomentsCommentRowRedesign then
        UDim2.new(1, Small, 1, Small)
    else
        UDim2.new(1, Small, 1, 2 * v8)
    v13.Size = v14
    v13.cursor = v10
    v13.isDisabled = a1.isReactionDisabled
    v13.onActivated = if not a1.isReactionDisabled then a1.onReactionActivated else nil
    v13.selection = {Selectable = not a1.isReactionDisabled}
    v13.testId = v1
    v12.HitArea = createElement_9(View, v13)

    return (createElement(View, v11, v12))
end)