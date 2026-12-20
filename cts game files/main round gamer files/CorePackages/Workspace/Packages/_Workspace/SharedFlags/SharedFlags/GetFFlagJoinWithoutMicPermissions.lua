-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SharedFlags.SharedFlags.GetFFlagJoinWithoutMicPermissions
-- Decompile time: 0.79 ms

game:DefineFastFlag("JoinWithoutMicPermissions3", false)

local u6 = true

return function(a1) -- Line: 14; upvalues: u6 (ref); types: a1: boolean?
    if a1 ~= nil then
        u6 = a1
    end

    return game:GetFastFlag("JoinWithoutMicPermissions3") and u6
end