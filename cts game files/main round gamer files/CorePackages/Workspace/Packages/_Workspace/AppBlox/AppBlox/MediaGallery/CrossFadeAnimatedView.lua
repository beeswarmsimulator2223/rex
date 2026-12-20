-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppBlox.AppBlox.MediaGallery.CrossFadeAnimatedView
-- Decompile time: 5.45 ms

local Parent = script:FindFirstAncestor("AppBlox").Parent
local Cryo = require(Parent.Cryo)
local React = require(Parent.React)
local ReactOtter = require(Parent.ReactOtter)
local useStyle = require(Parent.UIBlox).Core.Style.useStyle

require(script.Parent.MediaGalleryTypes)

local u26 = {
    zIndex = 1,
    overlayTransparency = 0.5,
    animationConfig = {dampingRatio = 1, frequency = 6.666666666666667},
}

return function(a1)
    -- Line: 52
    -- upvalues: Cryo (val), u26 (val), useStyle (val), React (val), ReactOtter (val)
    -- types: a1: table
    local u6 = Cryo.Dictionary.join(u26, a1)
    local u8 = #u6.items
    local v1 = useStyle()
    local useCallback = React.useCallback
    local v2 = {
        u6.crossAnim.isCrossFade,
        u6.crossAnim.nextIndex,
        u6.crossAnim.setCrossFade,
        u6.crossAnim.setCurrentIndex,
    }
    local v3 = useCallback(
        function() -- Line: 58; upvalues: u6 (val)
            if u6.crossAnim.isCrossFade then
                u6.crossAnim.setCrossFade(false)
                u6.crossAnim.setCurrentIndex(u6.crossAnim.nextIndex)
            end
        end,
        v2
    )
    local v4, u29 = ReactOtter.useAnimatedBinding(0, v3)
    local useEffect = React.useEffect
    local v5 = {
        u6.crossAnim.isCrossFade,
        u6.crossAnim.nextIndex,
        u6.animationConfig,
    }

    useEffect(
        function() -- Line: 74; upvalues: u8 (val), u6 (val), u29 (val), ReactOtter (upval)
            if u8 < 2 then
                return
            end

            if u6.crossAnim.isCrossFade then
                u29(ReactOtter.spring(1, u6.animationConfig))
                return
            end

            u29((ReactOtter.instant(0)))
        end,
        v5
    )

    return React.createElement(
        "ImageLabel",
        {
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(1, 1),
            ZIndex = u6.zIndex,
            Image = u6.items[u6.crossAnim.currentIndex].imageId,
            ScaleType = Enum.ScaleType.Crop,
            ImageTransparency = v4,
        },
        {
            NextImage = if not (u8 >= 2) then
                nil
            else
                React.createElement(
                    "ImageLabel",
                    {
                        BackgroundTransparency = 1,
                        Position = UDim2.fromOffset(0, 0),
                        Size = UDim2.fromScale(1, 1),
                        Image = u6.items[u6.crossAnim.nextIndex].imageId,
                        ScaleType = Enum.ScaleType.Crop,
                        ImageTransparency = v4:map(function(a1) -- Line: 107
                            return 1 - a1
                        end),
                    }
                ),
            Overlay = React.createElement(
                "Frame",
                {
                    Size = UDim2.fromScale(1, 1),
                    BackgroundTransparency = u6.overlayTransparency,
                    BackgroundColor3 = v1.Theme.Overlay.Color,
                }
            ),
        }
    )
end