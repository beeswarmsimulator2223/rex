-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.Core.Layout.Responsive.ResponsiveLayoutConfigReader
-- Decompile time: 9.12 ms

local readValue
local Parent = script.Parent.Parent.Parent.Parent.Parent
local t = require(Parent.t)
local Array = require(Parent.LuauPolyfill).Array

local function hasValue(a1, a2) -- Line: 28
    for i, j in a1 do
        if j == a2 then
            return true
        end
    end

    return false
end

local function matches(a1, a2) -- Line: 37
    if a1 and a2 then
        if typeof(a2) ~= "table" then
            return a2 == a1
        end

        for i, j in a2 do
            if j == a1 then
                return true
            end
        end

        return false
    end

    return true
end

function readValue(a1, a2, a3, a4, a5) -- Line: 48; upvalues: Array (val), readValue (val); types: a5: number
    local u5 = a1[a4]
    local u7 = if u5 == nil then -1 else a5

    Array.forEach(
        a1,
        function(a1)
            -- Line: 51
            -- upvalues: a2 (val), a3 (val), readValue (upval), a4 (val), a5 (val), u7 (ref), u5 (ref)
            local kind, v1
            local v2 = a2
            local breakpoint = a1.breakpoint

            if not v2 or not breakpoint then
                v1 = true
            elseif typeof(breakpoint) ~= "table" then
                v1 = breakpoint == v2
            else
                for i, j in breakpoint do
                    if j == v2 then
                        v1 = true

                        if v1 then
                            v2 = a3
                            kind = a1.kind

                            if not v2 or not kind then
                                v1 = true
                            elseif typeof(kind) ~= "table" then
                                v1 = kind == v2
                            else
                                for k, n in kind do
                                    if n == v2 then
                                        v1 = true

                                        if v1 then
                                            v1, v2 = readValue(a1, a2, a3, a4, a5 + 1)

                                            if u7 < v2 then
                                                u5 = v1
                                                u7 = v2
                                            end
                                        end

                                        return
                                    end
                                end

                                v1 = false
                            end

                            if v1 then
                                v1, v2 = readValue(a1, a2, a3, a4, a5 + 1)

                                if u7 < v2 then
                                    u5 = v1
                                    u7 = v2
                                end
                            end
                        end

                        return
                    end
                end

                v1 = false
            end

            if v1 then
                v2 = a3
                kind = a1.kind

                if not v2 or not kind then
                    v1 = true
                elseif typeof(kind) ~= "table" then
                    v1 = kind == v2
                else
                    for m, i5 in kind do
                        if i5 == v2 then
                            v1 = true

                            if v1 then
                                v1, v2 = readValue(a1, a2, a3, a4, a5 + 1)

                                if u7 < v2 then
                                    u5 = v1
                                    u7 = v2
                                end
                            end

                            return
                        end
                    end

                    v1 = false
                end

                if v1 then
                    v1, v2 = readValue(a1, a2, a3, a4, a5 + 1)

                    if u7 < v2 then
                        u5 = v1
                        u7 = v2
                    end
                end
            end
        end
    )

    return u5, u7
end

local u16 = {name = "_default", min = (1 / 0), max = 0}
local u18 = {}
local v1 = t.strictInterface({Scale = t.number, Offset = t.number})

u18[v1] = function(a1) -- Line: 89
    return UDim.new(a1.Scale, a1.Offset)
end

return {
    getValue = function(a1, a2) -- Line: 95; upvalues: Array (val), readValue (val), u18 (val)
        local config = a1.config
        local breakpoint = a1.breakpoint
        local kind = a1.kind
        local u5 = config[a2]
        local u7 = if u5 == nil then -1 else 0
        local forEach = Array.forEach
        local u12 = 0

        forEach(
            config,
            function(a1)
                -- Line: 51
                -- upvalues: breakpoint (val), kind (val), readValue (upval), a2 (val), u12 (val), u7 (ref), u5 (ref)
                local kind_2, v1
                local v2 = breakpoint
                local breakpoint_2 = a1.breakpoint

                if not v2 or not breakpoint_2 then
                    v1 = true
                elseif typeof(breakpoint_2) ~= "table" then
                    v1 = breakpoint_2 == v2
                else
                    for i, j in breakpoint_2 do
                        if j == v2 then
                            v1 = true

                            if v1 then
                                v2 = kind
                                kind_2 = a1.kind

                                if not v2 or not kind_2 then
                                    v1 = true
                                elseif typeof(kind_2) ~= "table" then
                                    v1 = kind_2 == v2
                                else
                                    for k, n in kind_2 do
                                        if n == v2 then
                                            v1 = true

                                            if v1 then
                                                v1, v2 = readValue(a1, breakpoint, kind, a2, u12 + 1)

                                                if u7 < v2 then
                                                    u5 = v1
                                                    u7 = v2
                                                end
                                            end

                                            return
                                        end
                                    end

                                    v1 = false
                                end

                                if v1 then
                                    v1, v2 = readValue(a1, breakpoint, kind, a2, u12 + 1)

                                    if u7 < v2 then
                                        u5 = v1
                                        u7 = v2
                                    end
                                end
                            end

                            return
                        end
                    end

                    v1 = false
                end

                if v1 then
                    v2 = kind
                    kind_2 = a1.kind

                    if not v2 or not kind_2 then
                        v1 = true
                    elseif typeof(kind_2) ~= "table" then
                        v1 = kind_2 == v2
                    else
                        for m, i5 in kind_2 do
                            if i5 == v2 then
                                v1 = true

                                if v1 then
                                    v1, v2 = readValue(a1, breakpoint, kind, a2, u12 + 1)

                                    if u7 < v2 then
                                        u5 = v1
                                        u7 = v2
                                    end
                                end

                                return
                            end
                        end

                        v1 = false
                    end

                    if v1 then
                        v1, v2 = readValue(a1, breakpoint, kind, a2, u12 + 1)

                        if u7 < v2 then
                            u5 = v1
                            u7 = v2
                        end
                    end
                end
            end
        )

        local v1 = u5

        for i, j in u18 do
            if i(v1) then
                return j(v1)
            end
        end

        return v1
    end,
    findBreakpoint = function(a1, a2) -- Line: 69; upvalues: Array (val), u16 (val); types: a1: table
        local v1 = Array.find(
            a1,
            function(a1) -- Line: 70; upvalues: a2 (val)
                local v1 = false

                if type(a1) == "table" then
                    v1 = false

                    if type(a1.breakpoint) == "string" then
                        v1 = false

                        if a2 <= (a1.max or (1 / 0)) then
                            v1 = (a1.min or 0) <= a2
                        end
                    end
                end

                return v1
            end
        )

        if v1 then
            return {name = v1.breakpoint, min = v1.min or 0, max = v1.max or (1 / 0)}
        end

        return u16
    end,
}