-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiSharedUtilities.SduiSharedUtilities.hooks.useComponentConfig
-- Decompile time: 1.76 ms

local SduiSharedUtilities = script:FindFirstAncestor("SduiSharedUtilities")
local Parent = SduiSharedUtilities.Parent
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)
local SduiCoreSystem = require(Parent.SduiCoreSystem)
local getSduiApiStore = require(SduiSharedUtilities.getSduiApiStore)
local FFlagSduiSignalStateNoStaleRead = (require(Parent.SharedFlags)).FFlagSduiSignalStateNoStaleRead

return function(a1, a2)
    -- Line: 12
    -- upvalues: React (val), getSduiApiStore (val), FFlagSduiSignalStateNoStaleRead (val), SduiCoreSystem (val)
    -- upvalues: SignalsReact (val)
    -- types: a1: string, a2: string?
    local v1 = {a1, a2}
    local v2 = React.useCallback(
        function(a1_2) -- Line: 14; upvalues: a2 (val), a1 (val), getSduiApiStore (upval)
            return getSduiApiStore().getRootConfig(a1, a1_2, if not a2 then nil else ("%*_%*"):format(a1, a2))
        end,
        v1
    )

    if FFlagSduiSignalStateNoStaleRead then
        return SduiCoreSystem.useCurrentSignalState(v2)
    end

    return SignalsReact.useSignalState(v2)
end