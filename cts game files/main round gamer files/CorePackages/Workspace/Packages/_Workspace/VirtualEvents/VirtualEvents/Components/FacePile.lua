-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.VirtualEvents.VirtualEvents.Components.FacePile
-- Decompile time: 3.56 ms

local VirtualEvents = script:FindFirstAncestor("VirtualEvents")
local Cryo = require(VirtualEvents.Parent.Cryo)
local React = require(VirtualEvents.Parent.React)
local u16 = UDim.new(0, 12)

return function(a1) -- Line: 19; upvalues: React (val), Cryo (val), u16 (val); types: a1: table
    local createElement_3, v1, v2
    local v3 = {}
    local useMemo = React.useMemo
    local v4 = {a1.userIds, a1.desiredFirstUserId}

    for i, j in (useMemo(
        function() -- Line: 22; upvalues: a1 (val), Cryo (upval)
            if a1.desiredFirstUserId then
                local v1 = Cryo.List.find(a1.userIds, a1.desiredFirstUserId)

                if v1 then
                    local v2 = table.clone(a1.userIds)
                    table.remove(v2, v1)
                    table.insert(v2, 1, a1.desiredFirstUserId)

                    return v2
                end
            end

            return a1.userIds
        end,
        v4
    )) do
        createElement_3 = React.createElement
        v1 = {
            LayoutOrder = i,
            BackgroundColor3 = Color3.fromRGB(209, 209, 209),
            Image = ("rbxthumb://type=AvatarHeadShot&id=%s&w=100&h=100"):format(j),
            Size = UDim2.fromOffset(36, 36),
        }
        v2 = {
            BorderRadius = React.createElement(
                "UICorner",
                {CornerRadius = UDim.new(0.5, 0)}
            ),
        }
        v3[j] = (createElement_3("ImageLabel", v1, v2))
    end

    return React.createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            LayoutOrder = a1.layoutOrder,
            AutomaticSize = Enum.AutomaticSize.XY,
        },
        {
            Layout = React.createElement(
                "UIListLayout",
                {
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    FillDirection = Enum.FillDirection.Horizontal,
                    Padding = u16,
                }
            ),
            Faces = React.createElement(React.Fragment, nil, v3),
        }
    )
end