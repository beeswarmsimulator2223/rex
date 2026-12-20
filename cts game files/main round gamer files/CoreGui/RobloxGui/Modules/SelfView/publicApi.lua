-- Script path: game:GetService("CoreGui").RobloxGui.Modules.SelfView.publicApi
-- Decompile time: 0.68 ms

local Modules = (game:GetService("CoreGui")).RobloxGui.Modules
local selfViewVisibilityUpdatedSignal = require(Modules.SelfView.selfViewVisibilityUpdatedSignal)
local u11 = false

return {
    getSelfViewIsOpenAndVisible = function() -- Line: 8; upvalues: u11 (ref)
        return u11
    end,
    setSelfViewIsOpenAndVisible = function(a1) -- Line: 14; upvalues: u11 (ref), selfViewVisibilityUpdatedSignal (val)
        u11 = a1
        selfViewVisibilityUpdatedSignal:fire()
    end,
}