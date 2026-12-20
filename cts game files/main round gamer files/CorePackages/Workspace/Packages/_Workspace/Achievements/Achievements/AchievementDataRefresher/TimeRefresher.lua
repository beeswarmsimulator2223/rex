-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Achievements.Achievements.AchievementDataRefresher.TimeRefresher
-- Decompile time: 11.22 ms

local Achievements = script:FindFirstAncestor("Achievements")
local Parent = Achievements.Parent
local LuauPolyfill = require(Parent.LuauPolyfill)
local clearInterval = LuauPolyfill.clearInterval
local setInterval = LuauPolyfill.setInterval
local Logger = require(Achievements.Logger)

require(Parent.Signal)

return {
    init = function(a1, a2, a3) -- Line: 25; types: a1: table, a3: number
        a1.fireDataChanged = a2
        a1.intervalInSec = a3
    end,
    start = function(a1) -- Line: 30; upvalues: setInterval (val)
        a1.timerId = setInterval(a1.check, a1.intervalInSec * 1000, a1)
        a1.startTime = os.time()
    end,
    check = function(a1) -- Line: 35; upvalues: Logger (val)
        if a1.startTime then
            a1.fireDataChanged(os.time() - a1.startTime)
            return
        end

        Logger:error("No recorded start time")
    end,
    stop = function(a1) -- Line: 44; upvalues: clearInterval (val)
        if a1.timerId then
            clearInterval(a1.timerId)

            a1.startTime = nil
        end
    end,
}