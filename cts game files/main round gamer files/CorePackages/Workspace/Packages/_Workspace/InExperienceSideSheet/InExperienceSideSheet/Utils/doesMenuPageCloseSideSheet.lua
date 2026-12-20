-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceSideSheet.InExperienceSideSheet.Utils.doesMenuPageCloseSideSheet
-- Decompile time: 0.46 ms

local u0 = {
    ExitModalPage = true,
    LeaveGamePage = true,
    LeaveGameToHomePage = true,
    LeaveGameUpsellPage = true,
    ResetCharacter = true,
}
return function(a1) -- Line: 11; upvalues: u0 (val); types: a1: string?
    local v1 = false

    if a1 ~= nil then
        v1 = u0[a1] == true
    end

    return v1
end