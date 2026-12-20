-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceUIKit.AvatarExperienceUIKit.Utils.useRemainingTime
-- Decompile time: 2.38 ms

local Parent = (script:FindFirstAncestor("AvatarExperienceUIKit")).Parent
local React = require(Parent.React)
local getRemainingTime = require(script.Parent.getRemainingTime)
local u14 = {days = 86400, hours = 3600, minutes = 60, seconds = 1}

local function getNextTickInterval(a1) -- Line: 56; upvalues: u14 (val)
    return (math.max(a1.secondsRemaining - a1.value * u14[a1.unit] + 1, 0.05))
end

return function(a1) -- Line: 62; upvalues: React (val), getRemainingTime (val), u14 (val); types: a1: string?
    local v1, u5 = React.useState(function() -- Line: 63; upvalues: getRemainingTime (upval), a1 (val)
        return getRemainingTime(a1)
    end)
    local v2 = {a1}

    React.useEffect(
        function() -- Line: 67; upvalues: a1 (val), u5 (val), getRemainingTime (upval), u14 (upval)
            local tick

            if not a1 then
                u5(nil)
                return
            end

            local u4 = false
            local u31 = nil

            function tick()
                -- Line: 76
                -- upvalues: u4 (ref), getRemainingTime (upval), a1 (upval), u5 (upval), u31 (ref), u14 (upval)
                -- upvalues: tick (val)
                if u4 then
                    return
                end

                local v1 = getRemainingTime(a1)
                u5(v1)

                if v1 and not (v1.value < 0) then
                    u31 = task.delay(math.max(v1.secondsRemaining - v1.value * u14[v1.unit] + 1, 0.05), tick)
                end
            end

            if not u4 then
                local v1 = getRemainingTime(a1)
                u5(v1)

                if v1 and not (v1.value < 0) then
                    u31 = task.delay(math.max(v1.secondsRemaining - v1.value * u14[v1.unit] + 1, 0.05), tick)
                end
            end

            return function() -- Line: 91; upvalues: u4 (ref), u31 (ref)
                u4 = true

                if u31 then
                    task.cancel(u31)

                    u31 = nil
                end
            end
        end,
        v2
    )

    return v1
end