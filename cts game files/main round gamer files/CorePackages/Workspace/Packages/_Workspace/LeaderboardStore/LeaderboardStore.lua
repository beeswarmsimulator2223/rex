-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.LeaderboardStore.LeaderboardStore
-- Decompile time: 0.61 ms

require(script.LeaderboardStoreTypes)
return {
    ["jest.config"] = script["jest.config"],
    SpecialNeutralTeamName = "Neutral",
    createLeaderboardStore = require(script.createLeaderboardStore),
    dev = {createMockLeaderboardStore = require(script.dev.createMockLeaderboardStore)},
}