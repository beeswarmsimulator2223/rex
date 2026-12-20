-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatLanding.ChatLoading.LoadingAvatar
-- Decompile time: 4.84 ms

local Parent = script:FindFirstAncestor("AppChat").Parent
local Roact = require(Parent.Roact)
local withStyle = require(Parent.UIBlox).Style.withStyle
local UIBlox = require(Parent.UIBlox)
local Foundation = require(Parent.Foundation)
local Radius = Foundation.Enums.Radius
local Skeleton = Foundation.Skeleton
local ImageSetLabel = UIBlox.Core.ImageSet.ImageSetLabel
local Images = UIBlox.App.ImageSet.Images
local v1 = Roact.PureComponent:extend("LoadingAvatar")
local u39 = game:DefineFastFlag("AppChatLoadingIndicatorTransparency", false)
v1.defaultProps = {
    cellHeight = 64,
    avatarSize = 36,
    LayoutOrder = 0,
    avatarImage = Images["component_assets/circle_49_mask"],
}

function v1.render(a1)
    -- Line: 25
    -- upvalues: withStyle (val), Roact (val), Skeleton (val), Radius (val), u39 (val), ImageSetLabel (val)
    local u7 = a1.props.cellHeight / 2 - a1.props.avatarSize / 2
    return withStyle(function(a1_2)
        -- Line: 28
        -- upvalues: Roact (upval), a1 (val), Skeleton (upval), u7 (val), Radius (upval), u39 (upval)
        -- upvalues: ImageSetLabel (upval)
        return Roact.createElement(
            "Frame",
            {
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                Size = UDim2.new(0, a1.props.cellHeight, 0, a1.props.cellHeight),
                LayoutOrder = a1.props.LayoutOrder,
            },
            {
                avatarShimmer = Roact.createElement(
                    Skeleton,
                    {
                        Size = UDim2.fromOffset(a1.props.avatarSize, a1.props.avatarSize),
                        Position = UDim2.fromOffset(u7, u7),
                        radius = Radius.Circle,
                    }
                ),
                avatarMask = if not u39 then
                    Roact.createElement(
                        ImageSetLabel,
                        {
                            BackgroundTransparency = 1,
                            Size = UDim2.fromOffset(a1.props.avatarSize, a1.props.avatarSize),
                            Position = UDim2.fromOffset(u7, u7),
                            Image = a1.props.avatarImage,
                            ImageColor3 = a1_2.Theme.BackgroundDefault.Color,
                        }
                    )
                else
                    nil,
            }
        )
    end)
end

return v1