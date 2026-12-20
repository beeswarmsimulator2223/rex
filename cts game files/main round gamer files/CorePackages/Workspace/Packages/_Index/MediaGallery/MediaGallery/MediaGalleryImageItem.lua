-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MediaGallery.MediaGallery.MediaGalleryImageItem
-- Decompile time: 6.05 ms

local MediaGallery = script:FindFirstAncestor("MediaGallery")
local Parent = MediaGallery.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local useTokens = Foundation.Hooks.useTokens
local IconButton = Foundation.IconButton
local InputSize = Foundation.Enums.InputSize
local ButtonVariant = Foundation.Enums.ButtonVariant
local Image = Foundation.Image

require(MediaGallery.MediaGalleryTypes)

local getImageUri = require(MediaGallery.getImageUri)

return React.memo(function(a1)
    -- Line: 35
    -- upvalues: useTokens (val), React (val), getImageUri (val), Image (val), IconButton (val), Foundation (val)
    -- upvalues: InputSize (val), ButtonVariant (val)
    -- types: a1: table
    local v1 = useTokens()
    local imageId = a1.imageId

    if a1.isYouTubeVideo then
        if imageId == nil then
            if a1.videoHash then
                imageId = string.format("https://img.youtube.com/vi/%s/hqdefault.jpg", a1.videoHash)
            end
        elseif imageId == "" and a1.videoHash then
            imageId = string.format("https://img.youtube.com/vi/%s/hqdefault.jpg", a1.videoHash)
        end
    end

    local v2 = UDim.new(0, a1.cornerRadius or v1.Radius.Medium)
    local v3 = {imageId}

    React.useEffect(
        function() -- Line: 44; upvalues: imageId (ref), getImageUri (upval)
            if imageId then
                task.spawn(function() -- Line: 46; upvalues: getImageUri (upval), imageId (upval)
                    local ImageLabel = Instance.new("ImageLabel")
                    ImageLabel.Image = getImageUri(imageId)

                    ;(game:GetService("ContentProvider")):PreloadAsync({ImageLabel})
                    ImageLabel:Destroy()
                end)
            end
        end,
        v3
    )

    local useCallback = React.useCallback
    v3 = {a1.onMediaResolved}
    local v4 = useCallback(
        function(a1_2) -- Line: 55; upvalues: a1 (val)
            if a1.onMediaResolved then
                a1.onMediaResolved(a1_2 == Enum.AssetFetchStatus.Success)
            end
        end,
        v3
    )
    local useCallback_2 = React.useCallback
    local v5 = {
        a1.videoHash,
        a1.videoTitle,
        imageId,
        a1.onYouTubeVideoPlay,
        a1.itemIndex,
    }
    local v6 = useCallback_2(
        function() -- Line: 61; upvalues: a1 (val), imageId (ref)
            if not a1.onYouTubeVideoPlay then
                return
            end

            a1.onYouTubeVideoPlay({
                index = a1.itemIndex,
                imageId = imageId,
                videoHash = a1.videoHash or "",
                videoTitle = a1.videoTitle,
            })
        end,
        v5
    )
    local createElement = React.createElement
    local v7 = {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        LayoutOrder = a1.itemIndex,
        Size = a1.Size,
    }
    local v8 = {
        Image = React.createElement(
            Image,
            {
                ZIndex = 1,
                cornerRadius = v2,
                Size = UDim2.fromScale(1, 1),
                Image = getImageUri(imageId),
                ScaleType = Enum.ScaleType.Crop,
                onLoaded = if not a1.onMediaResolved then nil else v4,
            }
        ),
    }
    v8.GradientOverlay = if a1.showGradient == false or not a1.gradientOverlayHeight then
        nil
    else
        React.createElement(
            "Frame",
            {
                BorderSizePixel = 0,
                ZIndex = 2,
                AnchorPoint = Vector2.new(0, 1),
                Position = UDim2.fromScale(0, 1),
                Size = UDim2.new(1, 0, 0, a1.gradientOverlayHeight),
                BackgroundColor3 = Color3.new(0, 0, 0),
            },
            {
                Gradient = React.createElement(
                    "UIGradient",
                    {
                        Rotation = 90,
                        Transparency = NumberSequence.new({
                            NumberSequenceKeypoint.new(0, 1),
                            (NumberSequenceKeypoint.new(1, 0.2)),
                        }),
                    }
                ),
                UICorner = React.createElement(
                    "UICorner",
                    {CornerRadius = v2}
                ),
            }
        )
    v8.PlayButton = if not a1.isYouTubeVideo then
        nil
    else
        React.createElement(
            IconButton,
            {
                isCircular = true,
                ZIndex = 3,
                icon = {name = Foundation.Enums.IconName.PlayLarge},
                size = InputSize.Large,
                variant = ButtonVariant.OverMedia,
                onActivated = v6,
                AnchorPoint = Vector2.new(1, 1),
                Position = UDim2.new(1, -v1.Size.Size_500, 1, -v1.Size.Size_500),
            }
        )
    v8.ItemOverlay = if not a1.overlay then
        nil
    else
        React.createElement(
            "Frame",
            {BackgroundTransparency = 1, ZIndex = 5, Size = UDim2.fromScale(1, 1)},
            {Overlay = a1.overlay}
        )

    return (createElement("Frame", v7, v8))
end)