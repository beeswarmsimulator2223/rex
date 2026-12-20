-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ServerDrivenUi.ServerDrivenUi.DataStore.SduiInGameFriendsData
-- Decompile time: 2.19 ms

local Parent = (script:FindFirstAncestor("ServerDrivenUi")).Parent
local Signals = require(Parent.Signals)
local u9 = nil

return {
    getInGameFriendsByGame = function(a1) -- Line: 7; upvalues: u9 (ref), Signals (val)
        if u9 == nil then
            u9 = Signals.createSignal({})
        end

        return u9(a1)
    end,
    setInGameFriendsByGameSignal = function(a1) -- Line: 14; upvalues: u9 (ref)
        u9 = a1
    end,
}