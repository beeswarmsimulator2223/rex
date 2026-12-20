-- Script path: game:GetService("CorePackages").Packages._Index.SocialLibraries.SocialLibraries.Components.ChatBubbleContainer
-- Decompile time: 4.41 ms

local SocialLibraries = script:FindFirstAncestor("SocialLibraries")
local dependencies = require(SocialLibraries.dependencies)
local RoactFitComponents = dependencies.RoactFitComponents
local FitFrameOnAxis = RoactFitComponents.FitFrameOnAxis
local Roact = dependencies.Roact
local UIBlox = dependencies.UIBlox
local u17 = Rect.new(10, 10, 11, 11)
local v1 = Roact.PureComponent:extend("ChatBubbleContainer")
v1.TAIL_WIDTH = 6
local v2 = {
    isIncoming = false,
    hasTail = false,
    padding = 12,
    LayoutOrder = 0,
    isPending = false,
}

v2[Roact.Change.AbsoluteSize] = function() -- Line: 24
end

v2.overrideImageColor = false
v1.defaultProps = v2

function v1.init(a1) -- Line: 29; upvalues: Roact (val)
    local v1, v2 = Roact.createBinding(Vector2.new(0, 0))
    a1.bubbleSize = v1
    a1.updateBubbleSize = v2
end

function v1.render(a1)
    -- Line: 33
    -- upvalues: UIBlox (val), Roact (val), FitFrameOnAxis (val), u17 (val), RoactFitComponents (val)
    return UIBlox.Style.withStyle(function(a1_2)
        -- Line: 34
        -- upvalues: a1 (val), Roact (upval), FitFrameOnAxis (upval), u17 (upval), RoactFitComponents (upval)
        local v1 = a1.props[Roact.Children] or {}
        local hasTail = a1.props.hasTail
        local isIncoming = a1.props.isIncoming
        local isPending = a1.props.isPending
        local UIDefault = if not isIncoming then
            if not isPending then a1_2.Theme.UIEmphasis else a1_2.Theme.UIMuted
        else
            a1_2.Theme.UIDefault
        local Color = UIDefault.Color
        local Transparency = UIDefault.Transparency

        if a1.props.overrideImageColor then
            Color = nil

            if not isPending then
                Transparency = nil
            end
        end

        local v2 = "rbxasset://textures/ui/LuaChat/9-slice/chat-bubble-self2.png"

        if hasTail then
            v2 = if not isIncoming then
                "rbxasset://textures/ui/LuaChat/9-slice/chat-bubble-self.png"
            else
                "rbxasset://textures/ui/LuaChat/9-slice/chat-bubble.png"
        end

        local v3 = isIncoming and UDim2.new(0, a1.TAIL_WIDTH, 0, 0)
            or UDim2.new(1, -a1.TAIL_WIDTH, 0, 0)
        local v4 = isIncoming and UDim2.new(0, 0, 0, 0) or UDim2.new(1, 0, 0, 0)
        local createElement = Roact.createElement
        local v5 = {
            BackgroundTransparency = 1,
            Size = a1.bubbleSize:map(function(a1_2) -- Line: 69; upvalues: a1 (upval)
                return UDim2.new(0, a1_2.X + a1.TAIL_WIDTH, 0, a1_2.Y)
            end),
            LayoutOrder = a1.props.LayoutOrder,
        }
        local v6 = {}
        local createElement_2 = Roact.createElement
        local v7 = {}
        local v8 = isIncoming and Vector2.new(0, 0) or Vector2.new(1, 0)
        v7.AnchorPoint = v8
        v7.axis = FitFrameOnAxis.Axis.Both
        v7.BackgroundTransparency = 1
        v7.ImageColor3 = Color
        v7.ImageSet = {Image = v2, ScaleType = Enum.ScaleType.Slice, SliceCenter = u17}
        v7.ImageTransparency = Transparency
        v7.margin = RoactFitComponents.Rect.square(a1.props.padding)
        v7.Position = v3

        v7[Roact.Change.AbsoluteSize] = function(a1_2) -- Line: 88; upvalues: a1 (upval), Roact (upval)
            a1.updateBubbleSize(a1_2.AbsoluteSize)
            a1.props[Roact.Change.AbsoluteSize](a1_2)
        end

        v6.bubble = createElement_2(FitFrameOnAxis, v7, v1)
        local createElement_3 = Roact.createElement
        v7 = {BackgroundTransparency = 1}
        v8 = isIncoming and Vector2.new(0, 0) or Vector2.new(1, 0)
        v7.AnchorPoint = v8
        v7.Size = UDim2.new(0, a1.TAIL_WIDTH, 0, a1.TAIL_WIDTH)
        v7.ImageColor3 = Color
        v7.Position = v4
        v7.Image = if not isIncoming then
            "rbxasset://textures/ui/LuaChat/9-slice/chat-bubble-self-tip.png"
        else
            "rbxasset://textures/ui/LuaChat/9-slice/chat-bubble-tip.png"
        v7.ImageTransparency = Transparency
        v7.Visible = hasTail
        v6.tail = createElement_3("ImageLabel", v7)

        return createElement("Frame", v5, v6)
    end)
end

return v1