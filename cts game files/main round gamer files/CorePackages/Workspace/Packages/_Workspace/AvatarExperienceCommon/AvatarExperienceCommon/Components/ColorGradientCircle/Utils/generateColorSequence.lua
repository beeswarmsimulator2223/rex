-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceCommon.AvatarExperienceCommon.Components.ColorGradientCircle.Utils.generateColorSequence
-- Decompile time: 2.05 ms

local function deduplicateBodyColor3s(a1) -- Line: 5; types: a1: table
    local v1
    local v2 = {}
    local v3 = {}

    for i, j in a1 do
        v1 = tostring(j)

        if not v3[v1] then
            table.insert(v2, j)

            v3[v1] = true
        end
    end

    return v2
end

return function(a1) -- Line: 23; upvalues: deduplicateBodyColor3s (val); types: a1: table
    local v1
    local v2 = deduplicateBodyColor3s(a1)
    local v3 = #v2

    if v3 == 1 then
        v1 = v2[1]
        return ColorSequence.new(v1, v1)
    end

    v1 = {}
    local v4 = 1 / (v3 - 1 + 1.6)
    local v5 = nil
    local v6 = nil

    for i, j in v2, v5, v6 do
        table.insert(v1, (ColorSequenceKeypoint.new(if i ~= 1 then if i ~= v3 then (i - 1 + 0.8) * v4 else 1 else 0, j)))
    end

    return ColorSequence.new(v1)
end