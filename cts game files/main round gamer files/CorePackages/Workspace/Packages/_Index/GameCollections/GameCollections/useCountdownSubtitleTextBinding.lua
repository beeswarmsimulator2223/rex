-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameCollections.GameCollections.useCountdownSubtitleTextBinding
-- Decompile time: 3.50 ms

local RunService = game:GetService("RunService")
local GameCollections = script:FindFirstAncestor("GameCollections")
local Parent = GameCollections.Parent
local React = require(Parent.React)
local calculateCountdownTime = require(GameCollections.calculateCountdownTime)

local function validateTimeValues(a1) -- Line: 19
    if a1.days < 0 then
        return false
    end

    if not (a1.hours < 0) and not (23 < a1.hours) then
        if not (a1.minutes < 0) and not (59 < a1.minutes) then
            return true
        end

        return false
    end

    return false
end

local function getUpdateFrequency(a1) -- Line: 35; types: a1: number
    if a1 < 15 then
        return 1
    end

    return 15
end

return function(a1, a2, a3)
    -- Line: 46
    -- upvalues: React (val), calculateCountdownTime (val), RunService (val)
    -- types: a1: number?, a2: string?, a3: string?
    local v1, u7 = React.useState("")
    local v2 = {a3, a1, a2}
    local u15 = React.useCallback(
        function() -- Line: 52; upvalues: a3 (val), a1 (val), a2 (val), calculateCountdownTime (upval), u7 (val)
            if a3 ~= nil and a3 ~= "" and a1 ~= nil and a2 ~= nil and a2 ~= "" then
                local v1 = a3
                local v2 = a1 - DateTime.now().UnixTimestamp
                local v3 = calculateCountdownTime(v2)

                if if not (v3.days < 0) then
                    if v3.hours < 0 then
                        false
                    else
                        if not (23 < v3.hours) then
                            if v3.minutes < 0 then false else not (59 < v3.minutes)
                        else
                            false
                else
                    false then
                    v1 = if not (0 < v3.days) then
                        (a2:gsub("{hours}", (tostring(v3.hours)))):gsub("{minutes}", (tostring(v3.minutes)))
                    else
                        a3
                end

                u7(v1)

                return v2
            end

            return 0
        end,
        v2
    )
    local v3 = {u15}

    React.useEffect(
        function() -- Line: 79; upvalues: u15 (val)
            u15()
        end,
        v3
    )

    v3 = {a1, u15}
    React.useEffect(
        function() -- Line: 84; upvalues: a3 (val), a1 (val), a2 (val), RunService (upval), u15 (val)
            local u27 = nil

            if a3 ~= nil and a3 ~= "" and a1 ~= nil and a2 ~= nil and a2 ~= "" then
                local u10 = a1 - DateTime.now().UnixTimestamp

                if u10 > 0 then
                    local u12 = 0
                    local u16 = if not (u10 < 15) then 15 else 1
                    u27 = RunService.Heartbeat:Connect(function()
                        -- Line: 99
                        -- upvalues: u12 (ref), u16 (ref), u10 (ref), u15 (upval), u27 (ref)
                        local v1 = os.clock()

                        if v1 - u12 < u16 then
                            return
                        end

                        u12 = v1
                        u10 = u15()
                        u16 = if not (u10 < 15) then 15 else 1

                        if u10 <= 0 and u27 then
                            u27:Disconnect()

                            u27 = nil
                        end
                    end)
                end
            end

            return function() -- Line: 114; upvalues: u27 (ref)
                if u27 ~= nil then
                    u27:Disconnect()

                    u27 = nil
                end
            end
        end,
        v3
    )

    return v1
end