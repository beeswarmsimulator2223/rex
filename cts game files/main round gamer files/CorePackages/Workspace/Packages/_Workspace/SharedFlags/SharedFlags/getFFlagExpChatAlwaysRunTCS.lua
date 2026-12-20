-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SharedFlags.SharedFlags.getFFlagExpChatAlwaysRunTCS
-- Decompile time: 7.47 ms

local Chat = game:GetService("Chat")
game:DefineFastFlag("DebugExpChatAlwaysRunTCS", false)

local u16 = game:DefineFastFlag("ExpChatMigrationReplicationFix", false)
local RobloxReplicatedStorage = game:GetService("RobloxReplicatedStorage")
local IsAutoMigrated = Chat.IsAutoMigrated

if not game:GetService("RunService"):IsServer() then
    IsAutoMigrated = RobloxReplicatedStorage:GetAttribute("ChatMigratedToExpChat") == true
    ;(RobloxReplicatedStorage:GetAttributeChangedSignal("ChatMigratedToExpChat")):Connect(function()
        -- Line: 23
        -- upvalues: IsAutoMigrated (ref), RobloxReplicatedStorage (val), Chat (val)
        IsAutoMigrated = RobloxReplicatedStorage:GetAttribute("ChatMigratedToExpChat") == true
        Chat.IsAutoMigrated = IsAutoMigrated
    end)
else
    RobloxReplicatedStorage:SetAttribute("ChatMigratedToExpChat", Chat.IsAutoMigrated)

    ;(Chat:GetPropertyChangedSignal("IsAutoMigrated")):Connect(function()
        -- Line: 17
        -- upvalues: RobloxReplicatedStorage (val), Chat (val), IsAutoMigrated (ref)
        RobloxReplicatedStorage:SetAttribute("ChatMigratedToExpChat", Chat.IsAutoMigrated)

        IsAutoMigrated = Chat.IsAutoMigrated
    end)
end

local function IsChatAutoMigrated() -- Line: 29; upvalues: u16 (val), Chat (val), IsAutoMigrated (ref)
    if game:GetEngineFeature("ChatServiceCompatibilityForAll") then
        return true
    end

    if u16 and game:GetEngineFeature("TCSMigrationReplicationFix") then
        return Chat.IsAutoMigrated
    end

    return IsAutoMigrated
end

return function() -- Line: 41; upvalues: u16 (val), Chat (val), IsAutoMigrated (ref)
    return (if not game:GetEngineFeature("ChatServiceCompatibilityForAll") then
        if not u16 then
            IsAutoMigrated
        else
            if not game:GetEngineFeature("TCSMigrationReplicationFix") then
                IsAutoMigrated
            else
                Chat.IsAutoMigrated
    else
        true)
        or game:GetFastFlag("DebugExpChatAlwaysRunTCS")
end