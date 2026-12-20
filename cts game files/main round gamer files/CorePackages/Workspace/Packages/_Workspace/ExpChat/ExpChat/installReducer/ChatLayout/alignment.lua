-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.installReducer.ChatLayout.alignment
-- Decompile time: 6.47 ms

local GuiService = game:GetService("GuiService")
local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local Rodux = require(Parent.Rodux)
local Dictionary = require(Parent.llama).Dictionary
local Actions = ExpChat.Actions
local ChatLayoutHorizontalAlignmentChanged = require(Actions.ChatLayoutHorizontalAlignmentChanged)
local ChatLayoutVerticalAlignmentChanged = require(Actions.ChatLayoutVerticalAlignmentChanged)
local ChatLayoutOffsetsChanged = require(Actions.ChatLayoutOffsetsChanged)
local ChatLayoutOffsetsReset = require(Actions.ChatLayoutOffsetsReset)
local FFlagExpChatWindowLayoutRules = require(ExpChat.Flags.FFlagExpChatWindowLayoutRules)
local Y = GuiService:GetGuiInset().Y
local v1 = {
    Position = UDim2.new(0, 8, 0, 4),
    AnchorPoint = Vector2.new(0, 0),
    UIListLayoutVerticalAlignment = Enum.VerticalAlignment.Top,
}

if FFlagExpChatWindowLayoutRules then
    v1.HorizontalAlignment = Enum.HorizontalAlignment.Left
    v1.VerticalAlignment = Enum.VerticalAlignment.Top
    v1.HorizontalOffset = 8
    v1.VerticalOffset = 4
end

local u55 = nil
local createReducer = Rodux.createReducer
local v2 = {}

v2[ChatLayoutHorizontalAlignmentChanged.name] = function(a1, a2)
    -- Line: 43
    -- upvalues: FFlagExpChatWindowLayoutRules (val), Dictionary (val)
    local Position = a1.Position
    local AnchorPoint = a1.AnchorPoint
    local HorizontalOffset = if not FFlagExpChatWindowLayoutRules then 8 else a1.HorizontalOffset

    if a2.value == Enum.HorizontalAlignment.Left then
        Position = UDim2.new(0, HorizontalOffset, Position.Y.Scale, Position.Y.Offset)
        AnchorPoint = Vector2.new(0, AnchorPoint.Y)
    elseif a2.value == Enum.HorizontalAlignment.Center then
        Position = UDim2.new(0.5, 0, Position.Y.Scale, Position.Y.Offset)
        AnchorPoint = Vector2.new(0.5, AnchorPoint.Y)
    elseif a2.value == Enum.HorizontalAlignment.Right then
        Position = UDim2.new(1, -HorizontalOffset, Position.Y.Scale, Position.Y.Offset)
        AnchorPoint = Vector2.new(1, AnchorPoint.Y)
    end

    return Dictionary.join(
        a1,
        {
            Position = Position,
            AnchorPoint = AnchorPoint,
            HorizontalAlignment = if not FFlagExpChatWindowLayoutRules then nil else a2.value,
        }
    )
end

v2[ChatLayoutVerticalAlignmentChanged.name] = function(a1, a2)
    -- Line: 68
    -- upvalues: FFlagExpChatWindowLayoutRules (val), Y (val), Dictionary (val)
    local Position = a1.Position
    local AnchorPoint = a1.AnchorPoint
    local VerticalOffset = if not FFlagExpChatWindowLayoutRules then 4 else a1.VerticalOffset

    if a2.value == Enum.VerticalAlignment.Top then
        Position = UDim2.new(Position.X.Scale, Position.X.Offset, 0, VerticalOffset)
        AnchorPoint = Vector2.new(AnchorPoint.X, 0)
    elseif a2.value == Enum.VerticalAlignment.Center then
        Position = UDim2.new(Position.X.Scale, Position.X.Offset, 0.5, -Y)
        AnchorPoint = Vector2.new(AnchorPoint.X, 0.5)
    elseif a2.value == Enum.VerticalAlignment.Bottom then
        Position = UDim2.new(Position.X.Scale, Position.X.Offset, 1, -VerticalOffset)
        AnchorPoint = Vector2.new(AnchorPoint.X, 1)
    end

    return Dictionary.join(
        a1,
        {
            Position = Position,
            AnchorPoint = AnchorPoint,
            UIListLayoutVerticalAlignment = a2.value,
            VerticalAlignment = if not FFlagExpChatWindowLayoutRules then nil else a2.value,
        }
    )
end

v2[ChatLayoutOffsetsChanged.name] = function(a1, a2)
    -- Line: 95
    -- upvalues: Dictionary (val), u55 (ref), ChatLayoutHorizontalAlignmentChanged (val)
    -- upvalues: ChatLayoutVerticalAlignmentChanged (val)
    -- types: a1: table
    local v1 = Dictionary.join(a1, a2.offsets)
    return u55(u55(v1, ChatLayoutHorizontalAlignmentChanged(v1.HorizontalAlignment)), ChatLayoutVerticalAlignmentChanged(v1.VerticalAlignment))
end

v2[ChatLayoutOffsetsReset.name] = function(a1)
    -- Line: 105
    -- upvalues: u55 (ref), ChatLayoutOffsetsChanged (val)
    -- types: a1: table
    return u55(
        a1,
        ChatLayoutOffsetsChanged({HorizontalOffset = 8, VerticalOffset = 4})
    )
end

u55 = (createReducer(v1, v2))

return u55