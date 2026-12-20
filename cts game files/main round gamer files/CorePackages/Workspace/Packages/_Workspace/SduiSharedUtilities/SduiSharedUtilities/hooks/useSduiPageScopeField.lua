-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiSharedUtilities.SduiSharedUtilities.hooks.useSduiPageScopeField
-- Decompile time: 0.65 ms

local Parent = script:FindFirstAncestor("SduiSharedUtilities").Parent
local SignalsReact = require(Parent.SignalsReact)
local getSduiClientPageScope = require(Parent.SduiCoreSystem).getSduiClientPageScope

local function u13() -- Line: 7
    return nil
end

return function(a1, a2)
    -- Line: 11
    -- upvalues: getSduiClientPageScope (val), u13 (val), SignalsReact (val)
    -- types: a2: string
    return SignalsReact.useSignalState(if not a1 then u13 else if not a1.configKey then u13 else getSduiClientPageScope(a1.configKey).getSignal(a2))
end