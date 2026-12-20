-- Script path: game:GetService("CoreGui").RobloxGui.Modules.PlayerList.Thunks.UnblockPlayer
-- Decompile time: 1.57 ms

local CorePackages = game:GetService("CorePackages")
local BlockingUtility = require(CorePackages.Workspace.Packages.BlockingUtility)
local Parent_2 = script.Parent.Parent
local SetPlayerIsBlocked = require(Parent_2.Actions.SetPlayerIsBlocked)

return function(a1) -- Line: 9; upvalues: BlockingUtility (val), SetPlayerIsBlocked (val)
    return function(a1_2) -- Line: 10; upvalues: BlockingUtility (upval), a1 (val), SetPlayerIsBlocked (upval)
        coroutine.wrap(function()
            -- Line: 11
            -- upvalues: BlockingUtility (upval), a1 (upval), a1_2 (val), SetPlayerIsBlocked (upval)
            if BlockingUtility:UnblockPlayerAsync(a1) then
                a1_2:dispatch((SetPlayerIsBlocked(a1, false)))
            end
        end)()
    end
end