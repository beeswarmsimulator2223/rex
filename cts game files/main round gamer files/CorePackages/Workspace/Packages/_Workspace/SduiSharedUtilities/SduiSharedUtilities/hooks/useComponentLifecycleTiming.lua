-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiSharedUtilities.SduiSharedUtilities.hooks.useComponentLifecycleTiming
-- Decompile time: 1.34 ms

local SduiSharedUtilities = script:FindFirstAncestor("SduiSharedUtilities")
local Parent = SduiSharedUtilities.Parent
local React = require(Parent.React)

require(SduiSharedUtilities.SduiLoadTimer)

return function(a1, a2) -- Line: 8; upvalues: React (val); types: a2: boolean
    local v1 = {a1}
    React.useEffect(
        function() -- Line: 10; upvalues: a1 (val)
            if a1 then
                a1.logComponentMounted()
            end
        end,
        v1
    )

    v1 = {a1, a2}
    React.useEffect(
        function() -- Line: 17; upvalues: a1 (val), a2 (val)
            if a1 and a2 then
                a1.logComponentReady()
            end
        end,
        v1
    )
end