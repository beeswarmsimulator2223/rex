-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ContactImporter.ContactImporter.Signals.autoPromptStatus
-- Decompile time: 0.71 ms

local Parent = (script:FindFirstAncestor("ContactImporter")).Parent
local u10 = nil
local u12 = require(Parent.AppCommonLib).Signal.new()

return {
    getStatus = function() -- Line: 14; upvalues: u10 (ref)
        return u10
    end,
    setStatus = function(a1) -- Line: 9; upvalues: u10 (ref), u12 (val); types: a1: boolean?
        u10 = a1
        u12:fire(a1)
    end,
    statusChanged = u12,
}