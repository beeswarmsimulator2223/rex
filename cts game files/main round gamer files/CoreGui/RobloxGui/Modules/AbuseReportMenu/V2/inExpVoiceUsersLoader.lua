-- Script path: game:GetService("CoreGui").RobloxGui.Modules.AbuseReportMenu.V2.inExpVoiceUsersLoader
-- Decompile time: 2.11 ms

local CorePackages = game:GetService("CorePackages")
local CoreGui = game:GetService("CoreGui")
local Players = game:GetService("Players")
local Foundation = require(CorePackages.Packages.Foundation)
local RobloxGui = CoreGui.RobloxGui
local AccessoryType = Foundation.Enums.AccessoryType
local Promise = require(CorePackages.Packages.Promise)
local default = require(RobloxGui.Modules.VoiceChat.VoiceChatServiceManager).default

return {
    type = "listItem",
    fetch = function(a1) -- Line: 15; upvalues: default (val), Promise (val), Players (val), AccessoryType (val)
        local player, v1
        local success, err = pcall(function() -- Line: 16; upvalues: default (upval)
            return default:getRecentUsersInteractionData()
        end)

        if not success then
            return Promise.reject("Failed to fetch voice users")
        end

        if not err then
            return Promise.resolve({})
        end

        local LocalPlayer = Players.LocalPlayer
        local v2 = {}

        for k, v in pairs(err) do
            player = v.player
            v1 = if not LocalPlayer then false else player.UserId == LocalPlayer.UserId

            if player and not v1 then
                table.insert(
                    v2,
                    {
                        leading = {type = AccessoryType.Avatar, userId = player.UserId},
                        id = tostring(player.UserId),
                        label = player.DisplayName,
                        description = "@" .. player.Name,
                        meta = {username = player.Name, displayName = player.DisplayName},
                    }
                )
            end
        end

        table.sort(
            v2,
            function(a1, a2) -- Line: 43
                return a1.label < a2.label
            end
        )

        return Promise.resolve(v2)
    end,
}