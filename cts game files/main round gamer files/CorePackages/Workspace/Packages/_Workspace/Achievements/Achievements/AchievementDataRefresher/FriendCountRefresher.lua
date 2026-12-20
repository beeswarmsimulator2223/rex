-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Achievements.Achievements.AchievementDataRefresher.FriendCountRefresher
-- Decompile time: 17.27 ms

local Achievements = script:FindFirstAncestor("Achievements")
local Parent = Achievements.Parent
local Logger = require(Achievements.Logger)

require(Parent.Signal)

return {
    init = function(a1, a2, a3) -- Line: 25; types: a1: table, a3: userdata
        a1.fireFriendCountChanged = a2
        a1.playersService = a3
        a1.friendIds = {}
        a1.friendCount = 0
    end,
    start = function(a1) -- Line: 32
        a1.friendIds = a1:_getFriendIds()

        for k, v in pairs(a1.playersService:GetPlayers()) do
            a1:_onPlayerAdded(v)
        end

        a1.playerAdded = a1.playersService.PlayerAdded:Connect(function(a1_2) -- Line: 37; upvalues: a1 (val)
            a1:_onPlayerAdded(a1_2)
        end)
        a1.playerRemoving = a1.playersService.PlayerRemoving:Connect(function(a1_2) -- Line: 40; upvalues: a1 (val)
            a1:_onPlayerRemoving(a1_2)
        end)
    end,
    _getFriendIds = function(a1) -- Line: 45; upvalues: Logger (val)
        local function iterPageItems(a1) -- Line: 46
            return coroutine.wrap(function() -- Line: 47; upvalues: a1 (val)
                local v1 = 1

                while true do
                    for i, v in ipairs(a1:GetCurrentPage()) do
                        coroutine.yield(v, v1)
                    end

                    if a1.IsFinished then
                        break
                    end

                    a1:AdvanceToNextPageAsync()

                    v1 = v1 + 1
                end
            end)
        end

        local success, err = pcall(function() -- Line: 62; upvalues: a1 (val)
            local v1 = {}

            if a1.playersService.LocalPlayer then
                local FriendsAsync = a1.playersService:GetFriendsAsync(a1.playersService.LocalPlayer.UserId)
                local v2, v3, v4 = coroutine.wrap(function() -- Line: 47; upvalues: FriendsAsync (val)
                    local v1 = 1

                    while true do
                        for i, v in ipairs(FriendsAsync:GetCurrentPage()) do
                            coroutine.yield(v, v1)
                        end

                        if FriendsAsync.IsFinished then
                            break
                        end

                        FriendsAsync:AdvanceToNextPageAsync()

                        v1 = v1 + 1
                    end
                end)

                for i, j in v2, v3, v4 do
                    v1[i.Id] = true
                end
            end

            return v1
        end)

        if not success then
            Logger:warning(err)
        end

        return success and err or {}
    end,
    _onPlayerAdded = function(self, a2) -- Line: 80; types: self: table, a2: userdata
        if self.friendIds[a2.UserId] then
            self.friendCount = self.friendCount + 1
            self.fireFriendCountChanged(self.friendCount)
        end
    end,
    _onPlayerRemoving = function(self, a2) -- Line: 87; types: self: table, a2: userdata
        if self.friendIds[a2.UserId] then
            self.friendCount = self.friendCount - 1
            self.fireFriendCountChanged(self.friendCount)
        end
    end,
    stop = function(a1) -- Line: 94
        if a1.playerAdded then
            a1.playerAdded:Disconnect()

            a1.playerAdded = nil
        end

        if a1.playerRemoving then
            a1.playerRemoving:Disconnect()

            a1.playerRemoving = nil
        end

        a1.friendIds = {}
        a1.friendCount = 0
    end,
}