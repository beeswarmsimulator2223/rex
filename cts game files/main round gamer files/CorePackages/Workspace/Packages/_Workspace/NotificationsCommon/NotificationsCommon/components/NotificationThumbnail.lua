-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.NotificationsCommon.NotificationsCommon.components.NotificationThumbnail
-- Decompile time: 10.96 ms

local Parent = script.Parent.Parent
local context = Parent.context
local dependencies = require(Parent.dependencies)
local React = dependencies.React
local UIBlox = dependencies.UIBlox
local useStyle = UIBlox.Core.Style.useStyle
local LoadableImage = UIBlox.App.Loading.LoadableImage
local type = require(Parent.type)
local getRbxthumbWithTypeSizeAndOptions = dependencies.getRbxthumbWithTypeSizeAndOptions
local UserLibConstants = dependencies.UserLibConstants
local constants = require(Parent.constants)
local u28 = game:DefineFastFlag("EnableStreamAvatarImageUrlThumbnail", false)
local FFlagNotificationThumbnailUseProfileFrameThumbnail = require(Parent.Flags.FFlagNotificationThumbnailUseProfileFrameThumbnail)
local Images = UIBlox.App.ImageSet.Images
local ImageSetLabel = UIBlox.Core.ImageSet.ImageSetLabel
local u39 = Images["icons/logo/block"]
local u40 = Images["icons/common/safety"]
local useNotificationCardState = require(context.useNotificationCardState)

local function u44(a1) -- Line: 24; upvalues: type (val), UserLibConstants (val), u28 (val)
    if a1 == type.SENDERThumbnailTypeEnum.Game then
        return UserLibConstants.RbxthumbTypes.GameIcon
    end

    if a1 == type.SENDERThumbnailTypeEnum.User then
        return UserLibConstants.RbxthumbTypes.AvatarHeadShot
    end

    if a1 == type.SENDERThumbnailTypeEnum.Group then
        return UserLibConstants.RbxthumbTypes.GroupIcon
    end

    if a1 == type.SENDERThumbnailTypeEnum.Asset then
        return UserLibConstants.RbxthumbTypes.Asset
    end

    if a1 == type.SENDERThumbnailTypeEnum.Bundle then
        return UserLibConstants.RbxthumbTypes.BundleThumbnail
    end

    if a1 == type.SENDERThumbnailTypeEnum.GamePass then
        return UserLibConstants.RbxthumbTypes.GamePass
    end

    if u28 and a1 == type.SENDERThumbnailTypeEnum.AvatarImageUrl then
        return UserLibConstants.RbxthumbTypes.AvatarImageUrl
    end

    return UserLibConstants.RbxthumbTypes.GameIcon
end

local function v1(a1) -- Line: 47; upvalues: type (val), u28 (val)
    local v1 = true

    if a1.idType ~= type.SENDERThumbnailTypeEnum.User then
        v1 = u28 and a1.idType == type.SENDERThumbnailTypeEnum.AvatarImageUrl
    end

    return v1
end

return function()
    -- Line: 55
    -- upvalues: useNotificationCardState (val), u28 (val), type (val), useStyle (val), constants (val), React (val)
    -- upvalues: ImageSetLabel (val), u40 (val), u39 (val), u44 (val), UserLibConstants (val)
    -- upvalues: FFlagNotificationThumbnailUseProfileFrameThumbnail (val), getRbxthumbWithTypeSizeAndOptions (val)
    -- upvalues: LoadableImage (val)
    local thumbnail = useNotificationCardState("thumbnail")

    if thumbnail ~= nil and #thumbnail ~= 0 then
        local id, id_2, v1, v2
        local v3 = thumbnail[1]

        if v3 == nil then
            return nil
        end

        if not u28 and v3.idType == type.SENDERThumbnailTypeEnum.AvatarImageUrl then
            return nil
        end

        local v4 = useStyle()

        if v3.idType == type.SENDERThumbnailTypeEnum.Icon then
            if v3.id == constants.SafetyThumbnailId then
                return React.createElement(
                    "Frame",
                    {
                        BackgroundTransparency = 1,
                        BorderSizePixel = 0,
                        Size = UDim2.fromScale(1, 1),
                        SizeConstraint = Enum.SizeConstraint.RelativeXX,
                    },
                    {
                        Icon = React.createElement(
                            ImageSetLabel,
                            {
                                LayoutOrder = 1,
                                BackgroundTransparency = 1,
                                Size = UDim2.fromScale(1, 1),
                                AnchorPoint = Vector2.new(0.5, 0.5),
                                Position = UDim2.fromScale(0.5, 0.5),
                                Image = u40,
                                ImageColor3 = v4.Theme.IconDefault.Color,
                            }
                        ),
                    }
                )
            end

            return React.createElement(
                "Frame",
                {
                    BackgroundTransparency = 0,
                    BorderSizePixel = 0,
                    Size = UDim2.fromScale(1, 1),
                    SizeConstraint = Enum.SizeConstraint.RelativeXX,
                    BackgroundColor3 = v4.Tokens.Color.System.Emphasis.Color3,
                },
                {
                    UICorner = React.createElement(
                        "UICorner",
                        {CornerRadius = UDim.new(0, 11)}
                    ),
                    Icon = React.createElement(
                        ImageSetLabel,
                        {
                            LayoutOrder = 1,
                            BackgroundTransparency = 1,
                            Size = UDim2.fromScale(0.75, 0.75),
                            AnchorPoint = Vector2.new(0.5, 0.5),
                            Position = UDim2.fromScale(0.5, 0.5),
                            Image = u39,
                            ImageColor3 = v4.Tokens.Color.Extended.White.White_100.Color3,
                        }
                    ),
                }
            )
        end

        if not u28 then
            if not FFlagNotificationThumbnailUseProfileFrameThumbnail then
                id = getRbxthumbWithTypeSizeAndOptions(v3.id, u44(v3.idType), 150)
            else
                id_2 = v3.id
                v1 = u44(v3.idType)
                v2 = true

                if v3.idType ~= type.SENDERThumbnailTypeEnum.User then
                    v2 = u28 and v3.idType == type.SENDERThumbnailTypeEnum.AvatarImageUrl
                end

                id = getRbxthumbWithTypeSizeAndOptions(id_2, v1, 150, nil, nil, v2)
            end
        elseif (u44(v3.idType)) == UserLibConstants.RbxthumbTypes.AvatarImageUrl then
            id = v3.id
        elseif not FFlagNotificationThumbnailUseProfileFrameThumbnail then
            id = getRbxthumbWithTypeSizeAndOptions(v3.id, u44(v3.idType), 150)
        else
            id_2 = v3.id
            v1 = u44(v3.idType)
            v2 = true

            if v3.idType ~= type.SENDERThumbnailTypeEnum.User then
                v2 = u28 and v3.idType == type.SENDERThumbnailTypeEnum.AvatarImageUrl
            end

            id = getRbxthumbWithTypeSizeAndOptions(id_2, v1, 150, nil, nil, v2)
        end

        local createElement_6 = React.createElement
        local v5 = {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Size = UDim2.fromScale(1, 1),
            SizeConstraint = Enum.SizeConstraint.RelativeXX,
        }
        local v6 = {}
        local createElement_7 = React.createElement
        local v7 = {
            BackgroundTransparency = 0,
            showFailedStateWhenLoadingFailed = true,
            useShimmerAnimationWhileLoading = true,
            ZIndex = 1,
            BackgroundColor3 = v4.Theme.BackgroundDefault.Color,
            Image = id,
            Size = UDim2.fromScale(1, 1),
        }
        local v8 = true

        if v3.idType ~= type.SENDERThumbnailTypeEnum.User then
            v8 = u28 and v3.idType == type.SENDERThumbnailTypeEnum.AvatarImageUrl
        end

        local v9 = if not v8 then UDim.new(0, 8) else UDim.new(0.5, 0)
        v7.cornerRadius = v9
        v6.Thumbnail = createElement_7(LoadableImage, v7)

        return createElement_6("Frame", v5, v6)
    end

    return nil
end