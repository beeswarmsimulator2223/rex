-- Script path: game:GetService("CorePackages").Packages._Index.SignalsExperimental.SignalsExperimental.createProxy
-- Decompile time: 6.22 ms

local Parent = script.Parent.Parent
local Signals = require(Parent.Signals)
local createSignal = Signals.createSignal
local createComputed = Signals.createComputed
local batch = (require(Parent.SignalsScheduler)).batch

local function createWrappedSignal(a1) -- Line: 21; upvalues: createSignal (val)
    local v1, v2 = createSignal(function() -- Line: 22; upvalues: a1 (val)
        return a1
    end)
    return {getter = v1, setter = v2}
end

return function(a1) -- Line: 28; upvalues: createSignal (val), createComputed (val), batch (val)
    local v1, v2
    local u1 = {}

    for i, j in a1 do
        v1, v2 = createSignal(function() -- Line: 22; upvalues: j (val)
            return j
        end)
        u1[i] = {getter = v1, setter = v2}
    end

    local u15, u16 = createSignal(
        nil,
        function() -- Line: 35
            return false
        end
    )
    local u20 = createComputed(function(a1) -- Line: 39; upvalues: u15 (val), u1 (val)
        u15(a1)

        local v1 = 0

        for i, v in ipairs(u1) do
            if v.getter(false) ~= nil then
                v1 = v1 + 1
            end
        end

        return v1
    end)

    local function nextSignal(a1, a2) -- Line: 107
        local v1, v2, v3

        while true do
            v1, v2 = next(a1, a2)

            if v1 == nil then
                break
            end

            if v2 ~= nil then
                v3 = v2.getter(false)

                if v3 ~= nil then
                    return v1, v3
                end
            end
        end

        return nil
    end

    return (setmetatable(
        {},
        (table.freeze({
            __metatable = false,
            __len = function() -- Line: 103; upvalues: u20 (val)
                return u20(false)
            end,
            __call = function(a1, a2) -- Line: 50; upvalues: u20 (val), u15 (val), u1 (val), createSignal (upval)
                local function nextSignal(a1, a2_2) -- Line: 55; upvalues: a2 (val)
                    local v1, v2, v3

                    while true do
                        v1, v2 = next(a1, a2_2)

                        if v1 == nil then
                            break
                        end

                        if v2 ~= nil then
                            v3 = v2.getter(a2)

                            if v3 ~= nil then
                                return v1, v3
                            end
                        end
                    end

                    return nil
                end

                return (setmetatable(
                    {},
                    (table.freeze({
                        __metatable = false,
                        __len = function() -- Line: 51; upvalues: u20 (upval), a2 (val)
                            return u20(a2)
                        end,
                        __iter = function() -- Line: 71; upvalues: u15 (upval), a2 (val), nextSignal (val), u1 (upval)
                            u15(a2)
                            return nextSignal, u1
                        end,
                        __index = function(a1, a2_2) -- Line: 76; upvalues: u1 (upval), a2 (val), createSignal (upval)
                            local v1 = u1[a2_2]

                            if v1 == nil then
                                local v2

                                if a2 == nil then
                                    return nil
                                end

                                local v3 = createSignal
                                local u7 = nil
                                v3, v2 = v3(function() -- Line: 22; upvalues: u7 (val)
                                    return u7
                                end)
                                u1[a2_2] = {getter = v3, setter = v2}
                            end

                            return v1.getter(a2)
                        end,
                        __newindex = function(a1, a2, a3) -- Line: 88
                            error(("attempt to update read-only store at %* with %*"):format(a2, a3), 2)
                        end,
                    }))
                ))
            end,
            __iter = function() -- Line: 123; upvalues: nextSignal (val), u1 (val)
                return nextSignal, u1
            end,
            __index = function(a1, a2) -- Line: 127; upvalues: u1 (val)
                local v1 = u1[a2]

                if v1 ~= nil then
                    return v1.getter(false)
                end

                return nil
            end,
            __newindex = function(a1, a2, a3) -- Line: 135; upvalues: u1 (val), createSignal (upval), u16 (val), batch (upval)
                local u4 = u1[a2]

                if u4 ~= nil then
                    local u15 = u4.getter(false)

                    if u15 ~= a3 then
                        batch(function() -- Line: 146; upvalues: u4 (ref), a3 (val), u15 (val), u16 (upval)
                            u4.setter(function() -- Line: 147; upvalues: a3 (upval)
                                return a3
                            end)

                            if u15 == nil or a3 == nil then
                                u16()
                            end
                        end)
                    end
                elseif a3 ~= nil then
                    local v1, v2 = createSignal(function() -- Line: 22; upvalues: a3 (val)
                        return a3
                    end)
                    u1[a2] = {getter = v1, setter = v2}

                    u16()
                end
            end,
        }))
    ))
end