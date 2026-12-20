-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AppDebug.AppDebug.idFor
-- Decompile time: 0.69 ms

local u0 = 1
local u4 = setmetatable(
    {},
    {__mode = "k"}
)

return function(a1) -- Line: 15; upvalues: u4 (val), u0 (ref)
    if a1 == nil then
        return 0
    end

    local v1 = u4[a1]

    if not v1 then
        v1 = u0
        u0 = u0 + 1
        u4[a1] = v1
    end

    return v1
end