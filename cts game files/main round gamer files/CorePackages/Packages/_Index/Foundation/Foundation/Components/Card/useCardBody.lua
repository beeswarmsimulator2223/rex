-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.Card.useCardBody
-- Decompile time: 4.92 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)
local Flags = require(Foundation.Utility.Flags)

local function measureAncestorScale(a1) -- Line: 22; types: a1: userdata
    local UIScale
    local v1 = 1
    local Parent = a1

    while Parent ~= nil do
        UIScale = Parent:FindFirstChildOfClass("UIScale")

        if UIScale ~= nil and UIScale:IsA("UIScale") then
            v1 = v1 * UIScale.Scale
        end

        Parent = Parent.Parent
    end

    if v1 > 0 then
        return v1
    end

    return 1
end

return function(a1, a2)
    -- Line: 35
    -- upvalues: React (val), Flags (val), measureAncestorScale (val)
    -- types: a1: boolean, a2: boolean
    local v1, v2
    local v3, u6 = React.useState(0)
    local v4, u11 = React.useBinding(Vector2.zero)
    local u15 = React.useRef(nil)
    local v5 = 0

    local function u29(a1) -- Line: 41; types: a1: number
    end

    local v6 = 1

    local function u36(a1) -- Line: 43; types: a1: number
    end

    local u41 = {current = 0}

    if Flags.FoundationCardSideMediaAspectRatio then
        local v7
        v7, v1 = React.useState(0)
        v5 = v7
        u29 = v1
        v7, v1 = React.useState(1)
        v6 = v7
        u36 = v1
        u41 = React.useRef(0)
        v2 = {a2}

        React.useEffect(
            function() -- Line: 50; upvalues: a2 (val), u29 (ref), u41 (ref)
                if a2 then
                    u29(u41.current)
                end
            end,
            v2
        )
    end

    v2 = {a2}
    local u58 = React.useCallback(
        function(a1)
            -- Line: 57
            -- upvalues: u6 (val), Flags (upval), measureAncestorScale (upval), u41 (ref), u36 (ref), a2 (val)
            -- upvalues: u29 (ref)
            -- types: a1: userdata
            local X = a1.AbsoluteSize.X
            u6(function(a1) -- Line: 59; upvalues: X (val)
                if a1 == X then
                    return a1
                end

                return X
            end)

            if Flags.FoundationCardSideMediaAspectRatio then
                local Y = a1.AbsoluteSize.Y
                local v1 = measureAncestorScale(a1)
                u41.current = Y

                u36(v1)

                if a2 then
                    u29(Y)
                end
            end
        end,
        v2
    )
    local v8 = {u58}
    v1 = React.useCallback(
        function(a1) -- Line: 74; upvalues: u58 (val), u11 (val); types: a1: userdata
            u58(a1)
            u11(a1.AbsoluteSize)
        end,
        v8
    )
    local v9 = {a1}

    React.useEffect(
        function() -- Line: 81; upvalues: a1 (val), u15 (val), u11 (val)
            if a1 and u15.current ~= nil then
                u11(u15.current.AbsoluteSize)
            end
        end,
        v9
    )

    return {
        width = v3,
        height = v5,
        scale = v6,
        bodyAbsoluteSize = v4,
        sizeProps = if not a1 then {onAbsoluteSizeChanged = u58} else {ref = u15, onAbsoluteSizeChanged = v1},
    }
end