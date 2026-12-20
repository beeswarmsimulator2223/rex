-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Achievements.Achievements
-- Decompile time: 3.55 ms

return {
    InAppAchievementManager = require(script.InAppAchievementManager),
    InExpAchievementManager = require(script.InExpAchievementManager),
    Reducers = {LocalUserGameVoteCounter = require(script.Reducers.LocalUserGameVoteCounter)},
    Requests = {
        GetUserRecentExperiences = require(script.Requests.GetUserRecentExperiences),
        GetUserVoteCount = require(script.Requests.GetUserVoteCount),
        GetXboxLoginConsecutiveDays = require(script.Requests.GetXboxLoginConsecutiveDays),
    },
    ["jest.config"] = script["jest.config"],
}