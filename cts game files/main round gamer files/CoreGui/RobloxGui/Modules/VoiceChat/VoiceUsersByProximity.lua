-- Script path: game:GetService("CoreGui").RobloxGui.Modules.VoiceChat.VoiceUsersByProximity
-- Decompile time: 5.34 ms

require(script.Parent.VoiceChatServiceManager)

local function getPlayerPrimaryPart(a1) -- Line: 4; types: a1: userdata
    return a1 and a1.Character and a1.Character.PrimaryPart
end

local function getPlayerDistanceFrom(a1, a2) -- Line: 8; types: a1: userdata, a2: vector
    local Character = a1 and a1.Character and a1.Character.PrimaryPart
    local Magnitude = nil

    if Character then
        Magnitude = (Character.Position - a2).Magnitude
    end

    return Magnitude
end

return {
    getComparator = function(a1) -- Line: 19; types: a1: vector
        return function(a1_2, a2) -- Line: 20; upvalues: a1 (val); types: a1_2: userdata, a2: userdata
            local Character = a1_2 and a1_2.Character and a1_2.Character.PrimaryPart
            local Character_2 = a2 and a2.Character and a2.Character.PrimaryPart

            if not Character and not Character_2 then
                return (a1_2.Name:lower()) < a2.Name:lower()
            end

            if Character and not Character_2 then
                return true
            end

            if not Character and Character_2 then
                return false
            end

            local Character_3 = a1_2 and a1_2.Character and a1_2.Character.PrimaryPart
            local Magnitude = nil

            if Character_3 then
                Magnitude = (Character_3.Position - a1).Magnitude
            end

            local Character_4 = a2 and a2.Character and a2.Character.PrimaryPart
            local Magnitude_2 = nil

            if Character_4 then
                Magnitude_2 = (Character_4.Position - a1).Magnitude
            end

            return Magnitude < Magnitude_2
        end
    end,
    getSortedPlayers = function(a1, a2, a3, a4, a5, a6, a7)
        -- Line: 41
        -- types: a1: userdata, a3: vector, a4: number?, a5: boolean?, a6: userdata?, a7: boolean?
        local Character_2, Magnitude, PlayerByUserId
        local v1 = {}

        local function v2(a1, a2) -- Line: 20; upvalues: a3 (val); types: a1: userdata, a2: userdata
            local Character = a1 and a1.Character and a1.Character.PrimaryPart
            local Character_2 = a2 and a2.Character and a2.Character.PrimaryPart

            if not Character and not Character_2 then
                return (a1.Name:lower()) < a2.Name:lower()
            end

            if Character and not Character_2 then
                return true
            end

            if not Character and Character_2 then
                return false
            end

            local Character_3 = a1 and a1.Character and a1.Character.PrimaryPart
            local Magnitude = nil

            if Character_3 then
                Magnitude = (Character_3.Position - a3).Magnitude
            end

            local Character_4 = a2 and a2.Character and a2.Character.PrimaryPart
            local Magnitude_2 = nil

            if Character_4 then
                Magnitude_2 = (Character_4.Position - a3).Magnitude
            end

            return Magnitude < Magnitude_2
        end

        local v3, v4, v5, v6, v7, v8 = a1, a6, a7, a4, a5, a2

        for k, v in pairs(a2.participants) do
            PlayerByUserId = v3:GetPlayerByUserId(k)

            if PlayerByUserId and v4 ~= PlayerByUserId then
                if v5
                    or PlayerByUserId
                        and PlayerByUserId.Character and PlayerByUserId.Character.PrimaryPart then
                    if not v6 then
                        if not v7
                            or (v8:getRecentUsersInteractionData())[tostring(PlayerByUserId.UserId)] then
                            table.insert(v1, PlayerByUserId)
                        end
                    elseif PlayerByUserId then
                        Character_2 = PlayerByUserId
                            and PlayerByUserId.Character and PlayerByUserId.Character.PrimaryPart
                        Magnitude = nil

                        if Character_2 then
                            Magnitude = (Character_2.Position - a3).Magnitude
                        end

                        if not (v6 < Magnitude) then
                            if not v7
                                or (v8:getRecentUsersInteractionData())[tostring(PlayerByUserId.UserId)] then
                                table.insert(v1, PlayerByUserId)
                            end
                        end
                    elseif not v7 or (v8:getRecentUsersInteractionData())[tostring(PlayerByUserId.UserId)] then
                        table.insert(v1, PlayerByUserId)
                    end
                end
            end
        end

        table.sort(v1, v2)

        return v1
    end,
}