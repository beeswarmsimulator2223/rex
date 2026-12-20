-- Script path: game:GetService("CorePackages").Packages._Index.SocialLibraries.SocialLibraries.Components.ChatBubbleContainerAutomaticSize
-- Decompile time: 4.95 ms

local SocialLibraries = script:FindFirstAncestor("SocialLibraries")
local dependencies = require(SocialLibraries.dependencies)
local React = dependencies.React
local UIBlox = dependencies.UIBlox
local Object = dependencies.LuauPolyfill.Object
local u17 = Rect.new(10, 10, 11, 11)
local u18 = {
    isIncoming = false,
    hasTail = false,
    padding = 12,
    LayoutOrder = 0,
    isPending = false,
}

u18[React.Change.AbsoluteSize] = function(a1) -- Line: 21
end

u18.overrideImageColor = false

return function(a1) -- Line: 26; upvalues: React (val), u18 (val), UIBlox (val), u17 (val), Object (val)
    local u4, u5 = React.useState(0)
    local u14 = a1[React.Change.AbsoluteSize]

    if not u14 then
        u14 = u18[React.Change.AbsoluteSize]
    end

    return UIBlox.Style.withStyle(function(a1_2)
        -- Line: 30
        -- upvalues: a1 (val), u18 (upval), React (upval), u4 (val), u17 (upval), u14 (val), Object (upval), u5 (val)
        local children = a1.children or {}
        local hasTail = a1.hasTail or u18.hasTail
        local isIncoming = a1.isIncoming or u18.isIncoming
        local isPending = a1.isPending or u18.isPending
        local UIDefault = if not isIncoming then
            if not isPending then a1_2.Theme.UIEmphasis else a1_2.Theme.UIMuted
        else
            a1_2.Theme.UIDefault
        local Color = UIDefault.Color
        local Transparency = UIDefault.Transparency

        if a1.overrideImageColor or u18.overrideImageColor then
            Color = nil

            if not isPending then
                Transparency = nil
            end
        end

        local v1 = "rbxasset://textures/ui/LuaChat/9-slice/chat-bubble-self2.png"

        if hasTail then
            v1 = if not isIncoming then
                "rbxasset://textures/ui/LuaChat/9-slice/chat-bubble-self.png"
            else
                "rbxasset://textures/ui/LuaChat/9-slice/chat-bubble.png"
        end

        local v2 = isIncoming and UDim2.new(0, 6, 0, 0) or UDim2.new(1, -6, 0, 0)
        local v3 = isIncoming and UDim2.new(0, 0, 0, 0) or UDim2.new(1, 0, 0, 0)
        local u95 = UDim.new(0, a1.padding or u18.padding)
        local createElement = React.createElement
        local v4 = {BackgroundTransparency = 1, AutomaticSize = Enum.AutomaticSize.XY}
        v4.Size = UDim2.new(0, u4 + 6, 0, 0)
        local LayoutOrder = a1.LayoutOrder or u18.LayoutOrder
        v4.LayoutOrder = LayoutOrder
        local v5 = {}
        local createElement_2 = React.createElement
        local v6 = {AutomaticSize = Enum.AutomaticSize.XY, Size = UDim2.new(0, u4, 0, 0)}
        local v7 = isIncoming and Vector2.new(0, 0) or Vector2.new(1, 0)
        v6.AnchorPoint = v7
        v6.BackgroundTransparency = 1
        v6.ImageColor3 = Color
        v6.Image = v1
        v6.ScaleType = Enum.ScaleType.Slice
        v6.SliceCenter = u17
        v6.ImageTransparency = Transparency
        v6.Position = v2

        v6[React.Change.AbsoluteSize] = function(a1) -- Line: 82; upvalues: u14 (upval)
            u14(a1)
        end

        local assign = Object.assign
        local v8 = table.clone(children)
        local v9 = {
            ["$margin"] = React.createElement(
                "UIPadding",
                {PaddingBottom = u95, PaddingTop = u95, PaddingRight = u95, PaddingLeft = u95}
            ),
        }
        local createElement_4 = React.createElement
        local v10 = {}

        v10[React.Change.AbsoluteContentSize] = function(a1) -- Line: 93; upvalues: u5 (upval), u95 (val)
            u5(a1.AbsoluteContentSize.X + u95.Offset * 2)
        end

        v9["$layout"] = createElement_4("UIListLayout", v10)
        v5.bubble = createElement_2("ImageLabel", v6, assign(v8, v9))
        local createElement_5 = React.createElement
        v6 = {BackgroundTransparency = 1}
        v7 = isIncoming and Vector2.new(0, 0) or Vector2.new(1, 0)
        v6.AnchorPoint = v7
        v6.Size = UDim2.new(0, 6, 0, 6)
        v6.ImageColor3 = Color
        v6.Position = v3
        v6.Image = if not isIncoming then
            "rbxasset://textures/ui/LuaChat/9-slice/chat-bubble-self-tip.png"
        else
            "rbxasset://textures/ui/LuaChat/9-slice/chat-bubble-tip.png"
        v6.ImageTransparency = Transparency
        v6.Visible = hasTail
        v5.tail = createElement_5("ImageLabel", v6)

        return createElement("Frame", v4, v5)
    end)
end