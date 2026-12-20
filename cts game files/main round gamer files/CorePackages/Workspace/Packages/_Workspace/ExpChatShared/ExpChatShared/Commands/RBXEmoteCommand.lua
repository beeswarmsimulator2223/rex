-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChatShared.ExpChatShared.Commands.RBXEmoteCommand
-- Decompile time: 9.21 ms

local StarterPlayer = game:GetService("StarterPlayer")
require(script.Parent.types)

local ExpChatShared = script:FindFirstAncestor("ExpChatShared")
local u21 = require(ExpChatShared.Logger):new("ExpChat/Command/Emote")
local u22 = {
    wave = true,
    point = true,
    dance = true,
    dance1 = true,
    dance2 = true,
    dance3 = true,
    laugh = true,
    cheer = true,
}

local function getDanceBasedOnRigType(a1) -- Line: 18; types: a1: userdata
    local v1 = nil
    local Humanoid = a1:FindFirstChildOfClass("Humanoid")

    if Humanoid then
        if Humanoid.RigType == Enum.HumanoidRigType.R15 then
            return "dance"
        end

        if Humanoid.RigType == Enum.HumanoidRigType.R6 then
            v1 = "dance" .. math.random(1, 3)
        end
    end

    return v1
end

local function handleLegacyEmote(a1, a2) -- Line: 33; upvalues: u21 (val); types: a1: string, a2: userdata
    local success, err = pcall(function() -- Line: 34; upvalues: a2 (val), a1 (ref), u21 (upval)
        local Animate = a2:FindFirstChild("Animate")

        if Animate then
            local PlayEmote = Animate:FindFirstChild("PlayEmote")

            if PlayEmote and PlayEmote:IsA("BindableFunction") then
                if a1 == "dance" then
                    local v1 = nil
                    local Humanoid = a2:FindFirstChildOfClass("Humanoid")

                    if Humanoid then
                        if Humanoid.RigType == Enum.HumanoidRigType.R15 then
                            v1 = "dance"
                        elseif Humanoid.RigType == Enum.HumanoidRigType.R6 then
                            v1 = "dance" .. math.random(1, 3)
                        end
                    end

                    a1 = v1
                end

                PlayEmote:Invoke(a1)

                return true
            end

            u21:debug("PlayEmote BindableFunction does not exist.")
        end

        return false
    end)

    if success and err then
        u21:debug("Playing legacy emote successfully")
        return
    end

    return {key = "InGame.EmotesMenu.ErrorMessageNotSupported", metadata = "Roblox.Emote.Error.NotSupported"}
end

local function getValidEmoteOrResponse(a1, a2) -- Line: 63; types: a1: userdata, a2: string
    local v1 = tonumber(a2, 10)

    if not v1 then
        for k, v in pairs((a1:GetEmotes())) do
            if string.lower(k) == a2 then
                return k, nil
            end
        end

        return nil,
            {
                key = "CoreScripts.TextChat.Emote.Error.NotOwnedGeneric",
                metadata = "Roblox.Emote.Error.NotOwnedGeneric",
            }
    end

    local EquippedEmotes = a1:GetEquippedEmotes()

    if EquippedEmotes[v1] then
        return EquippedEmotes[v1].Name, nil
    end

    if v1 >= 1 and v1 <= 8 then
        return nil,
            {
                key = "CoreScripts.TextChat.Emote.Error.NotEquipped",
                metadata = "Roblox.Emote.Error.EmoteNotEquipped",
            }
    end

    return nil, {
        key = "CoreScripts.TextChat.Emote.Error.DoesNotExist",
        metadata = "Roblox.Emote.Error.DoesNotExist",
    }
end

return {
    name = script.Name,
    alias = {"/emote", "/e"},
    clientRun = function(a1, a2, a3)
        -- Line: 105
        -- upvalues: u21 (val), u22 (val), handleLegacyEmote (val), StarterPlayer (val), getValidEmoteOrResponse (val)
        local v1 = nil

        if string.sub(a3, 1, 3):lower() == "/e " then
            v1 = string.sub(a3, 4)
        elseif string.sub(a3, 1, 7):lower() == "/emote " then
            v1 = string.sub(a3, 8)
        end

        if not v1 then
            u21:debug("No emote string given")
            return {
                key = "CoreScripts.TextChat.Emote.Error.DoesNotExist",
                metadata = "Roblox.Emote.Error.DoesNotExist",
            }
        end

        v1 = string.lower(v1)
        local LocalCharacter = a1:getState().LocalCharacter

        if u22[v1] then
            u21:trace("Legacy emote found")
            return handleLegacyEmote(v1, LocalCharacter)
        end

        if not StarterPlayer.UserEmotesEnabled then
            u21:debug("Experience does not have emotes enabled")
            return {
                key = "CoreScripts.TextChat.Emote.Error.NotEnabled",
                metadata = "Roblox.Emote.Error.UserEmotesNotEnabled",
            }
        end

        if not LocalCharacter then
            u21:debug("No character loaded")
            return {
                key = "InGame.EmotesMenu.ErrorMessageTemporarilyUnavailable",
                metadata = "Roblox.Emote.Error.TemporarilyUnavailable",
            }
        end

        if not LocalCharacter:FindFirstChild("Animate") then
            u21:debug("Animate script missing")
            return {
                key = "InGame.EmotesMenu.ErrorMessageNotSupported",
                metadata = "Roblox.Emote.Error.NotSupported",
            }
        end

        local Humanoid = LocalCharacter:FindFirstChildOfClass("Humanoid")

        if not Humanoid then
            u21:debug("Humanoid missing")
            return {
                key = "InGame.EmotesMenu.ErrorMessageTemporarilyUnavailable",
                metadata = "Roblox.Emote.Error.TemporarilyUnavailable",
            }
        end

        if Humanoid.RigType ~= Enum.HumanoidRigType.R15 then
            u21:debug("Humanoid.RigType is not R15")
            return {
                key = "InGame.EmotesMenu.ErrorMessageSwitchToR15",
                metadata = "Roblox.Emote.Error.SwitchToR15",
            }
        end

        local HumanoidDescription = Humanoid:FindFirstChildOfClass("HumanoidDescription")

        if not HumanoidDescription then
            u21:debug("HumanoidDescription missing")
            return {
                key = "InGame.EmotesMenu.ErrorMessageNotSupported",
                metadata = "Roblox.Emote.Error.NotSupported",
            }
        end

        local u112, v2 = getValidEmoteOrResponse(HumanoidDescription, v1)

        if not u112 then
            u21:debug("Could not find a valid emote within HumanoidDescription")
            return v2
        end

        local success, err = pcall(function() -- Line: 192; upvalues: Humanoid (val), u112 (val)
            return Humanoid:PlayEmoteAsync(u112)
        end)

        if success and err then
            u21:debug("Playing emote: {}", (tostring(u112)))
            return nil
        end

        u21:debug("Humanoid:PlayEmote encountered an error: {}", err)

        return {
            key = "InGame.EmotesMenu.ErrorMessageAnimationPlaying",
            metadata = "Roblox.Emote.Error.AnimationPlaying",
        }
    end,
}