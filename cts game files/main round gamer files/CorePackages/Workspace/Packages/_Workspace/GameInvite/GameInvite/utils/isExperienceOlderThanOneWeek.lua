-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GameInvite.GameInvite.utils.isExperienceOlderThanOneWeek
-- Decompile time: 0.92 ms

local Workspace = game:GetService("Workspace")
return function(a1) -- Line: 7; upvalues: Workspace (val); types: a1: table
    if a1 ~= nil and a1.Created ~= nil then
        local v1 = DateTime.fromIsoDate(a1.Created)

        if v1 then
            local UnixTimestampMillis = v1.UnixTimestampMillis

            if 604800000 < Workspace:GetServerTimeNow() * 1000 - UnixTimestampMillis then
                return true
            end
        end
    end

    return false
end