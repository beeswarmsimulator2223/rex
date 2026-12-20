-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Achievements.Achievements.Achievement.Achievement
-- Decompile time: 10.22 ms

local Parent = script:FindFirstAncestor("Achievements").Parent
local LoggingProtocol = require(Parent.LoggingProtocol)

require(Parent.Signal)

local AchievementRules = require(script.Parent.AchievementRules)
local AchievementConstants = require(script.Parent.AchievementConstants)
local AchievementTelemetry = require(script.Parent.AchievementTelemetry)
local u27 = {NAMES = AchievementConstants.ACHIEVEMENT_NAMES}

function u27:_init(a2, a3, a4) -- Line: 28; upvalues: AchievementRules (val)
    self.achievementService = a4
    self.achievementName = a2
    self.achievementRule = AchievementRules[a2]
    self.achievementAwardedCallbacks = {}
    self.hasAchieved = nil

    assert(self.achievementRule, "Achievement rule not found for " .. (tostring(a2)))

    if self.achievementService:IsAvailable() then
        pcall(function() -- Line: 37; upvalues: self (val), a2 (val)
            self.hasAchieved = self.achievementService:HasAchieved(a2)
        end)

        if self.hasAchieved == false then
            self.achievementDataSubscription = a3:subscribe(function(a1) -- Line: 42; upvalues: self (val)
                if self.achievementRule(a1) then
                    self:grantAchievement(self.achievementName)
                end
            end)
        end
    end
end

function u27:grantAchievement(a2) -- Line: 51; upvalues: LoggingProtocol (val), AchievementTelemetry (val)
    if self.hasAchieved == false then
        local err
        _, err = pcall(function() -- Line: 53; upvalues: self (val), a2 (val)
            return self.achievementService:GrantAchievement(a2)
        end)

        LoggingProtocol.default:logRobloxTelemetryEvent(
            AchievementTelemetry,
            nil,
            {achievementName = a2, grantedState = tostring(err)}
        )

        if err == true then
            self.hasAchieved = true
            self.achievementDataSubscription:unsubscribe()

            for i, j in self.achievementAwardedCallbacks do
                j(a2)
            end
        end
    end
end

function u27:registerOnAchievementAwardedListener(a2) -- Line: 72; types: self: table, a2: function
    self.achievementAwardedCallbacks[a2] = a2
    return {
        unsubscribe = function() -- Line: 77; upvalues: self (val), a2 (val)
            self.achievementAwardedCallbacks[a2] = nil
        end,
    }
end

function u27.new(a1, a2, a3) -- Line: 83; upvalues: u27 (val)
    local v1 = {}
    local v2 = {__index = u27}

    setmetatable(v1, v2)
    v1:_init(a1, a2, a3)

    return v1
end

function u27.newWithRefresher(a1, a2, a3, a4) -- Line: 94; upvalues: u27 (val); types: a3: table
    local v1 = u27.new(a1, a2, a4)

    if v1.hasAchieved == false then
        a3:start()

        v1:registerOnAchievementAwardedListener(function() -- Line: 104; upvalues: a3 (val)
            a3:stop()
        end)
    end

    return v1
end

return u27