-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Server.RemoteAllowList
-- Decompile time: 1.68 ms

local CorePackages = game:GetService("CorePackages")
local SharedFlags = require(CorePackages.Workspace.Packages.SharedFlags)
local FFlagEnableModerateChatRemoteEvent = SharedFlags.FFlagEnableModerateChatRemoteEvent
local FFlagPlatformLeaderboardRccEnabled = SharedFlags.FFlagPlatformLeaderboardRccEnabled
local FFlagLuaAppsEnablePromptVIPServerPurchase = SharedFlags.FFlagLuaAppsEnablePromptVIPServerPurchase
local FFlagEnableGetIsVipServerOwnerRemote = SharedFlags.FFlagEnableGetIsVipServerOwnerRemote
local u19 = game:DefineFastFlag("RemoteAllowListAddExpChatFeatureValueChanged", false)

return function()
    -- Line: 10
    -- upvalues: FFlagEnableGetIsVipServerOwnerRemote (val), FFlagEnableModerateChatRemoteEvent (val), u19 (val)
    -- upvalues: FFlagLuaAppsEnablePromptVIPServerPurchase (val), FFlagPlatformLeaderboardRccEnabled (val)
    assert(game:FindService("NetworkServer") ~= nil)

    local NetworkServer = game:GetService("NetworkServer")
    local v1 = {}

    table.insert(v1, "GetServerVersion")
    table.insert(v1, "GetServerChannel")
    table.insert(v1, "WhisperChat")
    table.insert(v1, "GetServerType")

    if FFlagEnableGetIsVipServerOwnerRemote then
        table.insert(v1, "GetIsVipServerOwner")
    end

    table.insert(v1, "ServerSideBulkPurchaseEvent")
    table.insert(v1, "CanChatWith")
    table.insert(v1, "SetPlayerBlockList")
    table.insert(v1, "UpdatePlayerBlockList")
    table.insert(v1, "NewPlayerGroupDetails")
    table.insert(v1, "NewPlayerCanManageDetails")
    table.insert(v1, "SendPlayerBlockList")
    table.insert(v1, "UpdateLocalPlayerBlockList")
    table.insert(v1, "SendPlayerProfileSettings")
    table.insert(v1, "UpdatePlayerProfileSettings")
    table.insert(v1, "ShowPlayerJoinedFriendsToast")
    table.insert(v1, "ShowFriendJoinedPlayerToast")
    table.insert(v1, "CreateOrJoinParty")
    table.insert(v1, "RequestPlayerProfileSettings")

    if FFlagEnableModerateChatRemoteEvent then
        table.insert(v1, "ModerateChatSettingUpdated")
    end

    if u19 then
        table.insert(v1, "ExpChatFeatureValueChanged")
    end

    table.insert(v1, "SetDialogInUse")
    table.insert(v1, "RequestDeviceCameraOrientationCapability")
    table.insert(v1, "RequestDeviceCameraCFrame")
    table.insert(v1, "ReplicateDeviceCameraCFrame")
    table.insert(v1, "ReferredPlayerJoin")
    table.insert(v1, "BuildExperiencePlaytestTeleport")

    if FFlagLuaAppsEnablePromptVIPServerPurchase then
        table.insert(v1, "TeleportToPurchasedVIPServer")
    end

    table.insert(v1, "SetUserActive")
    table.insert(v1, "AvatarGesturesVRPlayer")

    if FFlagPlatformLeaderboardRccEnabled then
        table.insert(v1, "PlatformLeaderboardPush")
        table.insert(v1, "PlatformLeaderboardTabOpened")
        table.insert(v1, "PlatformLeaderboardTabClosed")
    end

    NetworkServer:InitializeRemoteAllowList(v1)
end