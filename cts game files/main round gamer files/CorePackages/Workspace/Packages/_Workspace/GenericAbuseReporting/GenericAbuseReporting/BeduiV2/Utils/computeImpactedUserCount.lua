-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericAbuseReporting.GenericAbuseReporting.BeduiV2.Utils.computeImpactedUserCount
-- Decompile time: 1.65 ms

local Players = game:GetService("Players")
return function(a1, a2) -- Line: 11; upvalues: Players (val); types: a2: string
    if a1 and a1.participants then
        local PlayerByUserId = Players:GetPlayerByUserId((tonumber(a2)))

        if PlayerByUserId and PlayerByUserId.Character and PlayerByUserId.Character.PrimaryPart then
            local PlayerByUserId_2, v1
            local v2 = 0

            for k in pairs(a1.participants) do
                v1 = tonumber(k)

                if v1 and v1 ~= PlayerByUserId.UserId then
                    PlayerByUserId_2 = Players:GetPlayerByUserId(v1)

                    if PlayerByUserId_2
                        and PlayerByUserId_2.Character
                        and PlayerByUserId_2.Character.PrimaryPart
                        and (PlayerByUserId_2.Character.PrimaryPart.Position - PlayerByUserId.Character.PrimaryPart.Position).Magnitude
                            <= 160 then
                        v2 = v2 + 1
                    end
                end
            end

            return v2
        end

        return 0
    end

    return 0
end