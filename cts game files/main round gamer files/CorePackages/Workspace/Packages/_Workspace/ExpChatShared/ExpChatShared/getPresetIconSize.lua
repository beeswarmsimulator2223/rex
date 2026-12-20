-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChatShared.ExpChatShared.getPresetIconSize
-- Decompile time: 0.70 ms

local function ceilToEven(a1) -- Line: 1; types: a1: number
    local v1 = math.ceil(a1)

    if v1 % 2 == 1 then
        v1 = v1 + 1
    end

    return (math.max(0, v1))
end

return function(a1) -- Line: 9; types: a1: number
    local v1 = math.ceil(a1 * 3 / 4)

    if v1 % 2 == 1 then
        v1 = v1 + 1
    end

    return (math.max(0, v1))
end