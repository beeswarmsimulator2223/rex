-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.Metadata.useTruncationFallback
-- Decompile time: 8.29 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)
local Services = require(Foundation.Utility.Wrappers.Services)

require(Foundation.Components.Types)

local getTextBoundsAsync = require(Foundation.Utility.getTextBoundsAsync)
local normalizeFontFace = require(Foundation.Utility.normalizeFontFace)
local RunService = Services.RunService
local u27 = {}

return function(a1, a2, a3)
    -- Line: 37
    -- upvalues: React (val), u27 (val), normalizeFontFace (val), getTextBoundsAsync (val), RunService (val)
    -- types: a1: string, a2: number
    local v1, u7 = React.useState({level = 0, key = a1})
    local level = if v1.key ~= a1 then 0 else v1.level
    local u15 = math.max(a2 - 1, 0)
    local u22 = ("%*|%*"):format(a3.Font, a3.FontSize)
    local u25 = u27[u22] or 0
    local u29 = React.useRef({})
    local u33 = React.useRef({})
    local v2 = {a1}

    React.useEffect(
        function() -- Line: 46; upvalues: u29 (val), u33 (val)
            return function() -- Line: 47; upvalues: u29 (upval), u33 (upval)
                for i, j in u29.current do
                    j:Disconnect()
                end

                table.clear(u29.current)
                table.clear(u33.current)
            end
        end,
        v2
    )

    v2 = {a1, level, u15, u25, u22, a3}
    local v3 = React.useCallback(
        function(a1_2, a2, a3_2)
            -- Line: 56
            -- upvalues: u25 (val), level (val), u15 (val), u27 (upval), u22 (val), normalizeFontFace (upval), a3 (val)
            -- upvalues: getTextBoundsAsync (upval), u7 (val), a1 (val)
            -- types: a1_2: number, a2: number, a3_2: boolean
            local v1 = not a3_2 and a2 <= u25 + 1
            local v2 = level

            if a1_2 ~= level or not (level < u15) then
                if a1_2 == level - 1 and u25 + 4 < a2 then
                    v2 = level - 1
                end
            elseif v1 then
                v2 = level + 1
            elseif a1_2 == level - 1 and u25 + 4 < a2 then
                v2 = level - 1
            end

            if level < v2 and u27[u22] == nil then
                local v3 = normalizeFontFace(a3.Font)
                local v4 = if typeof(v3) ~= "Font" then
                    nil
                else
                    getTextBoundsAsync("…", v3, a3.FontSize or 0)

                if v4 and 0 < v4.X then
                    u27[u22] = (math.ceil(v4.X))
                end
            end

            if v2 ~= level then
                u7({key = a1, level = v2})
            end
        end,
        v2
    )
    local u57 = React.useRef(v3)
    u57.current = v3
    local u62 = React.useCallback(
        function(a1, a2)
            -- Line: 83
            -- upvalues: u33 (val), u29 (val), RunService (upval), u57 (val)
            -- types: a1: number, a2: userdata
            local check
            u33.current[a1] = a2

            if u29.current[a1] then
                return
            end

            local u7 = 0

            function check()
                -- Line: 89
                -- upvalues: u7 (ref), a2 (val), u29 (upval), a1 (val), RunService (upval), check (val), u57 (upval)
                u7 = u7 + 1
                local X = a2.AbsoluteSize.X
                local X_2 = a2.TextBounds.X

                if X + 1 < X_2 and u7 < 10 then
                    u29.current[a1] = (RunService.Heartbeat:Once(check))
                    return
                end

                u29.current[a1] = nil
                u57.current(a1, X, a2.TextFits)
            end

            u29.current[a1] = (RunService.Heartbeat:Once(check))
        end,
        {}
    )
    local v4 = {level, a1, u25, u62}

    React.useEffect(
        function() -- Line: 103; upvalues: level (val), u33 (val), u62 (val)
            local v1

            for i, j in {level - 1, level} do
                v1 = u33.current[j]

                if v1 and v1.Parent then
                    u62(j, v1)
                end
            end
        end,
        v4
    )

    v4 = {level}
    local v5 = React.useCallback(
        function(a1) -- Line: 112; upvalues: level (val); types: a1: number
            if a1 <= level then
                return 1000 ^ (level - a1)
            end

            return nil
        end,
        v4
    )
    local v6 = {level}
    local v7 = {level}

    return {
        minWidth = u25,
        getShrinkRatio = v5,
        isPinned = React.useCallback(
            function(a1) -- Line: 116; upvalues: level (val); types: a1: number
                return a1 < level
            end,
            v6
        ),
        isDeciding = React.useCallback(
            function(a1) -- Line: 120; upvalues: level (val); types: a1: number
                local v1 = true

                if a1 ~= level then
                    v1 = a1 == level - 1
                end

                return v1
            end,
            v7
        ),
        onSizeChanged = u62,
    }
end