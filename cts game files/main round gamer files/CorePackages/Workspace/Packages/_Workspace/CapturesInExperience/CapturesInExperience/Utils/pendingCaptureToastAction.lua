-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CapturesInExperience.CapturesInExperience.Utils.pendingCaptureToastAction
-- Decompile time: 0.51 ms

local Parent_2 = script.Parent.Parent
require(Parent_2.Types)

local u6 = nil

return {
    set = function(a1) -- Line: 8; upvalues: u6 (ref)
        u6 = a1
    end,
    consume = function() -- Line: 12; upvalues: u6 (ref)
        local v1 = u6
        u6 = nil

        return v1
    end,
}