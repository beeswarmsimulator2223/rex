-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameDetail.GameDetail.ExperienceDetailsPage.useImageLoadFade
-- Decompile time: 0.89 ms

local Parent = script:FindFirstAncestor("GameDetail").Parent
local React = require(Parent.React)
local ReactOtter = require(Parent.ReactOtter)
local u12 = {frequency = 3, dampingRatio = 1}

return function() -- Line: 18; upvalues: React (val), ReactOtter (val), u12 (val)
    local v1, u4 = React.useState(true)
    local v2, u10 = ReactOtter.useAnimatedBinding(
        0,
        function() -- Line: 21; upvalues: u4 (val)
            u4(false)
        end
    )

    return {
        onLoaded = React.useCallback(
            function(a1) -- Line: 25; upvalues: u10 (val), ReactOtter (upval), u12 (upval)
                if a1 == Enum.AssetFetchStatus.Success then
                    u10((ReactOtter.spring(1, u12)))
                end
            end,
            {}
        ),
        skeletonVisible = v1,
        overlayTransparency = v2,
    }
end