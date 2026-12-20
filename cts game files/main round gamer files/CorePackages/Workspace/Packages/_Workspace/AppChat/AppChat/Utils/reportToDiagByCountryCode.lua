-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Utils.reportToDiagByCountryCode
-- Decompile time: 0.91 ms

local Parent = (script:FindFirstAncestor("AppChat")).Parent
local ReportToDiagByCountryCode = require(Parent.Analytics).ReportToDiagByCountryCode

return function(a1, a2, a3) -- Line: 6; upvalues: ReportToDiagByCountryCode (val); types: a3: number
    ReportToDiagByCountryCode(a1, a2, a3 * 1000, 100)
end