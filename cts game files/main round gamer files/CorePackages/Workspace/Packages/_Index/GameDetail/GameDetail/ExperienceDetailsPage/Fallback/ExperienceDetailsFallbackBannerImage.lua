-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameDetail.GameDetail.ExperienceDetailsPage.Fallback.ExperienceDetailsFallbackBannerImage
-- Decompile time: 1.31 ms

local Parent = script:FindFirstAncestor("GameDetail").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local View = Foundation.View
local Image = Foundation.Image
local useExperienceBannerImage = require(script.Parent.Parent.useExperienceBannerImage)
local useGameInfo = require(script.Parent.Parent.useGameInfo)

local function ExperienceDetailsBannerImageSkeleton() -- Line: 12; upvalues: React (val), View (val)
    return React.createElement(
        View,
        {tag = "size-full bg-surface-100"}
    )
end

return {
    Skeleton = React.memo(ExperienceDetailsBannerImageSkeleton),
    Error = React.memo(function(a1)
        -- Line: 18
        -- upvalues: useGameInfo (val), useExperienceBannerImage (val), React (val)
        -- upvalues: ExperienceDetailsBannerImageSkeleton (val), Image (val)
        -- types: a1: table
        local v1 = useGameInfo(a1.universeId)
        local v2 = useExperienceBannerImage(a1.universeId)
        local v3 = v1 and v1.isUnavailable == true
        local url = false

        if v2.status == "Success" then
            url = v2.url
        end

        if not v3 and url then
            return React.createElement(
                Image,
                {
                    Image = v2.url,
                    Size = UDim2.fromScale(1, 1),
                    ScaleType = Enum.ScaleType.Crop,
                }
            )
        end

        return React.createElement(ExperienceDetailsBannerImageSkeleton)
    end),
}