-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Reactions.Reactions.Components.ReactionChip
-- Decompile time: 3.61 ms

local Reactions = script:FindFirstAncestor("Reactions")
local Parent = Reactions.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local Reaction = require(Reactions.Components.Reaction)

require(Reactions.Enums.ReactionType)

local abbreviateReactionCount = require(Reactions.Utils.abbreviateReactionCount)
local getTopReactions = require(Reactions.Utils.getTopReactions)
local Image = Foundation.Image
local Text = Foundation.Text
local View = Foundation.View
local useTokens = Foundation.Hooks.useTokens
local getRbxThumb = Foundation.Utility.getRbxThumb
local ThumbnailSize = Foundation.Enums.ThumbnailSize
local ThumbnailType = Foundation.Enums.ThumbnailType

return function(a1)
    -- Line: 36
    -- upvalues: useTokens (val), React (val), getTopReactions (val), Reaction (val), Image (val), getRbxThumb (val)
    -- upvalues: ThumbnailType (val), ThumbnailSize (val), abbreviateReactionCount (val), Text (val), View (val)
    -- types: a1: table
    local createElement_5, v1
    local u2 = useTokens()
    local v2 = a1.testId or "reaction-chip"
    local useMemo = React.useMemo
    local v3 = {a1.reactionCounts}
    local v4 = useMemo(
        function() -- Line: 40; upvalues: getTopReactions (upval), a1 (val)
            return getTopReactions(a1.reactionCounts, 3)
        end,
        v3
    )
    local v5 = {u2}
    local v6 = React.useMemo(
        function() -- Line: 44; upvalues: u2 (val)
            return {
                radius = UDim.new(0, u2.Radius.Circle),
                offset = u2.Size.Size_150,
                borderWidth = u2.Stroke.Thicker,
            }
        end,
        v5
    )

    if v4.totalCount <= 0 then
        return nil
    end

    v3 = UDim2.fromOffset(u2.Size.Size_400, u2.Size.Size_400)
    v5 = false

    if a1.userIds ~= nil then
        v5 = #a1.userIds > 0
    end

    local v7 = {}

    for i, j in v4.reactions do
        createElement_5 = React.createElement
        v1 = {reactionType = j, Size = v3, LayoutOrder = i, testId = ("%*--reaction"):format(v2)}
        v7[j] = (createElement_5(Reaction, v1))
    end

    if v5 then
        local v8
        local userIds = a1.userIds

        for k = 1, (math.min(2, #userIds)) do
            v8 = ("Avatar%*"):format(k)
            v7[v8] = (React.createElement(
                Image,
                {
                    tag = "size-400-400 radius-circle bg-shift-300",
                    Image = getRbxThumb(ThumbnailType.AvatarHeadShot, userIds[k], ThumbnailSize.Small),
                    LayoutOrder = k + 3,
                    testId = ("%*--avatar"):format(v2),
                }
            ))
        end
    elseif 1 < v4.totalCount then
        v7.Count = React.createElement(
            Text,
            {
                tag = "auto-xy text-label-medium content-emphasis",
                LayoutOrder = 4,
                Text = (a1.localizeCount or abbreviateReactionCount)(v4.totalCount),
                testId = ("%*--count"):format(v2),
            }
        )
    end

    local createElement_3 = React.createElement
    local v9 = {tag = "size-0-800 auto-x padding-xxsmall radius-circle"}
    local borderStyle = a1.borderStyle or u2.Color.Surface.Surface_0
    v9.backgroundStyle = borderStyle
    v9.LayoutOrder = a1.layoutOrder

    return createElement_3(
        View,
        v9,
        {
            Chip = React.createElement(
                View,
                {
                    tag = "row align-y-center gap-xsmall size-0-full auto-x padding-x-small radius-circle bg-surface-300",
                    onActivated = a1.onActivated,
                    cursor = if not a1.onActivated then nil else v6,
                    testId = v2,
                },
                v7
            ),
        }
    )
end