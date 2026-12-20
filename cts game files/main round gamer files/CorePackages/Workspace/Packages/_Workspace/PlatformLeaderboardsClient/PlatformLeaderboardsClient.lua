-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PlatformLeaderboardsClient.PlatformLeaderboardsClient
-- Decompile time: 0.97 ms

local PlatformLeaderboardClientStore = if not game:DefineFastFlag("PlatformLeaderboardEnabled", false) then
    nil
else
    require(script.PlatformLeaderboardClientStore)
local u11 = nil

return {
    ["jest.config"] = script["jest.config"],
    PlatformLeaderboardClientStore = PlatformLeaderboardClientStore,
    getPlatformLeaderboardClientStore = function() -- Line: 11; upvalues: u11 (ref), PlatformLeaderboardClientStore (val)
        if u11 == nil and PlatformLeaderboardClientStore ~= nil then
            u11 = PlatformLeaderboardClientStore.new()
        end

        return u11
    end,
    reset = function() -- Line: 18; upvalues: u11 (ref)
        if u11 ~= nil then
            u11:destroy()

            u11 = nil
        end
    end,
}