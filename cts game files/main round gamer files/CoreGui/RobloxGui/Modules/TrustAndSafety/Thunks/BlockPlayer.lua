-- Script path: game:GetService("CoreGui").RobloxGui.Modules.TrustAndSafety.Thunks.BlockPlayer
-- Decompile time: 1.69 ms

local CorePackages = game:GetService("CorePackages")
local BlockingUtility = require(CorePackages.Workspace.Packages.BlockingUtility)
local Parent_2 = script.Parent.Parent
local ShowToast = require(Parent_2.Actions.ShowToast)

return function(a1, a2, a3) -- Line: 7; upvalues: BlockingUtility (val), ShowToast (val)
    return function(a1_2)
        -- Line: 8
        -- upvalues: BlockingUtility (upval), a1 (val), ShowToast (upval), a2 (val), a3 (val)
        coroutine.wrap(function()
            -- Line: 9
            -- upvalues: BlockingUtility (upval), a1 (upval), a1_2 (val), ShowToast (upval), a2 (upval), a3 (upval)
            if BlockingUtility:BlockPlayerAsync(a1) then
                a1_2:dispatch((ShowToast(a2, a3)))
            end
        end)()
    end
end