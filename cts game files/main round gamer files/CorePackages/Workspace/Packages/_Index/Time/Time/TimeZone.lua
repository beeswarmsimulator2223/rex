-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Time.Time.TimeZone
-- Decompile time: 0.49 ms

local v1 = {
    __index = function(a1, a2) -- Line: 2
        error(("Invalid TimeZone \"%s\""):format((tostring(a2))), 2)
    end,
}
local v2 = setmetatable(
    {},
    v1
)
v2.UTC = -2
v2.Current = -1

return v2