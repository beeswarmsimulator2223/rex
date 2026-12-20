-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Reactions.Reactions.Components.Reaction
-- Decompile time: 2.15 ms

local Reactions = script:FindFirstAncestor("Reactions")
local Parent = Reactions.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local Constants = require(Reactions.Constants)
local ReactionSize = require(Reactions.Enums.ReactionSize)

require(Reactions.Enums.ReactionType)

local Image = Foundation.Image
local useTokens = Foundation.Hooks.useTokens

local function getSizeToken(a1, a2) -- Line: 14; upvalues: ReactionSize (val)
    if a2 == ReactionSize.XSmall then
        return a1.Size.Size_500
    end

    if a2 == ReactionSize.Small then
        return a1.Size.Size_600
    end

    if a2 == ReactionSize.Large then
        return a1.Size.Size_1200
    end

    return a1.Size.Size_800
end

return React.memo(function(a1)
    -- Line: 40
    -- upvalues: useTokens (val), Constants (val), ReactionSize (val), React (val), Image (val)
    -- types: a1: table
    local v1 = useTokens()
    local v2 = if typeof(a1.reactionType) ~= "string" then
        a1.reactionType:map(function(a1) -- Line: 46; upvalues: Constants (upval); types: a1: string
            return Constants.ReactionIconMappings[a1] or ""
        end)
    else
        Constants.ReactionIconMappings[a1.reactionType]
    local size = a1.size
    local Size_500 = if size ~= ReactionSize.XSmall then
        if size ~= ReactionSize.Small then
            if size ~= ReactionSize.Large then
                v1.Size.Size_800
            else
                v1.Size.Size_1200
        else
            v1.Size.Size_600
    else
        v1.Size.Size_500
    local createElement = React.createElement
    local v3 = {Image = v2}
    local Size = a1.Size or UDim2.fromOffset(Size_500, Size_500)
    v3.Size = Size
    v3.imageStyle = a1.imageStyle
    v3.LayoutOrder = a1.LayoutOrder
    v3.Position = a1.Position
    v3.Rotation = a1.Rotation
    v3.scale = a1.scale
    v3.AnchorPoint = a1.AnchorPoint
    v3.ZIndex = a1.ZIndex
    v3.testId = a1.testId

    return createElement(Image, v3)
end)