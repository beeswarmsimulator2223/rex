-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.VerifiedBadges.VerifiedBadges.Components.EmojiWrapper
-- Decompile time: 21.40 ms

local VerifiedBadges = script:FindFirstAncestor("VerifiedBadges")
local Cryo = require(VerifiedBadges.Parent.Cryo)
local Foundation = require(VerifiedBadges.Parent.Foundation)
local React = require(VerifiedBadges.Parent.React)
local ReactRoblox = require(VerifiedBadges.Parent.ReactRoblox)
local normalizeFontFace = Foundation.Utility.normalizeFontFace
local u23 = {}
u23.anchorPoint = Vector2.new()
u23.position = UDim2.new()
u23.color = Color3.fromHex("#fff")
u23.font = Enum.Font.Gotham
u23.size = UDim2.fromScale(1, 0)
u23.automaticSize = Enum.AutomaticSize.XY
u23.verticalAlignment = Enum.VerticalAlignment.Center

return function(a1)
    -- Line: 90
    -- upvalues: Cryo (val), u23 (val), React (val), ReactRoblox (val), normalizeFontFace (val)
    -- types: a1: table
    local u6 = Cryo.Dictionary.join(u23, a1)

    if u6.children then
        assert((React.Children.count(u6.children)) <= 1, "EmojiWrapper can only contain one child")
    end

    if u6.emoji == "" then
        return u6.children
    end

    local u27, u28 = React.useState(0)
    local u32, u33 = React.useState(-1)
    local v1 = {u27, u32}
    local v2 = React.useCallback(
        function(a1)
            -- Line: 104
            -- upvalues: u6 (val), u32 (val), u33 (val), u27 (val), u28 (val)
            -- types: a1: userdata
            local Y_2 = if not u6.maximumEmojiSize then
                a1.AbsoluteSize.Y
            else
                math.min(a1.AbsoluteSize.Y, u6.maximumEmojiSize)

            if Y_2 ~= u32 then
                u33(u27)
                u28(Y_2)
            end
        end,
        v1
    )
    local createElement = React.createElement
    local v3 = {
        BackgroundTransparency = 1,
        LayoutOrder = u6.layoutOrder,
        AnchorPoint = u6.anchorPoint,
        Position = u6.position,
        Size = u6.size,
        AutomaticSize = u6.automaticSize,
    }
    local v4 = {
        Layout = React.createElement(
            "UIListLayout",
            {
                SortOrder = Enum.SortOrder.LayoutOrder,
                FillDirection = Enum.FillDirection.Horizontal,
                HorizontalAlignment = u6.horizontalAlignment,
                VerticalAlignment = u6.verticalAlignment,
                Padding = UDim.new(0, -u27),
            }
        ),
    }
    local createElement_3 = React.createElement
    local v5 = {
        AutomaticSize = Enum.AutomaticSize.XY,
        BackgroundTransparency = 1,
        LayoutOrder = 1,
        [ReactRoblox.Change.AbsoluteSize] = v2,
    }
    local v6 = {}
    local createElement_4 = React.createElement
    local v7 = {PaddingRight = UDim.new(0, u27)}
    v6.Padding = createElement_4("UIPadding", v7)
    v6.Children = React.createElement(React.Fragment, nil, u6.children)
    v4.ChildrenWrapper = createElement_3("Frame", v5, v6)
    local createElement_5 = React.createElement
    v5 = {
        LayoutOrder = 2,
        BackgroundTransparency = 1,
        Text = u6.emoji,
        FontFace = normalizeFontFace(u6.font),
        TextColor3 = u6.color,
        TextSize = u27,
        TextYAlignment = Enum.TextYAlignment.Center,
        TextXAlignment = Enum.TextXAlignment.Center,
        Size = UDim2.fromOffset(u27, u27),
    }
    v6 = {}
    local onActivated = a1.onActivated

    if onActivated then
        local createElement_6 = React.createElement
        v7 = {Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1}
        v7[ReactRoblox.Event.Activated] = a1.onActivated
        onActivated = createElement_6("ImageButton", v7)
    end

    v6.Button = onActivated
    v6.UITextSizeConstraint = React.createElement(
        "UITextSizeConstraint",
        {MinTextSize = 0, MaxTextSize = math.max(u27, 1)}
    )
    v4.Emoji = createElement_5("TextLabel", v5, v6)

    return createElement("Frame", v3, v4)
end