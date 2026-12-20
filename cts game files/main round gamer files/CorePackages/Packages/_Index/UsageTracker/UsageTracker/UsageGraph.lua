-- Script path: game:GetService("CorePackages").Packages._Index.UsageTracker.UsageTracker.UsageGraph
-- Decompile time: 0.40 ms

local u2 = newproxy(true)
local v1 = getmetatable(u2)

function v1.__tostring() -- Line: 10
    return "UsageGraphSentinel"
end

return {
    UsageGraphKey = u2,
    getUsageGraph = function(a1) -- Line: 14; upvalues: u2 (val)
        return table.clone(a1[u2])
    end,
}