-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.BubbleChat.Helpers.getBorderlessBubbleChatAnimation
-- Decompile time: 1.59 ms

return function(a1) -- Line: 26; types: a1: number
    local v1, v2

    if a1 < 0.5 then
        v1 = math.max(a1, 0) / 0.5
        v2 = {yOffset = 0, transparency = 0, isComplete = false}
        local v3 = if not (v1 < 0.6) then
            1.2 - (v1 - 0.6) * 0.19999999999999996 / 0.4
        else
            v1 * 1.2 / 0.6
        v2.scale = v3

        return v2
    end

    if a1 < 2.9 then
        return {
            scale = 1,
            transparency = 0,
            isComplete = false,
            yOffset = (math.sin((a1 - 0.5) * 2 * 3.141592653589793 * 1.25)) * -6,
        }
    end

    v1 = math.min((a1 - 2.9) / 0.5, 1)
    v2 = v1 * v1

    return {scale = 1, yOffset = v2 * -24, transparency = v2, isComplete = a1 >= 3.4}
end