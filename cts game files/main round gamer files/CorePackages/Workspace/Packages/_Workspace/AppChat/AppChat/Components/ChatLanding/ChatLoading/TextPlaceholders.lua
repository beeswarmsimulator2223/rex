-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatLanding.ChatLoading.TextPlaceholders
-- Decompile time: 2.73 ms

local Parent = script:FindFirstAncestor("AppChat").Parent
local Roact = require(Parent.Roact)
local withStyle = require(Parent.UIBlox).Style.withStyle
local Skeleton = (require(Parent.Foundation)).Skeleton
local v1 = Roact.PureComponent:extend("TextPlaceholders")
v1.defaultProps = {LayoutOrder = 0, avatarSize = 60, avatarCellWidth = 60}

function v1.render(a1) -- Line: 18; upvalues: withStyle (val), Roact (val), Skeleton (val)
    return withStyle(function(a1_2) -- Line: 19; upvalues: Roact (upval), a1 (val), Skeleton (upval)
        return Roact.createElement(
            "Frame",
            {
                BackgroundTransparency = 1,
                Size = UDim2.new(1, -a1.props.avatarCellWidth, 1, 0),
                LayoutOrder = a1.props.LayoutOrder,
            },
            {
                Padding = Roact.createElement(
                    "UIPadding",
                    {PaddingTop = UDim.new(0, 12), PaddingLeft = UDim.new(0, 0)}
                ),
                UIList = Roact.createElement(
                    "UIListLayout",
                    {
                        SortOrder = Enum.SortOrder.LayoutOrder,
                        FillDirection = Enum.FillDirection.Vertical,
                    }
                ),
                topRectangle = Roact.createElement(
                    Skeleton,
                    {LayoutOrder = 1, Size = UDim2.new(0, 94, 0, 12)}
                ),
                spacer = Roact.createElement(
                    "Frame",
                    {LayoutOrder = 2, BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 7)}
                ),
                bottomRectangle = Roact.createElement(
                    Skeleton,
                    {LayoutOrder = 3, Size = UDim2.new(0, 169, 0, 12)}
                ),
            }
        )
    end)
end

return v1