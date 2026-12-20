-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Time.Time.TimeUnit
-- Decompile time: 1.04 ms

local v1 = {
    __index = function(a1, a2) -- Line: 2
        error(("Invalid TimeUnit \"%s\""):format((tostring(a2))), 2)
    end,
}
local v2 = setmetatable(
    {},
    v1
)
v2.Seconds = "Seconds"
v2.Minutes = "Minutes"
v2.Hours = "Hours"
v2.Days = "Days"
v2.Months = "Months"
v2.Years = "Years"
v2.Weeks = "Weeks"

return v2