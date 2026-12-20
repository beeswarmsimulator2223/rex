-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceUIKit.AvatarExperienceUIKit.ItemCard.ItemCardThumbnail
-- Decompile time: 3.66 ms

local RunService = game:GetService("RunService")
local Parent = script:FindFirstAncestor("AvatarExperienceUIKit").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local Image = Foundation.Image
local Skeleton = Foundation.Skeleton
local Radius = Foundation.Enums.Radius
local ItemCardThumbnailSkeleton = require(script.Parent.ItemCardThumbnailSkeleton)
local useDesignTokens = require(Parent.Style).useDesignTokens
local FFlagLuaAppHomePageFirstImageLoadObserver = require(Parent.SharedFlags).FFlagLuaAppHomePageFirstImageLoadObserver
local FFlagAXTestSkeletonInCatalog = require(Parent.AvatarExperienceFlags).FFlagAXTestSkeletonInCatalog
local u44 = game:DefineFastFlag("AXTestDontUseSkeletonOnloadInCatalog", false) and FFlagAXTestSkeletonInCatalog

return React.forwardRef(function(a1, a2)
    -- Line: 34
    -- upvalues: React (val), useDesignTokens (val), FFlagLuaAppHomePageFirstImageLoadObserver (val), RunService (val)
    -- upvalues: FFlagAXTestSkeletonInCatalog (val), u44 (val), ItemCardThumbnailSkeleton (val), Radius (val)
    -- upvalues: Image (val), Skeleton (val)
    -- types: a1: table
    local v1, u6 = React.useState(false)
    local v2 = useDesignTokens()
    local tag = a1.tag
    local v3 = if not FFlagLuaAppHomePageFirstImageLoadObserver then
        tag
    else
        if not tag then "observed-image" else ("%* observed-image"):format(tag)
    local useCallback = React.useCallback
    local v4 = {a1.onLoaded, a1.url}
    local v5 = useCallback(
        function(a1_2)
            -- Line: 43
            -- upvalues: a2 (val), u6 (val), a1 (val), RunService (upval)
            -- types: a1_2: userdata
            if typeof(a2) == "function" then
                a2(a1_2)
            elseif typeof(a2) == "table" then
                a2.current = a1_2
            end

            u6(false)

            if a1_2 and a1.url then
                local u17 = nil
                local u19 = tick()
                u17 = (RunService.Heartbeat:Connect(function(a1_3)
                    -- Line: 53
                    -- upvalues: u19 (ref), a1_2 (val), u6 (upval), a1 (upval), u17 (ref)
                    u19 = u19 + a1_3

                    if not a1_2.IsLoaded then
                        if not a1_2.Parent then
                            u17:Disconnect()
                        end

                        return
                    end

                    u6(true)

                    if a1.onLoaded then
                        a1.onLoaded(u19)
                    end

                    u17:Disconnect()
                end))
            end
        end,
        v4
    )

    if FFlagAXTestSkeletonInCatalog and a1.inSkeletonExperiment then
        return React.createElement(
            React.Fragment,
            nil,
            {
                ItemCardThumbnailSkeleton = if u44 or v1 then
                    nil
                else
                    React.createElement(
                        ItemCardThumbnailSkeleton,
                        {
                            ZIndex = 2,
                            Size = UDim2.fromScale(1, 1),
                            testId = ("item-card-thumbnail-skeleton-%*"):format(a1.url),
                            radius = Radius.Medium,
                        }
                    ),
                ItemCardThumbnailImage = React.createElement(
                    Image,
                    {
                        imageRect = a1.imageRect,
                        Image = a1.url,
                        Size = UDim2.fromScale(1, 1),
                        ScaleType = Enum.ScaleType.Crop,
                        ref = v5,
                        testId = ("item-card-thumbnail-image-%*"):format(a1.url),
                        tag = a1.tag,
                    },
                    {
                        CornerRadius = React.createElement(
                            "UICorner",
                            {CornerRadius = UDim.new(0, v2.Radius.Medium)}
                        ),
                    }
                ),
            }
        )
    end

    return React.createElement(
        React.Fragment,
        nil,
        {
            ItemCardThumbnailSkeleton = if v1 then
                nil
            else
                React.createElement(
                    Skeleton,
                    {
                        ZIndex = 2,
                        Size = UDim2.fromScale(1, 1),
                        testId = ("item-card-thumbnail-skeleton-%*"):format(a1.url),
                        radius = Radius.Medium,
                    }
                ),
            ItemCardThumbnailImage = React.createElement(
                Image,
                {
                    imageRect = a1.imageRect,
                    Image = a1.url,
                    Size = UDim2.fromScale(1, 1),
                    ScaleType = Enum.ScaleType.Crop,
                    ref = v5,
                    testId = ("item-card-thumbnail-image-%*"):format(a1.url),
                    tag = v3,
                },
                {
                    CornerRadius = React.createElement(
                        "UICorner",
                        {CornerRadius = UDim.new(0, v2.Radius.Medium)}
                    ),
                }
            ),
        }
    )
end)