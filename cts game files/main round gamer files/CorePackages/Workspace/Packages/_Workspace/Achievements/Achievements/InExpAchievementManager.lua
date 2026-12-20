-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Achievements.Achievements.InExpAchievementManager
-- Decompile time: 7.35 ms

local Achievements = script:FindFirstAncestor("Achievements")
local Parent = Achievements.Parent
local Signal = require(Parent.Signal)
local Achievement = require(Achievements.Achievement.Achievement)
local Logger = require(Achievements.Logger)
local HttpRequest = require(Parent.HttpRequest)
local GetUserRecentExperiences = require(Achievements.Requests.GetUserRecentExperiences)
local Dash = require(Parent.Dash)
local TimeRefresher = require(Achievements.AchievementDataRefresher.TimeRefresher)
local FriendCountRefresher = require(Achievements.AchievementDataRefresher.FriendCountRefresher)
local FFlagLuaAppDefaultHttpRetry = (require(Parent.SharedFlags)).FFlagLuaAppDefaultHttpRetry
local FFlagInExpAchievementsIsolateStartUpErrors = require(Achievements.Flags.FFlagInExpAchievementsIsolateStartUpErrors)
local u55 = HttpRequest.config({
    requestFunction = function(a1, a2, a3) -- Line: 21; upvalues: HttpRequest (val)
        return HttpRequest.requestFunctions.HttpRbxApi(a1, a2, a3)
    end,
    maxRetryCount = if not FFlagLuaAppDefaultHttpRetry then
        nil
    else
        game:DefineFastInt("InExpAchievementManagerHttpRetryCount", 4),
})
local u56 = nil

pcall(function() -- Line: 31; upvalues: u56 (ref)
    u56 = game:GetService("PlatformFriendsService")
end)

local u60 = nil
pcall(function() -- Line: 36; upvalues: u60 (ref)
    u60 = game:GetService("PlatformCloudStorageService")
end)

local u64 = nil
pcall(function() -- Line: 41; upvalues: u64 (ref)
    u64 = game:GetService("AchievementService")
end)

local Players = game:GetService("Players")
local u73 = nil

pcall(function() -- Line: 49; upvalues: u73 (ref)
    u73 = game:GetService("PlatformService")
end)

local u77 = {}

function u77.startUp(a1)
    -- Line: 58
    -- upvalues: Signal (val), TimeRefresher (val), FriendCountRefresher (val), Achievement (val)
    -- upvalues: FFlagInExpAchievementsIsolateStartUpErrors (val), Logger (val)
    local v1, v2 = Signal.createReadableSignal(0)
    local v3, v4 = Signal.createReadableSignal(0)
    local v5, v6 = Signal.createReadableSignal(0)
    local v7, v8 = Signal.createReadableSignal(0)

    TimeRefresher:init(v2, 3600)
    FriendCountRefresher:init(v8, a1.playersService)

    a1.achievementMarathon = Achievement.newWithRefresher(Achievement.NAMES.ACHIEVEMENT_MARATHON, v1, TimeRefresher, a1.achievementService)
    a1.achievementFoursCompany = Achievement.newWithRefresher(Achievement.NAMES.ACHIEVEMENT_FOURS_COMPANY, v7, FriendCountRefresher, a1.achievementService)
    a1.achievementScout = Achievement.new(Achievement.NAMES.ACHIEVEMENT_SCOUT, v3, a1.achievementService)
    a1.achievementExplorer = Achievement.new(Achievement.NAMES.ACHIEVEMENT_EXPLORER, v3, a1.achievementService)
    a1.achievementTrailblazer = Achievement.new(Achievement.NAMES.ACHIEVEMENT_TRAILBLAZER, v3, a1.achievementService)
    a1.achievementStrengthInNumbers = Achievement.new(Achievement.NAMES.ACHIEVEMENT_STRENGTH_IN_NUMBERS, v5, a1.achievementService)

    if not FFlagInExpAchievementsIsolateStartUpErrors then
        a1:_checkStrengthInNumbers(v6)
        a1:_checkJoinExperienceAchievements(v4)

        return
    end

    local success, err = pcall(a1._checkStrengthInNumbers, a1, v6)

    if not success then
        Logger:warning("Failed to check Strength In Numbers achievement: " .. (tostring(err)))
    end

    local success_2, err_2 = pcall(a1._checkJoinExperienceAchievements, a1, v4)

    if success_2 then
        return
    end

    Logger:warning("Failed to check join experience achievements: " .. (tostring(err_2)))
end

function u77:_checkJoinExperienceAchievements(a2)
    -- Line: 117
    -- upvalues: Dash (val), GetUserRecentExperiences (val), Logger (val)
    if self.achievementScout.hasAchieved ~= false
        and self.achievementExplorer.hasAchieved ~= false
        and self.achievementTrailblazer.hasAchieved ~= false then
        return
    end

    if self.platformCloudStorageService and self.platformCloudStorageService:IsUserDataAvailable() then
        local data = self.platformCloudStorageService:GetUserDataAsync("ExperiencesPlayed").data or {}

        if #data < 15 and not Dash.includes(data, game.GameId) then
            table.insert(data, game.GameId)

            self.platformCloudStorageService:SetUserDataAsync(
                "ExperiencesPlayed",
                {data = data}
            )
        end

        a2(#data)

        return
    end

    ;((GetUserRecentExperiences(self.requestImpl)):andThen(function(a1) -- Line: 135; upvalues: a2 (val)
        a2(a1)
    end)):catch(function(a1) -- Line: 137; upvalues: Logger (upval)
        Logger:warning(a1)
    end)
end

function u77:_checkStrengthInNumbers(a2) -- Line: 144
    if self.achievementStrengthInNumbers.hasAchieved == false then
        local LocalPlayer = self.playersService.LocalPlayer

        if LocalPlayer
            and LocalPlayer.FollowUserId ~= 0
            and LocalPlayer:IsFriendsWithAsync(LocalPlayer.FollowUserId)
            and self.playersService:GetPlayerByUserId(LocalPlayer.FollowUserId) then
            a2(0)
        end
    end
end

function u77.new(a1, a2, a3, a4, a5, a6)
    -- Line: 159
    -- upvalues: u55 (val), u56 (ref), u60 (ref), u64 (ref), Players (val), u73 (ref), u77 (val)
    return (setmetatable(
        {
            requestImpl = if not a1 then u55 else a1,
            platformFriendsService = a2 or u56,
            platformCloudStorageService = a3 or u60,
            achievementService = if not a4 then u64 else a4,
            playersService = if not a5 then Players else a5,
            platformService = if not a6 then u73 else a6,
        },
        {__index = u77}
    ))
end

return u77