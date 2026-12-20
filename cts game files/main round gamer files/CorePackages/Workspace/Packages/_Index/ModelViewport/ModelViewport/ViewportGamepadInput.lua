-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ModelViewport.ModelViewport.ViewportGamepadInput
-- Decompile time: 1.91 ms

local function rescaleAxis(a1, a2) -- Line: 1; types: a1: number, a2: number
    return (math.max(math.abs(a1) - a2, 0)) / (1 - a2) * math.sign(a1)
end

return {
    applyStickDeadzone = function(a1, a2) -- Line: 6; types: a1: userdata, a2: number
        if a1.Magnitude < a2 then
            return Vector2.zero
        end

        local v1 = math.atan2(a1.Y, a1.X)
        local v2 = math.abs((math.cos(v1)) * a2)
        local v3 = math.abs((math.sin(v1)) * a2)
        local new = Vector2.new
        local X_2 = a1.X
        local v4 = (math.max(math.abs(X_2) - v2, 0)) / (1 - v2) * math.sign(X_2)
        local Y_2 = a1.Y

        return new(v4, (math.max(math.abs(Y_2) - v3, 0)) / (1 - v3) * math.sign(Y_2))
    end,
    applyTriggerDeadzone = function(a1, a2) -- Line: 17; types: a1: number, a2: number
        if a1 < a2 then
            return 0
        end

        return (math.max(math.abs(a1) - a2, 0)) / (1 - a2) * math.sign(a1)
    end,
}