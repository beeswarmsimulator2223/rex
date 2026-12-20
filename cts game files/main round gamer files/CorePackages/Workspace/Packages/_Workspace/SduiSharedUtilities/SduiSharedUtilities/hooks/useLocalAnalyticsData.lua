-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiSharedUtilities.SduiSharedUtilities.hooks.useLocalAnalyticsData
-- Decompile time: 1.26 ms

local Parent = (script:FindFirstAncestor("SduiSharedUtilities")).Parent
local React = require(Parent.React)

return function(a1, a2, a3) -- Line: 5; upvalues: React (val); types: a1: string, a2: string, a3: table?
    return React.useMemo(
        function() -- Line: 6; upvalues: a3 (val), a1 (val), a2 (val)
            local v1 = if not a3 then {} else a3
            v1.configKey = a1
            v1.appPage = a2

            return v1
        end,
        {a1, a2, a3}
    )
end