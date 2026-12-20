-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ToastNotification.ToastNotification.Components.NotificationThumbnail
-- Decompile time: 12.45 ms

local Parent_2 = script.Parent.Parent
local context = Parent_2.context
local dependencies = require(Parent_2.dependencies)
local ImagePile = dependencies.AppBlox.ImagePile
local React = dependencies.React
local UIBlox = dependencies.UIBlox
local LoadableImage = UIBlox.App.Loading.LoadableImage
local useStyle = UIBlox.Core.Style.useStyle
local type = require(Parent_2.type)
local getRbxthumbWithTypeSizeAndOptions = dependencies.getRbxthumbWithTypeSizeAndOptions
local UserLibConstants = dependencies.UserLibConstants
local Parent = Parent_2.Parent
local NotificationsCommon = require(Parent.NotificationsCommon)
local constants = NotificationsCommon.constants
local SharedFlags = require(Parent.SharedFlags)
local utils = Parent_2.utils
local toastNotificationHelper = require(utils.toastNotificationHelper)
local Images = UIBlox.App.ImageSet.Images
local ImageSetLabel = UIBlox.Core.ImageSet.ImageSetLabel
local u40 = Images["icons/graphic/logomark-gradient_xlarge"]
local u41 = Images["icons/common/safety"]
local GetFFlagEnableToastIconSupport = SharedFlags.GetFFlagEnableToastIconSupport
local FFlagNotificationThumbnailUseProfileFrameThumbnail = NotificationsCommon.FFlagNotificationThumbnailUseProfileFrameThumbnail
local useNotificationCardState = require(context.useNotificationCardState)

local function u47(a1) -- Line: 32; upvalues: type (val), UserLibConstants (val)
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

    return UserLibConstants.RbxthumbTypes.GameIcon
end

local isUserThumbnail = if not toastNotificationHelper.isUserThumbnail then
    function(a1) -- Line: 50; upvalues: type (val)
        return a1.idType == type.SENDERThumbnailTypeEnum.User
    end
else
    toastNotificationHelper.isUserThumbnail

return function()
    -- Line: 54
    -- upvalues: useNotificationCardState (val), useStyle (val), isUserThumbnail (val)
    -- upvalues: FFlagNotificationThumbnailUseProfileFrameThumbnail (val), getRbxthumbWithTypeSizeAndOptions (val)
    -- upvalues: u47 (val), GetFFlagEnableToastIconSupport (val), type (val), constants (val), React (val)
    -- upvalues: ImageSetLabel (val), u41 (val), u40 (val), ImagePile (val), LoadableImage (val)
    local thumbnail = useNotificationCardState("thumbnail")

    if thumbnail ~= nil and #thumbnail ~= 0 then
        local v1, v2, v3
        local v4 = useStyle()
        local v5 = {}
        local v6 = false

        for i, v in ipairs(thumbnail) do
            if not isUserThumbnail(v) then
                v6 = true
            end

            v3 = tostring(v.id)
            v1 = if not FFlagNotificationThumbnailUseProfileFrameThumbnail then
                getRbxthumbWithTypeSizeAndOptions(v.id, u47(v.idType), 150)
            else
                getRbxthumbWithTypeSizeAndOptions(v.id, u47(v.idType), 150, nil, nil, isUserThumbnail(v))
            v5[v3] = v1
        end

        local v7 = {}

        if GetFFlagEnableToastIconSupport() then
            v2 = thumbnail[1]

            if v2.idType == type.SENDERThumbnailTypeEnum.Icon then
                if v2.id == constants.SafetyThumbnailId then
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
                                    Image = u41,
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
                        BackgroundColor3 = v4.Tokens.Color.Extended.Black.Black_100.Color3,
                    },
                    {
                        UICorner = React.createElement(
                            "UICorner",
                            {CornerRadius = UDim.new(0, 8)}
                        ),
                        Icon = React.createElement(
                            ImageSetLabel,
                            {
                                LayoutOrder = 1,
                                BackgroundTransparency = 1,
                                Size = UDim2.fromScale(0.8, 0.8),
                                AnchorPoint = Vector2.new(0.5, 0.5),
                                Position = UDim2.fromScale(0.5, 0.5),
                                Image = u40,
                            }
                        ),
                    }
                )
            end
        end

        if not v6 then
            for i2, j in v5 do
                table.insert(
                    v7,
                    {Image = j, BackgroundColor3 = Color3.fromRGB(101, 102, 104)}
                )
            end

            return React.createElement(
                ImagePile,
                {
                    images = v7,
                    imageBorderColor = v4.Theme.BackgroundUIDefault.Color,
                    imageBorderThickness = if not (#v7 > 1) then 0 else 2,
                }
            )
        end

        v2 = thumbnail[1]

        if v2 == nil then
            return nil
        end

        return React.createElement(
            "Frame",
            {
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                Size = UDim2.fromScale(1, 1),
                SizeConstraint = Enum.SizeConstraint.RelativeXX,
            },
            {
                Thumbnail = React.createElement(
                    LoadableImage,
                    {
                        BackgroundTransparency = 1,
                        showFailedStateWhenLoadingFailed = true,
                        useShimmerAnimationWhileLoading = true,
                        ZIndex = 1,
                        Image = if not FFlagNotificationThumbnailUseProfileFrameThumbnail then
                            getRbxthumbWithTypeSizeAndOptions(v2.id, u47(v2.idType), 150)
                        else
                            getRbxthumbWithTypeSizeAndOptions(v2.id, u47(v2.idType), 150, nil, nil, isUserThumbnail(v2)),
                        Size = UDim2.fromScale(1, 1),
                        cornerRadius = if not isUserThumbnail(v2) then UDim.new(0, 8) else (UDim.new(0.5, 0)),
                    }
                ),
            }
        )
    end

    return nil
end