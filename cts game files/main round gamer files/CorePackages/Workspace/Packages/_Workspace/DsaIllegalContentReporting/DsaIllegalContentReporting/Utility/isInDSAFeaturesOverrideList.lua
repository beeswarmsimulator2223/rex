-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DsaIllegalContentReporting.DsaIllegalContentReporting.Utility.isInDSAFeaturesOverrideList
-- Decompile time: 3.41 ms

local Players = game:GetService("Players")
game:DefineFastString("DSAReportingAndTransparencyOverrideUserIds", "")

function isInDSAFeaturesOverrideList(a1) -- Line: 5; upvalues: Players (val); types: a1: number?
    local UserId = 0

    if a1 == nil then
        local LocalPlayer = Players.LocalPlayer

        while not LocalPlayer do
            Players:GetPropertyChangedSignal("LocalPlayer"):Wait()

            LocalPlayer = Players.LocalPlayer
        end

        if LocalPlayer then
            UserId = LocalPlayer.UserId
        end
    else
        UserId = a1
    end

    for i in game:GetFastString("DSAReportingAndTransparencyOverrideUserIds"):gmatch("%d+") do
        if tonumber(i) == UserId then
            return true
        end
    end

    return false
end

return isInDSAFeaturesOverrideList