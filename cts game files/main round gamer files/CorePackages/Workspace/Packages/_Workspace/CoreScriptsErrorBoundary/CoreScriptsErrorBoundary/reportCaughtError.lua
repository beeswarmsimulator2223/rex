-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CoreScriptsErrorBoundary.CoreScriptsErrorBoundary.reportCaughtError
-- Decompile time: 0.60 ms

local formatCaughtError = require(script.Parent.formatCaughtError)
return function(a1, a2) -- Line: 3; upvalues: formatCaughtError (val)
    local u5 = formatCaughtError(a1, a2)
    task.spawn(function() -- Line: 5; upvalues: u5 (val)
        error(u5, 0)
    end)
end