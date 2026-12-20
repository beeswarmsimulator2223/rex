-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.BaseMenu.useSubmenuHover
-- Decompile time: 5.47 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)

require(Foundation.Components.Types)

local useTokens = require(Foundation.Providers.Style.useTokens)

local function truncatePath(a1, a2) -- Line: 36; types: a1: table, a2: number
    local v1 = {}
    local v2 = a1

    for i = 1, a2 do
        if v2[i] then
            v1[i] = v2[i]
        end
    end

    return v1
end

local function buildPath(a1, a2, a3) -- Line: 46; types: a1: table, a2: number
    local v1 = {}
    local v2 = a2 - 1
    local v3 = a1

    for i = 1, v2 do
        if v3[i] then
            v1[i] = v3[i]
        end
    end

    v1[a2] = a3

    return v1
end

return function() -- Line: 52; upvalues: useTokens (val), React (val)
    local v1 = useTokens()
    local Time_100 = v1.Time.Time_100
    local Time_300 = v1.Time.Time_300
    local v2, u10 = React.useState({})
    local u14 = React.useRef({})
    local u18 = React.useRef(nil)
    local u22 = React.useRef(nil)
    u14.current = v2
    local u27 = React.useCallback(
        function() -- Line: 64; upvalues: u18 (val), u22 (val)
            if u18.current then
                task.cancel(u18.current)

                u18.current = nil
            end

            if u22.current then
                task.cancel(u22.current)

                u22.current = nil
            end
        end,
        {}
    )
    local v3 = {u27, Time_100}
    local v4 = React.useCallback(
        function(a1, a2, a3)
            -- Line: 75
            -- upvalues: u27 (val), u14 (val), u10 (val), u18 (val), Time_100 (val)
            -- types: a1: number, a3: boolean?
            u27()

            if u14.current[a1] == a2 then
                return
            end

            if a3 then
                u10(function(a1_2) -- Line: 83; upvalues: a1 (val), a2 (val); types: a1_2: table
                    local v1 = a1
                    local v2 = {}
                    local v3 = v1 - 1
                    local v4 = a1_2

                    for i = 1, v3 do
                        if v4[i] then
                            v2[i] = v4[i]
                        end
                    end

                    v2[v1] = a2

                    return v2
                end)
                return
            end

            u18.current = task.delay(
                Time_100,
                function() -- Line: 89; upvalues: u10 (upval), a1 (val), a2 (val), u18 (upval)
                    u10(function(a1_2) -- Line: 90; upvalues: a1 (upval), a2 (upval); types: a1_2: table
                        local v1 = a1
                        local v2 = a2
                        local v3 = {}
                        local v4 = v1 - 1
                        local v5 = a1_2

                        for i = 1, v4 do
                            if v5[i] then
                                v3[i] = v5[i]
                            end
                        end

                        v3[v1] = v2

                        return v3
                    end)

                    u18.current = nil
                end
            )
        end,
        v3
    )
    local v5 = {u27, Time_300}
    local v6 = React.useCallback(
        function(a1)
            -- Line: 97
            -- upvalues: u27 (val), u14 (val), u22 (val), Time_300 (val), u10 (val)
            -- types: a1: number
            u27()

            if #u14.current < a1 then
                return
            end

            u22.current = task.delay(
                Time_300,
                function() -- Line: 104; upvalues: u10 (upval), a1 (val), u22 (upval)
                    u10(function(a1_2) -- Line: 105; upvalues: a1 (upval); types: a1_2: table
                        if #a1_2 < a1 then
                            return a1_2
                        end

                        local v1 = {}
                        local v2 = a1 - 1
                        local v3 = a1_2

                        for i = 1, v2 do
                            if v3[i] then
                                v1[i] = v3[i]
                            end
                        end

                        return v1
                    end)

                    u22.current = nil
                end
            )
        end,
        v5
    )
    local v7 = {u27}
    v3 = React.useCallback(
        function() -- Line: 117; upvalues: u27 (val), u10 (val)
            u27()
            u10({})
        end,
        v7
    )

    React.useEffect(
        function() -- Line: 123; upvalues: u18 (val), u22 (val)
            return function() -- Line: 124; upvalues: u18 (upval), u22 (upval)
                if u18.current then
                    task.cancel(u18.current)
                end

                if u22.current then
                    task.cancel(u22.current)
                end
            end
        end,
        {}
    )

    return {openPath = v2, openAtDepth = v4, closeAtDepth = v6, reset = v3}
end