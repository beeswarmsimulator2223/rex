-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AccountSettingsEntryPoints.AccountSettingsEntryPoints.LeaveRobloxConfirmation
-- Decompile time: 0.83 ms

local Parent = script.Parent
local u2 = nil

return {
    register = function(a1) -- Line: 15; upvalues: u2 (ref); types: a1: function
        u2 = a1
        return function() -- Line: 17; upvalues: u2 (upval), a1 (val)
            if u2 == a1 then
                u2 = nil
            end
        end
    end,
    confirm = function(a1, a2) -- Line: 24; upvalues: u2 (ref), Parent (val); types: a1: function, a2: function
        (u2 or require(Parent.LeaveRobloxDialogPresenter).show)(a1, a2)
    end,
}