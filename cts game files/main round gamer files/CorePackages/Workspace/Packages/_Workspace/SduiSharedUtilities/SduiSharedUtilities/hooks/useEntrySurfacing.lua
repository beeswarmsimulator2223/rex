-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiSharedUtilities.SduiSharedUtilities.hooks.useEntrySurfacing
-- Decompile time: 1.81 ms

local SduiSharedUtilities = script:FindFirstAncestor("SduiSharedUtilities")
local Parent = SduiSharedUtilities.Parent
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)
local getSduiApiStore = require(SduiSharedUtilities.getSduiApiStore)

return function(a1, a2, a3)
    -- Line: 14
    -- upvalues: React (val), getSduiApiStore (val), SignalsReact (val)
    -- types: a1: string, a2: string?, a3: string
    return SignalsReact.useSignalState(
        (React.useCallback(
            function(a1_2) -- Line: 15; upvalues: a2 (val), a1 (val), getSduiApiStore (upval), a3 (val)
                local v1 = if not a2 then nil else ("%*_%*"):format(a1, a2)
                local v2 = getSduiApiStore().getEntrySurfacing(a1, v1, a1_2)

                return v2 and v2[a3]
            end,
            {a1, a2, a3}
        ))
    )
end