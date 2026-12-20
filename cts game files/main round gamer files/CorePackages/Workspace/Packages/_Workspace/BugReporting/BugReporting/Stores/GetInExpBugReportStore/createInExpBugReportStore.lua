-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BugReporting.BugReporting.Stores.GetInExpBugReportStore.createInExpBugReportStore
-- Decompile time: 1.61 ms

local Parent = script:FindFirstAncestor("BugReporting").Parent
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)

return function() -- Line: 28; upvalues: Signals (val), SignalsReact (val)
    local u3, u4 = Signals.createSignal(nil)
    local u8, u9 = Signals.createSignal(nil)
    local u10 = 0

    return {
        open = function() -- Line: 35; upvalues: u10 (ref), u9 (val), u4 (val)
            u10 = u10 + 1
            u9(nil)
            u4(u10)
        end,
        close = function() -- Line: 41; upvalues: u4 (val)
            u4(nil)
        end,
        showResult = function(a1) -- Line: 45; upvalues: u9 (val); types: a1: boolean
            u9(if not a1 then "failed" else "succeeded")
        end,
        dismissResult = function() -- Line: 50; upvalues: u9 (val)
            u9(nil)
        end,
        getReportId = u3,
        useReportId = function() -- Line: 60; upvalues: SignalsReact (upval), u3 (val)
            return SignalsReact.useSignalState(u3)
        end,
        getResult = u8,
        useResult = function() -- Line: 64; upvalues: SignalsReact (upval), u8 (val)
            return (SignalsReact.useSignalState(u8))
        end,
        reset = function() -- Line: 67; upvalues: u4 (val), u9 (val)
            u4(nil)
            u9(nil)
        end,
    }
end