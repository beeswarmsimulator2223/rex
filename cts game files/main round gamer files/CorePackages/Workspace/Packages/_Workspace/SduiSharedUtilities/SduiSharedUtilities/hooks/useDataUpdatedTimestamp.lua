-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiSharedUtilities.SduiSharedUtilities.hooks.useDataUpdatedTimestamp
-- Decompile time: 1.21 ms

local SduiSharedUtilities = script:FindFirstAncestor("SduiSharedUtilities")
local Parent = SduiSharedUtilities.Parent
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)
local getSduiApiStore = require(SduiSharedUtilities.getSduiApiStore)

return function(a1, a2)
    -- Line: 7
    -- upvalues: React (val), getSduiApiStore (val), SignalsReact (val)
    -- types: a1: string, a2: string?
    return SignalsReact.useSignalState(
        (React.useCallback(
            function(a1_2) -- Line: 8; upvalues: a2 (val), a1 (val), getSduiApiStore (upval)
                return getSduiApiStore().getDataUpdatedTimestamp(a1, a1_2, if not a2 then nil else ("%*_%*"):format(a1, a2))
            end,
            {a1, a2}
        ))
    )
end