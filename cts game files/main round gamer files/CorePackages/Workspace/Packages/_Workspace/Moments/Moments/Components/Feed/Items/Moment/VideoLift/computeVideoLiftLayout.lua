-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.Feed.Items.Moment.VideoLift.computeVideoLiftLayout
-- Decompile time: 2.61 ms

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local MomentsCommon = require(Parent.MomentsCommon)

require(Moments.Components.Comments.Sheet.getCommentsVideoLift)

local TweenService = game:GetService("TweenService")
local getFitSize = MomentsCommon.Utils.getFitSize
local Quad = Enum.EasingStyle.Quad

local function getDisplayedHeight(a1) -- Line: 39; upvalues: getFitSize (val); types: a1: table
    local resolution = a1.resolution

    if a1.scaleType == Enum.ScaleType.Fit and resolution ~= nil then
        return a1.itemSize.Y * getFitSize(a1.itemSize, resolution).Y.Scale
    end

    return a1.itemSize.Y
end

return function(a1) -- Line: 49; upvalues: getFitSize (val), TweenService (val), Quad (val); types: a1: table
    local lift = a1.lift
    local itemSize = a1.itemSize

    if not (lift.progress <= 0) and not (itemSize.X <= 0) and not (itemSize.Y <= 0) then
        local v1 = lift.bandTop + a1.padding
        local v2 = lift.bandBottom - a1.padding - v1

        if v2 <= 0 then
            return nil
        end

        local resolution = a1.resolution
        local v3 = math.min(v2 / (if a1.scaleType ~= Enum.ScaleType.Fit then a1.itemSize.Y else if resolution ~= nil then a1.itemSize.Y * getFitSize(a1.itemSize, resolution).Y.Scale else a1.itemSize.Y), 1)
        local v4 = v1 + v2 / 2 - (a1.itemTop + itemSize.Y / 2)
        local Value = TweenService:GetValue(math.min(lift.progress, 1), Quad, Enum.EasingDirection.In)

        return {
            scale = 1 + (v3 - 1) * Value,
            offsetY = v4 * Value,
            cornerRadius = if not (v3 < 1) then 0 else a1.cornerRadius * Value,
        }
    end

    return nil
end