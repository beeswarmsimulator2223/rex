-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.ImageWithSkeleton
-- Decompile time: 10.36 ms

local ContentProvider = game:GetService("ContentProvider")
local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local React = require(Parent.React)
local ReactOtter = require(Parent.ReactOtter)
local Foundation = require(Parent.Foundation)
local FFlagMomentsImageWithSkeletonRetry = require(Moments.Flags.FFlagMomentsImageWithSkeletonRetry)
local Image = Foundation.Image
local Skeleton = Foundation.Skeleton
local View = Foundation.View
local Radius = Foundation.Enums.Radius
local useTokens = Foundation.Hooks.useTokens
local u31 = {frequency = 3, dampingRatio = 1}

local function getCornerRadius(a1, a2) -- Line: 57; upvalues: Radius (val)
    if a1 == Radius.Circle then
        return UDim.new(1, 0)
    end

    return UDim.new(0, a2.Radius[a1])
end

return React.memo(function(a1)
    -- Line: 64
    -- upvalues: useTokens (val), Radius (val), React (val), ReactOtter (val), ContentProvider (val), u31 (val)
    -- upvalues: FFlagMomentsImageWithSkeletonRetry (val), View (val), Image (val), Skeleton (val)
    -- types: a1: table
    local v1 = useTokens()
    local radius = a1.radius or Radius.Medium
    local Image_2 = a1.Image
    local u10 = false

    if Image_2 ~= nil then
        u10 = Image_2 ~= ""
    end

    local v2, u16 = React.useState(u10)
    local v3, u23 = ReactOtter.useAnimatedBinding(
        0,
        function() -- Line: 73; upvalues: Image_2 (val), ContentProvider (upval), u16 (val)
            if Image_2 ~= nil
                and (ContentProvider:GetAssetFetchStatus(Image_2)) == Enum.AssetFetchStatus.Success then
                u16(false)
            end
        end
    )
    local v4 = {Image_2, u10}

    React.useEffect(
        function()
            -- Line: 80
            -- upvalues: u16 (val), u10 (val), Image_2 (val), u23 (val), ReactOtter (upval), u31 (upval)
            -- upvalues: ContentProvider (upval), FFlagMomentsImageWithSkeletonRetry (upval)
            u16(u10)

            if u10 and Image_2 ~= nil and Image_2 ~= "" then
                local u6 = true

                if (ContentProvider:GetAssetFetchStatus(Image_2)) == Enum.AssetFetchStatus.Success then
                    if u6 then
                        u23((ReactOtter.spring(1, u31)))
                    end

                    return function() -- Line: 97; upvalues: u6 (ref)
                        u6 = false
                    end
                end

                u23((ReactOtter.instant(0)))

                if FFlagMomentsImageWithSkeletonRetry then
                    task.spawn(
                        require(script.Parent.preloadImageWithRetry),
                        Image_2,
                        {
                            isCurrent = function() -- Line: 108; upvalues: u6 (ref)
                                return u6
                            end,
                            onSuccess = function() -- Line: 89; upvalues: u6 (ref), u23 (upval), ReactOtter (upval), u31 (upval)
                                if u6 then
                                    u23((ReactOtter.spring(1, u31)))
                                end
                            end,
                            onGiveUp = function() -- Line: 113; upvalues: u16 (upval)
                                u16(false)
                            end,
                        }
                    )
                    return function() -- Line: 117; upvalues: u6 (ref)
                        u6 = false
                    end
                end

                task.spawn(function()
                    -- Line: 122
                    -- upvalues: ContentProvider (upval), Image_2 (upval), u6 (ref), u23 (upval), ReactOtter (upval)
                    -- upvalues: u31 (upval)
                    pcall(function()
                        -- Line: 123
                        -- upvalues: ContentProvider (upval), Image_2 (upval), u6 (upval), u23 (upval)
                        -- upvalues: ReactOtter (upval), u31 (upval)
                        ContentProvider:PreloadAsync(
                            {Image_2},
                            function(a1, a2)
                                -- Line: 124
                                -- upvalues: Image_2 (upval), u6 (upval), u23 (upval), ReactOtter (upval), u31 (upval)
                                if a1 == Image_2 and a2 == Enum.AssetFetchStatus.Success and u6 then
                                    u23((ReactOtter.spring(1, u31)))
                                end
                            end
                        )
                    end)

                    if (ContentProvider:GetAssetFetchStatus(Image_2))
                            == Enum.AssetFetchStatus.Success
                        and u6 then
                        u23((ReactOtter.spring(1, u31)))
                    end
                end)

                return function() -- Line: 136; upvalues: u6 (ref)
                    u6 = false
                end
            end

            u23((ReactOtter.instant(0)))
        end,
        v4
    )

    local imageStyle = a1.imageStyle
    local v5 = if not u10 or imageStyle == nil then
        if not u10 then
            imageStyle
        else
            v3:map(function(a1) -- Line: 157; types: a1: number
                return {Color3 = Color3.new(1, 1, 1), Transparency = 1 - a1}
            end)
    else
        React.joinBindings({imageStyle, v3}):map(function(a1) -- Line: 148; types: a1: table
            local v1 = a1[1]
            local v2 = a1[2]

            return {Color3 = v1.Color3, Transparency = 1 - (1 - v1.Transparency) * v2}
        end)
    local v6 = v3

    if imageStyle ~= nil then
        v6 = React.joinBindings({v3, imageStyle}):map(function(a1) -- Line: 175; types: a1: table
            local v1 = a1[1]
            local v2 = a1[2]

            return 1 - (1 - v1) * (1 - (v2.Transparency or 0))
        end)
    end

    local createElement = React.createElement
    local v7 = {LayoutOrder = a1.LayoutOrder, Size = a1.Size}
    local v8 = {}
    local createElement_2 = React.createElement
    local v9 = {
        tag = "size-full",
        Image = Image_2,
        backgroundStyle = a1.backgroundStyle,
        imageStyle = v5,
    }
    local v10 = if radius ~= Radius.Circle then
        UDim.new(0, v1.Radius[radius])
    else
        UDim.new(1, 0)
    v9.cornerRadius = v10
    local ScaleType = a1.ScaleType or Enum.ScaleType.Crop
    v9.ScaleType = ScaleType
    v8.Image = createElement_2(Image, v9)
    v8.SkeletonOverlay = if not u10 or not v2 then
        nil
    else
        React.createElement(
            View,
            {tag = "size-full", ZIndex = 2, GroupTransparency = v6},
            {
                Shimmer = React.createElement(
                    Skeleton,
                    {radius = radius, Size = UDim2.fromScale(1, 1)}
                ),
            }
        )

    return createElement(View, v7, v8)
end)