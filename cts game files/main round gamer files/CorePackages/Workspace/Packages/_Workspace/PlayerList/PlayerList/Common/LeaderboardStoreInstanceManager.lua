-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PlayerList.PlayerList.Common.LeaderboardStoreInstanceManager
-- Decompile time: 3.06 ms

local Parent = script.Parent.Parent.Parent
local Signals = require(Parent.Signals)
local u11 = (require(Parent.LeaderboardStore)).createLeaderboardStore()
local v1, v2 = Signals.createSignal(nil)
local u18 = v1
local u19 = v2

return {
    createLeaderboardStoreInstance = function() -- Line: 13; upvalues: u19 (ref), u11 (val)
        u19(u11())
    end,
    getLeaderboardStoreInstance = u18,
    cleanUpInstance = function() -- Line: 17; upvalues: u18 (ref), u19 (ref)
        local v1 = u18(false)

        if v1 ~= nil then
            v1.cleanUp()
            u19(nil)
        end
    end,
}