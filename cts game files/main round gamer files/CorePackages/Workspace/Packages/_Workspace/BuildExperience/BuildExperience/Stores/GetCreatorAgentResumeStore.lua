-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Stores.GetCreatorAgentResumeStore
-- Decompile time: 0.98 ms

local Parent = script:FindFirstAncestor("BuildExperience").Parent
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)

return Signals.createComputed(function() -- Line: 18; upvalues: Signals (val), SignalsReact (val)
    local u3, v1 = Signals.createSignal(nil)
    return {
        getActiveTarget = u3,
        useActiveTarget = function() -- Line: 21; upvalues: SignalsReact (upval), u3 (val)
            return SignalsReact.useSignalState(u3)
        end,
        setActiveTarget = v1,
    }
end)