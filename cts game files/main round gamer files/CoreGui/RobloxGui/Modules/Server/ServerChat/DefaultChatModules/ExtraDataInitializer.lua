-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Server.ServerChat.DefaultChatModules.ExtraDataInitializer
-- Decompile time: 8.97 ms

local u0 = {}
u0.Groups = {{GroupId = 1200769, ChatColor = Color3.new(1, 0.8431372549019608, 0)}}
u0.Players = {{}}

local function MakeIsInGroup(a1, a2) -- Line: 23
    local v1 = true

    if type(a2) ~= "nil" then
        v1 = type(a2) == "number"
    end

    assert(v1, "requiredRank must be a number or nil")

    return function(a1_2) -- Line: 26; upvalues: a2 (val), a1 (val)
        if a1_2 and a1_2.UserId then
            local UserId = a1_2.UserId
            local u3 = false
            local success, err = pcall(function() -- Line: 31; upvalues: a2 (upval), u3 (ref), a1_2 (val), a1 (upval)
                if not a2 then
                    u3 = a1_2:IsInGroup(a1)
                    return
                end

                local RankInGroup = a1_2:GetRankInGroup(a1)
                u3 = a2 < RankInGroup
            end)

            if not success and err then
                print("Error checking in group: " .. err)
            end

            return u3
        end

        return false
    end
end

;(function() -- Line: 49; upvalues: u0 (val)
    if u0.Groups then
        local v1

        for k, v in pairs(u0.Groups) do
            local GroupId = v.GroupId
            local Rank = v.Rank
            v1 = true

            if type(Rank) ~= "nil" then
                v1 = type(Rank) == "number"
            end

            assert(v1, "requiredRank must be a number or nil")

            function v:IsInGroup() -- Line: 26; upvalues: Rank (val), GroupId (val)
                if self and self.UserId then
                    local UserId = self.UserId
                    local u3 = false
                    local success, err = pcall(function()
                        -- Line: 31
                        -- upvalues: Rank (upval), u3 (ref), self (val), GroupId (upval)
                        if not Rank then
                            u3 = self:IsInGroup(GroupId)
                            return
                        end

                        local RankInGroup = self:GetRankInGroup(GroupId)
                        u3 = Rank < RankInGroup
                    end)

                    if not success and err then
                        print("Error checking in group: " .. err)
                    end

                    return u3
                end

                return false
            end
        end
    end
end)()

local Players = game:GetService("Players")

local function GetSpecialChatColor(a1) -- Line: 60; upvalues: u0 (val), Players (val)
    if u0.Players then
        local v1 = Players:FindFirstChild(a1)

        if v1 then
            for k, v in pairs(u0.Players) do
                if v1.UserId == v.UserId then
                    return v.ChatColor
                end
            end
        end
    end

    if u0.Groups then
        for k2, i in pairs(u0.Groups) do
            if i.IsInGroup(Players:FindFirstChild(a1)) then
                return i.ChatColor
            end
        end
    end
end

return function(a1) -- Line: 80; upvalues: GetSpecialChatColor (val), Players (val)
    local u1 = {}
    local v1 = Color3.new(0.9921568627450981, 0.1607843137254902, 0.2627450980392157)
    local v2 = Color3.new(0.00392156862745098, 0.6352941176470588, 1)
    local v3 = Color3.new(0.00784313725490196, 0.7215686274509804, 0.3411764705882353)
    local Color = (BrickColor.new("Bright violet")).Color
    local Color_2 = BrickColor.new("Bright orange").Color
    u1[1] = v1
    u1[2] = v2
    u1[3] = v3
    u1[4] = Color
    u1[5] = Color_2
    u1[6] = BrickColor.new("Bright yellow").Color
    u1[7] = BrickColor.new("Light reddish violet").Color
    u1[8] = BrickColor.new("Brick yellow").Color

    local function GetNameValue(a1) -- Line: 93
        local v1, v2
        local v3 = 0
        local v4 = #a1
        local v5 = a1

        for i = 1, v4 do
            v1 = string.byte((string.sub(v5, i, i)))
            v2 = #v5 - i + 1

            if #v5 % 2 == 1 then
                v2 = v2 - 1
            end

            if 2 <= v2 % 4 then
                v1 = -v1
            end

            v3 = v3 + v1
        end

        return v3
    end

    local function ComputeNameColor(a1) -- Line: 110; upvalues: u1 (val), GetNameValue (val)
        return u1[(GetNameValue(a1) + 0) % #u1 + 1]
    end

    local function GetNameColor(a1) -- Line: 114; upvalues: u1 (val), GetNameValue (val)
        local Player = a1:GetPlayer()

        if Player and Player.Team ~= nil then
            return Player.TeamColor.Color
        end

        return u1[(GetNameValue(a1.Name) + 0) % #u1 + 1]
    end

    local function onNewSpeaker(a1_2)
        -- Line: 124
        -- upvalues: a1 (val), u1 (val), GetNameValue (val), GetSpecialChatColor (upval)
        local Speaker = a1:GetSpeaker(a1_2)

        if not Speaker:GetExtraData("NameColor") then
            local Player = Speaker:GetPlayer()
            Speaker:SetExtraData("NameColor", if not Player or Player.Team == nil then u1[(GetNameValue(Speaker.Name) + 0) % #u1 + 1] else Player.TeamColor.Color)
        end

        if not Speaker:GetExtraData("ChatColor") then
            local v1 = GetSpecialChatColor(a1_2)

            if v1 then
                Speaker:SetExtraData("ChatColor", v1)
            end
        end

        if not Speaker:GetExtraData("Tags") then
            Speaker:SetExtraData(
                "Tags",
                {}
            )
        end
    end

    a1.SpeakerAdded:connect(onNewSpeaker)

    for k, v in pairs(a1:GetSpeakerList()) do
        onNewSpeaker(v)
    end

    local u60 = {}
    Players.PlayerAdded:connect(function(a1_2)
        -- Line: 161
        -- upvalues: a1 (val), u1 (val), GetNameValue (val), u60 (val)
        u60[a1_2] = (a1_2.Changed:connect(function(a1_3)
            -- Line: 162
            -- upvalues: a1 (upval), a1_2 (val), u1 (upval), GetNameValue (upval)
            local Speaker = a1:GetSpeaker(a1_2.Name)

            if Speaker then
                if a1_3 == "TeamColor" or a1_3 == "Neutral" or a1_3 == "Team" then
                    local Player = Speaker:GetPlayer()
                    Speaker:SetExtraData("NameColor", if not Player or Player.Team == nil then u1[(GetNameValue(Speaker.Name) + 0) % #u1 + 1] else Player.TeamColor.Color)
                end
            end
        end))
    end)

    Players.PlayerRemoving:connect(function(a1) -- Line: 173; upvalues: u60 (val)
        local v1 = u60[a1]

        if v1 then
            v1:Disconnect()
        end

        u60[a1] = nil
    end)
end