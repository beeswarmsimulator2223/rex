-- Script path: game:GetService("CoreGui").RobloxGui.Modules.TopBar.Thunks.RespawnCharacter
-- Decompile time: 1.07 ms

local AvatarEditorService = game:GetService("AvatarEditorService")
local Players = game:GetService("Players")
local Parent_2 = script.Parent.Parent

if require(Parent_2.Flags.FFlagTopBarDeprecateRespawnRodux) then
    return nil
end

return function(a1) -- Line: 13; upvalues: AvatarEditorService (val), Players (val)
    local v1 = a1:getState()
    AvatarEditorService:BustAvatarFetchCache()

    if v1.respawn.customCallback then
        v1.respawn.customCallback:Fire()
        return
    end

    local Character = Players.LocalPlayer.Character

    if Character ~= nil then
        local Humanoid = Character:FindFirstChild("Humanoid")

        if Humanoid ~= nil and Humanoid:IsA("Humanoid") then
            Humanoid.Health = 0
        end
    end
end