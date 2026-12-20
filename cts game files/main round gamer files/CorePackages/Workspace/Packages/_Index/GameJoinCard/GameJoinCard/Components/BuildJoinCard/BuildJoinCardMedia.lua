-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameJoinCard.GameJoinCard.Components.BuildJoinCard.BuildJoinCardMedia
-- Decompile time: 3.41 ms

local Parent = script:FindFirstAncestor("GameJoinCard").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local Image = Foundation.Image
local getRbxThumb = Foundation.Utility.getRbxThumb
local ThumbnailType = Foundation.Enums.ThumbnailType
local ThumbnailSize = Foundation.Enums.ThumbnailSize

return function(a1)
    -- Line: 20
    -- upvalues: React (val), Image (val), getRbxThumb (val), ThumbnailType (val), ThumbnailSize (val)
    -- types: a1: table
    local v1 = a1.slot == "Banner"
    local createElement = React.createElement
    local v2 = {}
    local v3 = if not v1 then
        getRbxThumb(ThumbnailType.AvatarHeadShot, a1.userId, ThumbnailSize.Medium)
    else
        getRbxThumb(ThumbnailType.Avatar, a1.userId, ThumbnailSize.Large)
    v2.Image = v3
    v2.ScaleType = Enum.ScaleType.Fit
    v2.tag = {["size-full"] = true, ["radius-small bg-surface-200"] = not v1}

    return createElement(
        Image,
        v2,
        {
            BottomFade = if not v1 then
                nil
            else
                React.createElement(
                    "UIGradient",
                    {
                        Rotation = 90,
                        Transparency = NumberSequence.new({
                            NumberSequenceKeypoint.new(0, 0),
                            NumberSequenceKeypoint.new(0.7, 0),
                            (NumberSequenceKeypoint.new(1, 1)),
                        }),
                    }
                ),
        }
    )
end