-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ToastNotification.ToastNotification.Hooks.useTimeRemainingMap
-- Decompile time: 6.92 ms

local Parent = script.Parent.Parent
local dependencies = require(Parent.dependencies)
local utils = Parent.utils

require(Parent.type)

local toastNotificationHelper = require(utils.toastNotificationHelper)
local getNearestWholeNumber = toastNotificationHelper.getNearestWholeNumber
local calculateTimeRemaining = toastNotificationHelper.calculateTimeRemaining
local LuauPolyfill = dependencies.LuauPolyfill
local React = dependencies.React
local clearInterval = LuauPolyfill.clearInterval
local setInterval = LuauPolyfill.setInterval

return function(a1, a2)
    -- Line: 26
    -- upvalues: React (val), getNearestWholeNumber (val), calculateTimeRemaining (val), setInterval (val)
    -- upvalues: clearInterval (val)
    -- types: a1: table
    local u50, v1
    _, u50 = React.useState(0)
    local v2 = {}
    local u41 = true
    local v3 = a2

    for k, v in pairs(a1) do
        v1 = getNearestWholeNumber(calculateTimeRemaining(v, v3.notificationReceivedTimestampMs, v3.displayTimestampMs) / 1000)

        if v1 > 0 then
            u41 = false
        end

        v2[k] = (math.max(0, v1))
    end

    local v4 = {u41, u50}
    React.useEffect(
        function() -- Line: 43; upvalues: u41 (ref), setInterval (upval), u50 (val), clearInterval (upval)
            local u6 = nil

            if not u41 then
                u6 = setInterval(
                    function() -- Line: 46; upvalues: u50 (upval)
                        u50(os.clock())
                    end,
                    100
                )
            end

            return function() -- Line: 51; upvalues: u6 (ref), clearInterval (upval)
                if u6 then
                    clearInterval(u6)
                end
            end
        end,
        v4
    )

    return v2
end