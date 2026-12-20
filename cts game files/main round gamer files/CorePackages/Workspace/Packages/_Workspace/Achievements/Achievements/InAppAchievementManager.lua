-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Achievements.Achievements.InAppAchievementManager
-- Decompile time: 11.45 ms

local Achievements = script:FindFirstAncestor("Achievements")
local AvatarEditorService = game:GetService("AvatarEditorService")
local Parent = Achievements.Parent
local Signal = require(Parent.Signal)
local Signals = require(Parent.Signals)
local Achievement = require(Achievements.Achievement.Achievement)
local Logger = require(Achievements.Logger)
local LoginStatus = require(Parent.RobloxAppEnums).LoginStatus
local HttpRequest = require(Parent.HttpRequest)
local FFlagUseSignalsForAuthenticationStatus = require(Parent.SharedFlags).FFlagUseSignalsForAuthenticationStatus
local GetAuthenticationStatusStore = if not FFlagUseSignalsForAuthenticationStatus then
    nil
else
    require(Parent.AuthenticationStatus).GetAuthenticationStatusStore
local GetXboxLoginConsecutiveDays = require(Achievements.Requests.GetXboxLoginConsecutiveDays)
local VoteCountRefresher = require(Achievements.AchievementDataRefresher.VoteCountRefresher)
local FFlagLuaAppDefaultHttpRetry = (require(Parent.SharedFlags)).FFlagLuaAppDefaultHttpRetry
local FFlagGateLoginStreaksByAchievementAvailability = require(Achievements.Flags.FFlagGateLoginStreaksByAchievementAvailability)
local FFlagFixAvatarSaveAchievementListenerRace = require(Achievements.Flags.FFlagFixAvatarSaveAchievementListenerRace)
local EngineFeature = game:GetEngineFeature("AchievementServiceIsAchievementAvailable")
local u81 = HttpRequest.config({
    requestFunction = function(a1, a2, a3) -- Line: 29; upvalues: HttpRequest (val)
        return HttpRequest.requestFunctions.HttpRbxApi(a1, a2, a3)
    end,
    maxRetryCount = if not FFlagLuaAppDefaultHttpRetry then
        nil
    else
        game:DefineFastInt("InAppAchievementManagerHttpRetryCount", 4),
})
local u82 = nil

pcall(function() -- Line: 38; upvalues: u82 (ref)
    u82 = game:GetService("PlatformCloudStorageService")
end)

local u86 = nil
pcall(function() -- Line: 45; upvalues: u86 (ref)
    u86 = game:GetService("AchievementService")
end)

local u90 = {}

function u90.startUp(a1) -- Line: 51
    task.spawn(function() -- Line: 52; upvalues: a1 (val)
        a1:initAchievements()
    end)
end

function u90:initAchievements() -- Line: 57; upvalues: Signal (val), VoteCountRefresher (val), Achievement (val)
    local v1, v2 = Signal.createReadableSignal(0)
    local v3, v4 = Signal.createReadableSignal(0)
    local v5, v6 = Signal.createReadableSignal(false)

    VoteCountRefresher:init(v2, self.store, self.requestImpl, self.platformCloudStorageService)

    self.achievementPollster = Achievement.newWithRefresher(Achievement.NAMES.ACHIEVEMENT_POLLSTER, v1, VoteCountRefresher, self.achievementService)
    self.achievement3DayRoll = Achievement.new(Achievement.NAMES.ACHIEVEMENT_3_DAY_ROLL, v3, self.achievementService)
    self.achievement10DayRoll = Achievement.new(Achievement.NAMES.ACHIEVEMENT_10_DAY_ROLL, v3, self.achievementService)
    self.achievement20DayRoll = Achievement.new(Achievement.NAMES.ACHIEVEMENT_20_DAY_ROLL, v3, self.achievementService)
    self.achievementOneNameManyFaces = Achievement.new(Achievement.NAMES.ACHIEVEMENT_ONE_NAME_MANY_FACES, v5, self.achievementService)

    self:setupAchievements(v4, v6)
end

function u90:hasPendingLoginStreakAchievement() -- Line: 89
    for i, j in {
        self.achievement3DayRoll,
        self.achievement10DayRoll,
        self.achievement20DayRoll,
    } do
        if j.hasAchieved == false
            and self.achievementService:IsAchievementAvailable(j.achievementName) then
            return true
        end
    end

    return false
end

function u90:setupAchievements(a2, a3)
    -- Line: 107
    -- upvalues: FFlagGateLoginStreaksByAchievementAvailability (val), EngineFeature (val)
    -- upvalues: GetXboxLoginConsecutiveDays (val), Logger (val), FFlagFixAvatarSaveAchievementListenerRace (val)
    local v1

    if not FFlagGateLoginStreaksByAchievementAvailability or not EngineFeature then
        local v2 = true

        if self.achievement3DayRoll.hasAchieved ~= false then
            v2 = true

            if self.achievement10DayRoll.hasAchieved ~= false then
                v2 = self.achievement20DayRoll.hasAchieved == false
            end
        end

        v1 = v2
    else
        v1 = self:hasPendingLoginStreakAchievement()
    end

    if v1 then
        ((GetXboxLoginConsecutiveDays(self.requestImpl)):andThen(function(a1)
            -- Line: 118
            -- upvalues: Logger (upval), a2 (val)
            if a1.responseBody == nil then
                Logger:warning("Response body is empty.")
                return
            end

            local count = a1.responseBody.count

            if count == nil then
                Logger:warning("Day count is missing.")
                return
            end

            a2(count)
        end)):catch(function(a1) -- Line: 131; upvalues: Logger (upval)
            Logger:warning(a1)
        end)
    end

    if FFlagFixAvatarSaveAchievementListenerRace and self.saveAvatarCompletedConnection then
        self.saveAvatarCompletedConnection:Disconnect()

        self.saveAvatarCompletedConnection = nil
    end

    if self.achievementOneNameManyFaces.hasAchieved == false then
        if FFlagFixAvatarSaveAchievementListenerRace then
            local u52 = nil
            u52 = self.avatarEditorService.PromptSaveAvatarCompleted:Connect(function(a1)
                -- Line: 145
                -- upvalues: u52 (ref), self (val), a3 (val)
                if a1 == Enum.AvatarPromptResult.Success and u52.Connected then
                    u52:Disconnect()

                    if self.saveAvatarCompletedConnection == u52 then
                        self.saveAvatarCompletedConnection = nil
                    end

                    a3(true)
                end
            end)
            self.saveAvatarCompletedConnection = u52

            return
        end

        self.saveAvatarCompletedConnection = self.avatarEditorService.PromptSaveAvatarCompleted:Connect(function(a1)
            -- Line: 159
            -- upvalues: a3 (val), self (val)
            if a1 == Enum.AvatarPromptResult.Success then
                a3(true)
                self.saveAvatarCompletedConnection:Disconnect()

                self.saveAvatarCompletedConnection = nil
            end
        end)
    end
end

function u90:shutDown() -- Line: 171; upvalues: VoteCountRefresher (val)
    self.achievementPollster = nil
    self.achievement3DayRoll = nil
    self.achievement10DayRoll = nil
    self.achievement20DayRoll = nil

    VoteCountRefresher:stop()

    if self.saveAvatarCompletedConnection and self.saveAvatarCompletedConnection.Connected then
        self.saveAvatarCompletedConnection:Disconnect()

        self.saveAvatarCompletedConnection = nil
    end
end

function u90.new(a1, a2, a3, a4, a5)
    -- Line: 184
    -- upvalues: u81 (val), AvatarEditorService (val), u82 (ref), u86 (ref), u90 (val)
    -- upvalues: FFlagUseSignalsForAuthenticationStatus (val), Signals (val), GetAuthenticationStatusStore (val)
    -- upvalues: LoginStatus (val)
    local v1 = {
        store = a1,
        requestImpl = if not a2 then u81 else a2,
        avatarEditorService = if not a3 then AvatarEditorService else a3,
        platformCloudStorageService = a4 or u82,
        achievementService = if not a5 then u86 else a5,
    }
    local v2 = {__index = u90}
    local u31 = setmetatable(v1, v2)

    if not FFlagUseSignalsForAuthenticationStatus then
        a1.changed:connect(function(a1, a2) -- Line: 219; upvalues: LoginStatus (upval), u31 (val)
            local status = if not a1.AuthenticationStatus then
                LoginStatus.UNKNOWN
            else
                a1.AuthenticationStatus.status
            local status_2 = if not a2.AuthenticationStatus then
                LoginStatus.UNKNOWN
            else
                a2.AuthenticationStatus.status

            if status ~= status_2 then
                if status == LoginStatus.LOGGED_IN then
                    u31:startUp()
                    return
                end

                if status == LoginStatus.LOGGED_OUT then
                    u31:shutDown()
                end
            end
        end)
        return u31
    end

    u31._authStatusInitialized = false
    u31._lastAuthStatus = nil
    u31._disposeAuthStatus = Signals.createEffect(function(a1)
        -- Line: 202
        -- upvalues: GetAuthenticationStatusStore (upval), u31 (val), LoginStatus (upval)
        local v1 = GetAuthenticationStatusStore(false).getStatus(a1)

        if not u31._authStatusInitialized then
            u31._authStatusInitialized = true
            u31._lastAuthStatus = v1

            return
        end

        if v1 ~= u31._lastAuthStatus then
            u31._lastAuthStatus = v1

            if v1 == LoginStatus.LOGGED_IN then
                u31:startUp()
                return
            end

            if v1 == LoginStatus.LOGGED_OUT then
                u31:shutDown()
            end
        end
    end)

    return u31
end

return u90