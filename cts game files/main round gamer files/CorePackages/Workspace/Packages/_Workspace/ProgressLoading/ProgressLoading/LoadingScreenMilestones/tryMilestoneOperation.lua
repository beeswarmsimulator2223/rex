-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProgressLoading.ProgressLoading.LoadingScreenMilestones.tryMilestoneOperation
-- Decompile time: 0.54 ms

local forwardErrorToScriptContext = require(script.Parent.forwardErrorToScriptContext)

local function reportMilestoneError(a1) -- Line: 3; upvalues: forwardErrorToScriptContext (val)
    forwardErrorToScriptContext(debug.traceback(tostring(a1), 2))
end

return function(a1) -- Line: 7; upvalues: reportMilestoneError (val); types: a1: function
    return (xpcall(a1, reportMilestoneError))
end