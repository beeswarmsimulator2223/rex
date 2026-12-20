-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Settings.Pages.ShareGame.Components.ConversationThumbnail
-- Decompile time: 5.89 ms

local CorePackages = game:GetService("CorePackages")
local Modules = (game:GetService("CoreGui")).RobloxGui.Modules
local Roact = require(CorePackages.Packages.Roact)
local Constants = require(Modules.Settings.Pages.ShareGame.Constants)
local Constants_2 = require(CorePackages.Workspace.Packages.UserLib).Utils.Constants
local getRbxthumbWithTypeSizeAndOptions = require(CorePackages.Workspace.Packages.UserLib).Utils.getRbxthumbWithTypeSizeAndOptions
local GRAY3 = Constants.Color.GRAY3
local InviteAvatarThumbnailSize = Constants.InviteAvatarThumbnailSize
local u39 = {}
u39[1] = {
    {
        Size = UDim2.new(1, 0, 1, 0),
        Position = UDim2.new(0, 0, 0, 0),
        FrameSize = UDim2.new(1, 0, 1, 0),
        FramePosition = UDim2.new(0, 0, 0, 0),
    },
}
u39[2] = {
    {
        Size = UDim2.new(2, 0, 1, 0),
        Position = UDim2.new(-0.5, 0, 0, 0),
        FrameSize = UDim2.new(0.5, -1, 1, 0),
        FramePosition = UDim2.new(0, 0, 0, 0),
        Border = {
            BorderPosition = UDim2.new(0.5, -1, 0, 0),
            BorderSize = UDim2.new(0, 1, 1, 0),
        },
    },
    {
        Size = UDim2.new(2, 0, 1, 0),
        Position = UDim2.new(-0.5, 0, 0, 0),
        FrameSize = UDim2.new(0.5, -1, 1, 0),
        FramePosition = UDim2.new(0.5, 1, 0, 0),
    },
}
u39[3] = {
    {
        Size = UDim2.new(2, 0, 1, 0),
        Position = UDim2.new(-0.5, 0, 0, 0),
        FrameSize = UDim2.new(0.5, -1, 1, 0),
        FramePosition = UDim2.new(0, 0, 0, 0),
        Border = {
            BorderPosition = UDim2.new(0.5, -1, 0, 0),
            BorderSize = UDim2.new(0, 1, 1, 0),
        },
    },
    {
        Size = UDim2.new(1, 0, 1, 0),
        Position = UDim2.new(0, 0, 0, 0),
        FrameSize = UDim2.new(0.5, -1, 0.5, -1),
        FramePosition = UDim2.new(0.5, 1, 0, 0),
        Border = {
            BorderPosition = UDim2.new(0.5, 0, 0.5, -1),
            BorderSize = UDim2.new(0.5, 0, 0, 1),
        },
    },
    {
        Size = UDim2.new(1, 0, 1, 0),
        Position = UDim2.new(0, 0, 0, 0),
        FrameSize = UDim2.new(0.5, -1, 0.5, -1),
        FramePosition = UDim2.new(0.5, 1, 0.5, 1),
    },
}
u39[4] = {
    {
        Size = UDim2.new(1, 0, 1, 0),
        Position = UDim2.new(0, 0, 0, 0),
        FrameSize = UDim2.new(0.5, -1, 0.5, -1),
        FramePosition = UDim2.new(0, 0, 0, 0),
        Border = {
            BorderPosition = UDim2.new(0, 0, 0.5, -1),
            BorderSize = UDim2.new(1, 0, 0, 1),
        },
    },
    {
        Size = UDim2.new(1, 0, 1, 0),
        Position = UDim2.new(0, 0, 0, 0),
        FrameSize = UDim2.new(0.5, -1, 0.5, -1),
        FramePosition = UDim2.new(0.5, 1, 0, 0),
    },
    {
        Size = UDim2.new(1, 0, 1, 0),
        Position = UDim2.new(0, 0, 0, 0),
        FrameSize = UDim2.new(0.5, -1, 0.5, -1),
        FramePosition = UDim2.new(0, 0, 0.5, 1),
        Border = {
            BorderPosition = UDim2.new(0.5, -1, 0, 0),
            BorderSize = UDim2.new(0, 1, 1, 0),
        },
    },
    {
        Size = UDim2.new(1, 0, 1, 0),
        Position = UDim2.new(0, 0, 0, 0),
        FrameSize = UDim2.new(0.5, -1, 0.5, -1),
        FramePosition = UDim2.new(0.5, 1, 0.5, 1),
    },
}
local v1 = Roact.PureComponent:extend("ConversationThumbnail")

function v1.render(a1)
    -- Line: 113
    -- upvalues: u39 (val), Constants_2 (val), InviteAvatarThumbnailSize (val), getRbxthumbWithTypeSizeAndOptions (val)
    -- upvalues: Constants (val), Roact (val), GRAY3 (val)
    local v1, v2, v3
    local size = a1.props.size
    local layoutOrder = a1.props.layoutOrder
    local zIndex = a1.props.zIndex
    local users = a1.props.users
    local v4 = #users
    local v5 = {}

    for i, v in ipairs(users) do
        v1 = u39[v4][i]
        v2 = nil

        if v then
            v3 = Constants_2.RbxThumbnailSizeToNumberSize[InviteAvatarThumbnailSize]
            v2 = getRbxthumbWithTypeSizeAndOptions(v.id, Constants.InviteAvatarRbxthumbType, v3)
        end

        if not v2 then
            v2 = "rbxasset://textures/ui/LuaApp/graphic/ph-avatar-portrait.png"
        end

        v3 = "AvatarHolder-" .. i
        v5[v3] = (Roact.createElement(
            "Frame",
            {
                BackgroundTransparency = 1,
                ClipsDescendants = true,
                Size = v1.FrameSize,
                Position = v1.FramePosition,
                ZIndex = zIndex,
            },
            {
                Avatar = Roact.createElement(
                    "ImageLabel",
                    {
                        BackgroundTransparency = 1,
                        Size = v1.Size,
                        Position = v1.Position,
                        Image = v2,
                        ZIndex = zIndex,
                    }
                ),
            }
        ))

        if v1.Border then
            v3 = "Border-" .. i
            v5[v3] = (Roact.createElement(
                "Frame",
                {
                    BorderSizePixel = 0,
                    Size = v1.Border.BorderSize,
                    Position = v1.Border.BorderPosition,
                    BackgroundColor3 = GRAY3,
                    ZIndex = zIndex,
                }
            ))
        end
    end

    return Roact.createElement(
        "Frame",
        {BackgroundTransparency = 1, Size = size, LayoutOrder = layoutOrder, ZIndex = zIndex},
        {
            ContentsContainer = Roact.createElement(
                "Frame",
                {
                    BackgroundTransparency = 0,
                    BorderSizePixel = 1,
                    Size = UDim2.new(1, -1, 1, -1),
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Position = UDim2.new(0.5, 0, 0.5, 0),
                    BackgroundColor3 = Constants.Color.WHITE,
                    BorderColor3 = GRAY3,
                    ZIndex = zIndex,
                },
                v5
            ),
        }
    )
end

return v1