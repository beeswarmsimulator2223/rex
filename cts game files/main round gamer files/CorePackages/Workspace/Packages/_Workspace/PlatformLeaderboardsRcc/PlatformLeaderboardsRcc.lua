-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PlatformLeaderboardsRcc.PlatformLeaderboardsRcc
-- Decompile time: 1.20 ms

local PlatformLeaderboardTypes = require(script.PlatformLeaderboardTypes)
local Parent = script.Parent
local FFlagPlatformLeaderboardRccEnabled = require(Parent.SharedFlags).FFlagPlatformLeaderboardRccEnabled
local PlatformLeaderboardFetcher = if not FFlagPlatformLeaderboardRccEnabled then
    nil
else
    require(script.PlatformLeaderboardFetcher)
local PlatformLeaderboardConfigService = if not FFlagPlatformLeaderboardRccEnabled then
    nil
else
    require(script.PlatformLeaderboardConfigService)
local PlatformLeaderboardCache = if not FFlagPlatformLeaderboardRccEnabled then
    nil
else
    require(script.PlatformLeaderboardCache)
local PlatformLeaderboardController = if not FFlagPlatformLeaderboardRccEnabled then
    nil
else
    require(script.PlatformLeaderboardController)

return {
    ["jest.config"] = script["jest.config"],
    PlatformLeaderboardTypes = PlatformLeaderboardTypes,
    PlatformLeaderboardFetcher = PlatformLeaderboardFetcher,
    PlatformLeaderboardConfigService = PlatformLeaderboardConfigService,
    PlatformLeaderboardCache = PlatformLeaderboardCache,
    PlatformLeaderboardController = PlatformLeaderboardController,
}