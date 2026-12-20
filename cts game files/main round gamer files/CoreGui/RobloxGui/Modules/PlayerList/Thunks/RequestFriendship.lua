-- Script path: game:GetService("CoreGui").RobloxGui.Modules.PlayerList.Thunks.RequestFriendship
-- Decompile time: 4.89 ms

local CoreGui = game:GetService("CoreGui")
local RbxAnalyticsService = game:GetService("RbxAnalyticsService")
local Players = game:GetService("Players")
local CorePackages = game:GetService("CorePackages")
local LocalPlayer = Players.LocalPlayer
local RobloxGui = CoreGui:WaitForChild("RobloxGui")
local RobloxTranslator = require(CorePackages.Workspace.Packages.RobloxTranslator)
local FriendingUtility = require(RobloxGui.Modules.FriendingUtility)
local SendNotificationInfo = RobloxGui:WaitForChild("SendNotificationInfo")
local FFlagRemoveHardCodedFriendLimitPrompt = require(RobloxGui.Modules.Flags.FFlagRemoveHardCodedFriendLimitPrompt)

return function(a1, a2)
    -- Line: 18
    -- upvalues: FFlagRemoveHardCodedFriendLimitPrompt (val), RbxAnalyticsService (val), Players (val)
    -- upvalues: LocalPlayer (val), FriendingUtility (val), SendNotificationInfo (val), RobloxTranslator (val)
    return function()
        -- Line: 19
        -- upvalues: FFlagRemoveHardCodedFriendLimitPrompt (upval), RbxAnalyticsService (upval), a1 (val)
        -- upvalues: Players (upval), LocalPlayer (upval), FriendingUtility (upval), a2 (val)
        -- upvalues: SendNotificationInfo (upval), RobloxTranslator (upval)
        coroutine.wrap(function()
            -- Line: 20
            -- upvalues: FFlagRemoveHardCodedFriendLimitPrompt (upval), RbxAnalyticsService (upval), a1 (upval)
            -- upvalues: Players (upval), LocalPlayer (upval), FriendingUtility (upval), a2 (upval)
            -- upvalues: SendNotificationInfo (upval), RobloxTranslator (upval)
            if FFlagRemoveHardCodedFriendLimitPrompt then
                RbxAnalyticsService:ReportCounter("PlayerDropDown-RequestFriendship")
                RbxAnalyticsService:TrackEvent("Game", "RequestFriendship", "PlayerDropDown")

                if a1.Parent ~= Players then
                    return
                end

                LocalPlayer:RequestFriendship(a1)

                return
            end

            local FriendCountAsync = FriendingUtility:GetFriendCountAsync(a1.UserId)
            local FriendCountAsync_2 = FriendingUtility:GetFriendCountAsync(LocalPlayer.UserId)

            if FriendCountAsync_2 and FriendCountAsync then
                if FriendCountAsync_2 < 200 and FriendCountAsync < 200 then
                    RbxAnalyticsService:ReportCounter("PlayerDropDown-RequestFriendship")
                    RbxAnalyticsService:TrackEvent("Game", "RequestFriendship", "PlayerDropDown")

                    if a1.Parent ~= Players then
                        return
                    end

                    LocalPlayer:RequestFriendship(a1)

                    return
                end

                if FriendCountAsync_2 >= 200 then
                    SendNotificationInfo:Fire({
                        Text = "You are at the max friends limit.",
                        Duration = 5,
                        Title = if not a2 then "Cannot send friend request" else "Cannot accept friend request",
                    })
                    return
                end

                if FriendCountAsync >= 200 then
                    local v1 = RobloxTranslator:FormatByKey(
                        "InGame.PlayerDropDown.OtherPlayerFriendLimit",
                        {RBX_NAME = a1.Name}
                    )
                    SendNotificationInfo:Fire({
                        Duration = 5,
                        Title = if not a2 then "Cannot send friend request" else "Cannot accept friend request",
                        Text = v1,
                    })
                end
            end
        end)()
    end
end