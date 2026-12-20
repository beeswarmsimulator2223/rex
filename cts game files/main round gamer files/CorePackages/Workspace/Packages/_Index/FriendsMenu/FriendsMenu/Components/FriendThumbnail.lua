-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FriendsMenu.FriendsMenu.Components.FriendThumbnail
-- Decompile time: 4.50 ms

local FriendsMenu = script:FindFirstAncestor("FriendsMenu")
local Parent = FriendsMenu.Parent
local React = require(Parent.React)
local getRbxthumbWithTypeSizeAndOptions = require(Parent.UserLib).Utils.getRbxthumbWithTypeSizeAndOptions
local UserLib = require(Parent.UserLib)
local FFlagFriendsMenuUseProfileFrameThumbnail = require(FriendsMenu.Flags.FFlagFriendsMenuUseProfileFrameThumbnail)
local UIBlox = require(Parent.UIBlox)
local Foundation = require(Parent.Foundation)
local Radius = Foundation.Enums.Radius
local Skeleton = Foundation.Skeleton
local UserModel = require(Parent.UserLib).Models.UserModel

require(FriendsMenu.friendsMenuModalType)

local ImageSetLabel = UIBlox.Core.ImageSet.ImageSetLabel
local IconSize = UIBlox.App.Constant.IconSize
local Images = UIBlox.App.ImageSet.Images
local useStyle = UIBlox.Core.Style.useStyle
local Constants = UserLib.Utils.Constants
local Size150x150 = Constants.RbxThumbnailSizes.Size150x150
local AvatarHeadShot = Constants.RbxthumbTypes.AvatarHeadShot
local u56 = {}
u56[UserModel.PresenceType.ONLINE] = {
    Image = "component_assets/circle_16",
    Color = Color3.fromRGB(0, 180, 109),
    Size = UDim2.new(0, 12, 0, 12),
}
u56[UserModel.PresenceType.IN_GAME] = {Image = "icons/menu/games_small"}
u56[UserModel.PresenceType.IN_STUDIO] = {Image = "icons/logo/studiologo_small"}

return function(a1)
    -- Line: 56
    -- upvalues: useStyle (val), React (val), Constants (val), Size150x150 (val)
    -- upvalues: getRbxthumbWithTypeSizeAndOptions (val), AvatarHeadShot (val)
    -- upvalues: FFlagFriendsMenuUseProfileFrameThumbnail (val), UserModel (val), u56 (val), Skeleton (val)
    -- upvalues: Radius (val), ImageSetLabel (val), Images (val), IconSize (val)
    -- types: a1: table
    local friend = a1.friend
    assert(friend, "friend should be non-nil. Silence type checker.")

    local v1 = useStyle()
    local v2 = {friend}
    local v3 = React.useMemo(
        function()
            -- Line: 61
            -- upvalues: friend (val), Constants (upval), Size150x150 (upval), getRbxthumbWithTypeSizeAndOptions (upval)
            -- upvalues: AvatarHeadShot (upval), FFlagFriendsMenuUseProfileFrameThumbnail (upval)
            local v1 = nil

            if friend then
                local v2 = Constants.RbxThumbnailSizeToNumberSize[Size150x150]
                v1 = getRbxthumbWithTypeSizeAndOptions(friend.id, AvatarHeadShot, v2, nil, nil, FFlagFriendsMenuUseProfileFrameThumbnail)
            end

            if not v1 then
                v1 = "rbxasset://textures/ui/LuaApp/graphic/ph-avatar-portrait.png"
            end

            return v1
        end,
        v2
    )
    local PlayerBackgroundDefault = v1.Theme.PlayerBackgroundDefault
    v2 = if friend.presence == UserModel.PresenceType.OFFLINE then
        nil
    else
        u56[UserModel.PresenceType.ONLINE]
    local createElement = React.createElement
    local v4 = {
        BackgroundTransparency = 1,
        Size = a1.size,
        Position = a1.position,
        AnchorPoint = a1.anchorPoint,
    }
    local v5 = {
        Background = PlayerBackgroundDefault
            and React.createElement(
                "Frame",
                {
                    Size = a1.size,
                    Position = a1.position,
                    AnchorPoint = a1.anchorPoint,
                    BackgroundColor3 = v1.Theme.UIDefault.Color,
                    BackgroundTransparency = v1.Theme.UIDefault.Transparency,
                },
                {
                    Corner = React.createElement(
                        "UICorner",
                        {CornerRadius = UDim.new(0.5, 0)}
                    ),
                }
            ),
    }
    local v6 = a1.isFetchingFriends
        and React.createElement(
            Skeleton,
            {Size = UDim2.new(1, 0, 1, 0), radius = Radius.Circle}
        )
        or React.createElement(
            ImageSetLabel,
            {
                BorderSizePixel = 0,
                Size = a1.size,
                Position = a1.position,
                AnchorPoint = a1.anchorPoint,
                Image = v3,
                BackgroundColor3 = v1 and v1.Theme.UIDefault.Color,
                BackgroundTransparency = if not PlayerBackgroundDefault then v1.Theme.UIDefault.Transparency else 1,
            },
            {
                Corner = React.createElement(
                    "UICorner",
                    {CornerRadius = UDim.new(0.5, 0)}
                ),
            }
        )
    v5.Thumbnail = v6

    if not v2 or a1.isFetchingFriends then
        v6 = nil
    else
        local createElement_7 = React.createElement
        local v7 = {BackgroundTransparency = 0, ZIndex = 2, Image = Images[v2.Image]}
        local Color_2 = a1.isHoverRow and v1.Theme.BackgroundOnHover.Color
            or v1.Theme.BackgroundDefault.Color
        v7.BackgroundColor3 = Color_2
        v7.ImageColor3 = v2.Color
        v7.Position = UDim2.new(1, -1, 1, -1)
        v7.AnchorPoint = Vector2.new(1, 1)
        local Size = v2.Size or UDim2.new(0, IconSize.Small, 0, IconSize.Small)
        v7.Size = Size
        v6 = createElement_7(
            ImageSetLabel,
            v7,
            {
                Border = React.createElement(
                    "UIStroke",
                    {
                        Thickness = 3,
                        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                        Color = v1.Theme.BackgroundDefault.Color,
                        Transparency = v1.Theme.BackgroundDefault.Transparency,
                    }
                ),
                Corner = React.createElement(
                    "UICorner",
                    {CornerRadius = UDim.new(0.5, 0)}
                ),
            }
        )
            or nil
    end

    v5.PresenceIcon = v6

    return createElement("Frame", v4, v5)
end