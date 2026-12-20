-- Script path: game:GetService("CoreGui").RobloxGui.Modules.DevConsole.Util.convertTimeStamp
-- Decompile time: 1.00 ms

local u5 = game:DefineFastFlag("DevConsoleFixTimestampDST", false)

local function numberWithZero(a1) -- Line: 4
    return (if not (a1 < 10) then "" else "0") .. a1
end

return function(a1) -- Line: 8; upvalues: u5 (val)
    local hour, min, sec

    if not u5 then
        local v1 = math.floor(a1 - os.time() + (tick())) % 86400
        v1 = v1 - (math.floor(v1 / 3600)) * 3600
        sec = v1 - (math.floor(v1 / 60)) * 60
    else
        local v2 = os.date("*t", a1)
        hour = v2.hour
        min = v2.min
        sec = v2.sec
    end

    return string.format("%s:%s:%s", (if not (hour < 10) then "" else "0") .. hour, (if not (min < 10) then "" else "0") .. min, (if not (sec < 10) then "" else "0") .. sec)
end