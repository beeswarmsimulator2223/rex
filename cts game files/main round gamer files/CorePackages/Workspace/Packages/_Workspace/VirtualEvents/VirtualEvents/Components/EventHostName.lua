-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.VirtualEvents.VirtualEvents.Components.EventHostName
-- Decompile time: 5.88 ms

local VirtualEvents = script:FindFirstAncestor("VirtualEvents")
local React = require(VirtualEvents.Parent.React)
local UIBlox = require(VirtualEvents.Parent.UIBlox)

require(VirtualEvents.Parent.VirtualEventsState)

local useStyle = UIBlox.Core.Style.useStyle
local EmojiTextLabel = UIBlox.Core.Text.EmojiTextLabel
local Emoji = UIBlox.App.Emoji.Enum.Emoji

return function(a1)
    -- Line: 19
    -- upvalues: useStyle (val), Emoji (val), React (val), EmojiTextLabel (val)
    -- types: a1: table
    local v1 = useStyle()
    local Verified = if not a1.host.hasVerifiedBadge then nil else Emoji.Verified
    local v2, u12 = React.useState(0)
    local v3 = {u12}
    local v4 = React.useCallback(
        function(a1) -- Line: 25; upvalues: u12 (val); types: a1: userdata
            u12(a1.TextSize)
        end,
        v3
    )
    local createElement = React.createElement
    local v5 = {BackgroundTransparency = 1, AutomaticSize = Enum.AutomaticSize.XY}
    local v6 = {
        Layout = React.createElement(
            "UIListLayout",
            {
                Padding = UDim.new(0, 4),
                SortOrder = Enum.SortOrder.LayoutOrder,
                FillDirection = Enum.FillDirection.Horizontal,
                VerticalAlignment = Enum.VerticalAlignment.Center,
            }
        ),
    }
    local createElement_3 = React.createElement
    local v7 = {
        LayoutOrder = 1,
        BackgroundColor3 = v1.Theme.Badge.Color,
        BackgroundTransparency = v1.Theme.Badge.Transparency,
        Image = string.format("rbxthumb://type=%s&id=%i&w=150&h=150", if a1.host.hostType ~= "group" then "AvatarHeadShot" else "GroupIcon", a1.host.hostId),
    }
    local v8 = if not a1.changeHostImageSize then
        UDim2.fromOffset(v2, v2)
    else
        UDim2.fromOffset(32, 32)
    v7.Size = v8
    v6.UserImage = createElement_3(
        "ImageLabel",
        v7,
        {
            Corner = React.createElement(
                "UICorner",
                {CornerRadius = UDim.new(1, 0)}
            ),
        }
    )
    v6.EmojiName = React.createElement(
        EmojiTextLabel,
        {
            Text = a1.host.hostName,
            LayoutOrder = 2,
            emoji = Verified,
            fontStyle = v1.Font.Header2,
            colorStyle = v1.Theme.TextEmphasis,
            [React.Change.AbsoluteSize] = v4,
        }
    )
    v6.EmojiToArrowMargin = if not Verified then
        nil
    else
        React.createElement(
            "Frame",
            {
                LayoutOrder = 3,
                BackgroundTransparency = 1,
                Size = UDim2.fromOffset(v2 - 4, 0),
            }
        )

    return createElement("Frame", v5, v6)
end