-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameTile.GameTile.Footer.UserIconList
-- Decompile time: 6.20 ms

local GameTile = script:FindFirstAncestor("GameTile")
local Parent = GameTile.Parent
local Roact = require(Parent.Roact)
local ImageSetLabel = require(Parent.UIBlox).Core.ImageSet.ImageSetLabel
local GetImageData = require(Parent.RobloxAppAssets).GetImageData
local FriendIcon = require(GameTile.Footer.FriendIcon)
local SourceSans = Enum.Font.SourceSans
local u28 = Color3.fromRGB(117, 117, 117)

local function NumberedIcon(a1)
    -- Line: 22
    -- upvalues: Roact (val), ImageSetLabel (val), GetImageData (val), SourceSans (val), u28 (val)
    local size = a1.size
    return Roact.createElement(
        ImageSetLabel,
        {
            BackgroundTransparency = 1,
            Size = UDim2.new(0, size, 0, size),
            LayoutOrder = a1.layoutOrder,
            Image = GetImageData("LuaApp/graphic/gr-counter-slot-32x32") or "LuaApp/graphic/gr-counter-slot-32x32",
        },
        {
            Count = Roact.createElement(
                "TextLabel",
                {
                    TextSize = 15,
                    BackgroundTransparency = 1,
                    Size = UDim2.new(0.5, 0, 0.5, 0),
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Position = UDim2.new(0.5, 0, 0.5, 0),
                    Font = SourceSans,
                    Text = "+" .. a1.count,
                    TextColor3 = u28,
                }
            ),
        }
    )
end

local v1 = Roact.PureComponent:extend("UserIconList")
v1.defaultProps = {users = {}}

function v1.render(a1) -- Line: 52; upvalues: Roact (val), FriendIcon (val), NumberedIcon (val)
    local width = a1.props.width
    local height = a1.props.height
    local layoutOrder = a1.props.layoutOrder
    local users = a1.props.users
    local v1 = #users
    local v2 = 0
    local maskColor = a1.props.maskColor

    if v1 <= 0 then
        return nil
    end

    local function GetMaxNumberOfIconsInWidth(a1, a2) -- Line: 65
        return (math.floor((a2 + 3) / (a1 + 3)))
    end

    local v3 = if not (height >= 32) then
        if not (height >= 24) then height else 24
    else
        if not (3 <= (math.floor((width + 3) / 35))) then
            if not (height >= 24) then height else 24
        else
            32
    local v4 = {}
    local v5 = math.floor((width + 3) / (v3 + 3))

    if v5 > 0 then
        local v6, v7

        if v5 < v1 then
            v2 = v1 - (v5 - 1)
        end

        v4.ListLayout = Roact.createElement(
            "UIListLayout",
            {
                FillDirection = Enum.FillDirection.Horizontal,
                HorizontalAlignment = Enum.HorizontalAlignment.Center,
                VerticalAlignment = Enum.VerticalAlignment.Center,
                SortOrder = Enum.SortOrder.LayoutOrder,
                Padding = UDim.new(0, 3),
            }
        )

        for i = 1, v2 > 0 and v5 - 1 or math.min(v5, v1) do
            v6 = users[i]
            v7 = "UserIcon" .. i
            v4[v7] = (Roact.createElement(
                FriendIcon,
                {user = v6, itemSize = v3, layoutOrder = i, maskColor = maskColor}
            ))
        end

        local v8 = false

        if v2 > 0 then
            v8 = Roact.createElement(
                NumberedIcon,
                {size = v3, layoutOrder = v5, count = v2}
            )
        end

        v4.NumberedIcon = v8
    end

    return Roact.createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            Size = UDim2.new(0, width, 0, height),
            LayoutOrder = layoutOrder,
        },
        v4
    )
end

return v1