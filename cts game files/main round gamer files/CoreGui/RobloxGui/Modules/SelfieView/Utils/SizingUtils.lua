-- Script path: game:GetService("CoreGui").RobloxGui.Modules.SelfieView.Utils.SizingUtils
-- Decompile time: 0.79 ms

local function getWidth(a1) -- Line: 6; types: a1: number
    return a1 * 0.6596491228070176
end

return {
    getSize = function(a1, a2) -- Line: 10; types: a1: userdata, a2: boolean
        local v1 = math.min(math.round(a1.Y * 0.7), 285)
        local v2 = v1 * 0.6596491228070176

        if not a2 then
            v1 = v1 * 0.45614035087719296
        end

        return Vector2.new(v2, v1)
    end,
}