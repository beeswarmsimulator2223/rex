-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCommon.MomentsCommon.Media.Components.MomentMediaTile
-- Decompile time: 2.91 ms

local Parent = script:FindFirstAncestor("MomentsCommon").Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local MomentMediaView = require(script.Parent.MomentMediaView)

require(script.Parent.Parent.MediaTypes)

local useVideoPosterFrame = require(script.Parent.Parent.useVideoPosterFrame)
local Skeleton = Foundation.Skeleton
local Radius = Foundation.Enums.Radius

return function(a1)
    -- Line: 41
    -- upvalues: useVideoPosterFrame (val), React (val), MomentMediaView (val), Skeleton (val), Radius (val)
    -- types: a1: table
    local v1, v2
    local mediaItem = a1.mediaItem
    local cornerRadius = mediaItem.cornerRadius
    local v3 = useVideoPosterFrame(if not (mediaItem.captureType == Enum.CaptureType.Video) then nil else mediaItem.content)
    local posterContent = if not v2 then mediaItem.posterContent else v3

    if a1.isActive and v2 then
        return React.createElement(
            MomentMediaView,
            {
                suppressTapToToggle = true,
                holdPosterUntilPlaying = true,
                tag = "size-full clip",
                momentId = mediaItem.momentId,
                posterContent = posterContent,
                cornerRadius = cornerRadius,
            }
        )
    end

    local createElement_2 = React.createElement
    local v4 = {BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1)}
    local v5 = {}
    local createElement_3 = React.createElement
    local v6 = {ZIndex = 1}
    local Large = if not cornerRadius then Radius.None else Radius.Large
    v6.radius = Large
    v6.Size = UDim2.fromScale(1, 1)
    v5.Shimmer = createElement_3(Skeleton, v6)

    if posterContent == nil then
        v1 = nil
    else
        v1 = React.createElement(
            "ImageLabel",
            {
                BackgroundTransparency = 1,
                ZIndex = 2,
                Size = UDim2.fromScale(1, 1),
                ImageContent = posterContent,
                ScaleType = Enum.ScaleType.Crop,
            },
            {
                Corner = if cornerRadius == nil then
                    nil
                else
                    React.createElement(
                        "UICorner",
                        {CornerRadius = UDim.new(0, cornerRadius)}
                    ),
            }
        )
    end

    v5.Poster = v1

    return createElement_2("Frame", v4, v5)
end