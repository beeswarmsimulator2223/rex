-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Achievements.Achievements.AchievementDataRefresher.VoteCountRefresher
-- Decompile time: 9.58 ms

local Achievements = script:FindFirstAncestor("Achievements")
local Parent = Achievements.Parent

require(Parent.Signal)

local Logger = require(Achievements.Logger)
local GetUserVoteCount = require(Achievements.Requests.GetUserVoteCount)
local Promise = require(Parent.Promise)

require(Parent.LuauPolyfill)

local Dash = require(Parent.Dash)

return {
    init = function(a1, a2, a3, a4, a5) -- Line: 36
        a1.fireVoteCountChanged = a2
        a1.store = a3
        a1.requestImpl = a4
        a1.platformCloudStorageService = a5
    end,
    start = function(a1) -- Line: 48; upvalues: Logger (val)
        a1.storeChangedConnection = a1.store.changed:connect(function(a1_2, a2)
            -- Line: 49
            -- upvalues: a1 (val), Logger (upval)
            local LocalUserGameVoteCounter = a2.LocalUserGameVoteCounter
            local LocalUserGameVoteCounter_2 = a1_2.LocalUserGameVoteCounter

            if LocalUserGameVoteCounter ~= LocalUserGameVoteCounter_2
                and 0 < LocalUserGameVoteCounter_2.voteCountSinceAppStart then
                (a1:_checkPollster(LocalUserGameVoteCounter_2.lastUniverseId)):catch(function(a1)
                    -- Line: 57
                    -- upvalues: Logger (upval)
                    Logger:warning(a1)
                end)
            end
        end)
    end,
    _checkPollster = function(self, a2) -- Line: 64; upvalues: Promise (val), Dash (val), GetUserVoteCount (val), Logger (val)
        if self.platformCloudStorageService and self.platformCloudStorageService:IsUserDataAvailable() then
            return Promise.new(function() -- Line: 66; upvalues: self (val), Dash (upval), a2 (val)
                local data = self.platformCloudStorageService:GetUserDataAsync("UniversesVoted").data
                    or {}

                if #data < 5 and not Dash.includes(data, a2) then
                    table.insert(data, a2)

                    self.platformCloudStorageService:SetUserDataAsync(
                        "UniversesVoted",
                        {data = data}
                    )
                end

                self.fireVoteCountChanged(#data)
            end)
        end

        return (GetUserVoteCount(self.requestImpl)):andThen(function(a1)
            -- Line: 75
            -- upvalues: Logger (upval), self (val)
            if a1.responseBody == nil then
                Logger:warning("Response has no body.")
                return
            end

            local voteCount = a1.responseBody.voteCount

            if voteCount == nil then
                Logger:warning("Response has no voteCount field.")
                return
            end

            self.fireVoteCountChanged(voteCount)
        end)
    end,
    stop = function(a1) -- Line: 93
        if a1.storeChangedConnection then
            a1.storeChangedConnection:disconnect()

            a1.storeChangedConnection = nil
        end
    end,
}