-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AuthCommon.AuthCommon.Utils.scheduleAccountSwitchRelaunchFallback
-- Decompile time: 1.66 ms

local Parent = script:FindFirstAncestor("AuthCommon").Parent
local Promise = require(Parent.Promise)
local GetFIntAccountSwitchRelaunchFallbackSeconds = (require(Parent.SharedFlags)).GetFIntAccountSwitchRelaunchFallbackSeconds

return function(a1, a2)
    -- Line: 28
    -- upvalues: Promise (val), GetFIntAccountSwitchRelaunchFallbackSeconds (val)
    -- types: a1: function, a2: table?
    local delay = (a2 or {}).delay or Promise.delay
    return (delay((GetFIntAccountSwitchRelaunchFallbackSeconds()))):andThen(function() -- Line: 32; upvalues: a1 (val)
        a1()
    end)
end