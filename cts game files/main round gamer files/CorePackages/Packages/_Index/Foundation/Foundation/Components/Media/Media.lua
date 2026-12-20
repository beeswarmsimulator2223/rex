-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.Media.Media
-- Decompile time: 2.02 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)
local Image = require(Foundation.Components.Image)
local MediaAspectRatio = require(Foundation.Enums.MediaAspectRatio)
local MediaOrientation = require(Foundation.Enums.MediaOrientation)

require(Foundation.Components.Types)

local withCommonProps = require(Foundation.Utility.withCommonProps)
local withDefaults = require(Foundation.Utility.withDefaults)
local u33 = {
    [MediaAspectRatio.Ratio1x1] = 1,
    [MediaAspectRatio.Ratio5x4] = 1.25,
    [MediaAspectRatio.Ratio4x3] = 1.3333333333333333,
    [MediaAspectRatio.Ratio3x2] = 1.5,
    [MediaAspectRatio.Ratio16x9] = 1.7777777777777777,
    [MediaAspectRatio.Ratio2x1] = 2,
}
local u46 = {
    testId = "--foundation-media",
    aspectRatio = MediaAspectRatio.Ratio1x1,
    orientation = MediaOrientation.Landscape,
}

return React.memo(function(a1)
    -- Line: 55
    -- upvalues: withDefaults (val), u46 (val), React (val), u33 (val), MediaOrientation (val), Image (val)
    -- upvalues: withCommonProps (val)
    local u4 = withDefaults(a1, u46)
    local useMemo = React.useMemo
    local v1 = {u4.aspectRatio, u4.orientation}
    local v2 = useMemo(
        function() -- Line: 58; upvalues: u33 (upval), u4 (val), MediaOrientation (upval)
            local v1 = u33[u4.aspectRatio]
            return {
                AspectRatio = if u4.orientation ~= MediaOrientation.Portrait then v1 else 1 / v1,
                AspectType = Enum.AspectType.ScaleWithParentSize,
                DominantAxis = Enum.DominantAxis.Width,
            }
        end,
        v1
    )
    local content = u4.content

    return React.createElement(
        Image,
        withCommonProps(
            u4,
            {
                Image = if not content then
                    nil
                else
                    if content.type ~= "Image" then nil else content.source,
                ScaleType = Enum.ScaleType.Crop,
                Size = UDim2.fromScale(1, 0),
                aspectRatio = v2,
            }
        )
    )
end)