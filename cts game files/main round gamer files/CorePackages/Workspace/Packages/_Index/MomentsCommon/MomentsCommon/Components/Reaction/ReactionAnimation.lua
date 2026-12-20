-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCommon.MomentsCommon.Components.Reaction.ReactionAnimation
-- Decompile time: 1.68 ms

return {
    getDurationSeconds = function(a1) -- Line: 22; types: a1: table
        return a1.frameCount / a1.fps
    end,
    getFrameIndex = function(a1, a2, a3) -- Line: 26; types: a1: table, a2: number, a3: boolean
        local v1 = math.floor(a2 * a1.fps)

        if a3 then
            return v1 % a1.frameCount + 1
        end

        return (math.min(v1 + 1, a1.frameCount))
    end,
    getFrameRect = function(a1, a2) -- Line: 40; types: a1: table, a2: number
        local v1 = math.clamp(a2, 1, a1.frameCount)
        local v2 = v1 - 1
        local v3 = v2 % a1.columns
        local v4 = math.floor(v2 / a1.columns)
        local stride = a1.stride or a1.cellSize or a1.frameSize + (a1.padding or 0)

        return {
            frameIndex = v1,
            offset = Vector2.new(v3 * stride, v4 * stride),
            size = Vector2.new(a1.frameSize, a1.frameSize),
        }
    end,
    getFrameStride = function(a1) -- Line: 36; types: a1: table
        return a1.stride or a1.cellSize or a1.frameSize + (a1.padding or 0)
    end,
}