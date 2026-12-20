-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.utils.dictationU13NoticeLatch
-- Decompile time: 1.76 ms

local Parent = (script:FindFirstAncestor("BuildExperience")).Parent
local LocalUserIdStore = require(Parent.LocalUserIdStore).LocalUserIdStore
local u10 = false
local u11 = nil

return {
    hasShown = function() -- Line: 13; upvalues: u10 (ref), u11 (ref), LocalUserIdStore (val)
        return u10 and u11 == LocalUserIdStore.getCurrentUserId(false)
    end,
    markShown = function() -- Line: 16; upvalues: u10 (ref), u11 (ref), LocalUserIdStore (val)
        u10 = true
        u11 = LocalUserIdStore.getCurrentUserId(false)
    end,
    reset = function() -- Line: 21; upvalues: u10 (ref), u11 (ref)
        u10 = false
        u11 = nil
    end,
}