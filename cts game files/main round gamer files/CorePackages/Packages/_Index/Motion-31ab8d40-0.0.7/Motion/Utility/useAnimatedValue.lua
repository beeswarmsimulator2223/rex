-- Script path: game:GetService("CorePackages").Packages._Index["Motion-31ab8d40-0.0.7"].Motion.Utility.useAnimatedValue
-- Decompile time: 8.24 ms

local Parent = script.Parent.Parent
local Parent_2 = Parent.Parent
local React = require(Parent_2.React)
local ReactOtter = require(Parent_2.ReactOtter)

require(Parent.Types)

local function validateNumber(a1, a2) -- Line: 40; types: a2: number?
    if type(a1) == "number" then
        return a1
    end

    return a2 or 0
end

return function(a1) -- Line: 49; upvalues: React (val), ReactOtter (val)
    local u190, v1
    local u4 = React.useRef(nil)
    local v2 = {u4}
    local v3 = React.useCallback(
        function(...) -- Line: 52; upvalues: u4 (val)
            if u4.current ~= nil then
                if type(u4.current) == "function" then
                    u4.current(...)
                    return
                end

                if u4.current._isMockFunction then
                    u4.current(...)
                end
            end
        end,
        v2
    )

    if typeof(a1) == "UDim" then
        local u40
        local useAnimatedBinding = ReactOtter.useAnimatedBinding
        v2 = {}
        local Scale = a1.Scale
        v2.scale = if type(Scale) ~= "number" then 0 else Scale
        local Offset = a1.Offset
        v2.offset = if type(Offset) ~= "number" then 0 else Offset
        v1, u40 = useAnimatedBinding(v2, v3)

        return (v1:map(function(a1) -- Line: 69; types: a1: table
            return UDim.new(a1.scale, a1.offset)
        end)),
            function(a1, a2) -- Line: 73; upvalues: u4 (val), u40 (val), ReactOtter (upval); types: a1: userdata
                if not a1 then
                    return
                end

                if typeof(a1) ~= "UDim" then
                    warn("Expected UDim target but got", (typeof(a1)))
                    return
                end

                u4.current = a2 and a2.onComplete or nil
                local v1 = if not a2 then
                    nil
                else
                    {duration = a2.duration or 0.3, easingStyle = a2.easingStyle}
                local v2 = {}
                local ease = ReactOtter.ease
                local Scale = a1.Scale
                v2.scale = ease(if type(Scale) ~= "number" then 0 else Scale, v1)
                local ease_2 = ReactOtter.ease
                local Offset = a1.Offset
                v2.offset = ease_2(if type(Offset) ~= "number" then 0 else Offset, v1)

                u40(v2)
            end
    end

    if typeof(a1) == "UDim2" then
        local u103
        local useAnimatedBinding_2 = ReactOtter.useAnimatedBinding
        v2 = {}
        local Scale_2 = a1.X.Scale
        v2.xScale = if type(Scale_2) ~= "number" then 0 else Scale_2
        local Offset_2 = a1.X.Offset
        v2.xOffset = if type(Offset_2) ~= "number" then 0 else Offset_2
        local Scale_3 = a1.Y.Scale
        v2.yScale = if type(Scale_3) ~= "number" then 0 else Scale_3
        local Offset_3 = a1.Y.Offset
        v2.yOffset = if type(Offset_3) ~= "number" then 0 else Offset_3
        v1, u103 = useAnimatedBinding_2(v2, v3)

        return (v1:map(function(a1) -- Line: 110; types: a1: table
            return UDim2.new(a1.xScale, a1.xOffset, a1.yScale, a1.yOffset)
        end)),
            function(a1, a2) -- Line: 114; upvalues: u4 (val), u103 (val), ReactOtter (upval); types: a1: userdata
                if not a1 then
                    return
                end

                if typeof(a1) ~= "UDim2" then
                    warn("Expected UDim2 target but got", (typeof(a1)))
                    return
                end

                u4.current = a2 and a2.onComplete or nil
                local v1 = if not a2 then
                    nil
                else
                    {duration = a2.duration or 0.3, easingStyle = a2.easingStyle}
                local v2 = {}
                local ease = ReactOtter.ease
                local Scale = a1.X.Scale
                v2.xScale = ease(if type(Scale) ~= "number" then 0 else Scale, v1)
                local ease_2 = ReactOtter.ease
                local Offset = a1.X.Offset
                v2.xOffset = ease_2(if type(Offset) ~= "number" then 0 else Offset, v1)
                local ease_3 = ReactOtter.ease
                local Scale_2 = a1.Y.Scale
                v2.yScale = ease_3(if type(Scale_2) ~= "number" then 0 else Scale_2, v1)
                local ease_4 = ReactOtter.ease
                local Offset_2 = a1.Y.Offset
                v2.yOffset = ease_4(if type(Offset_2) ~= "number" then 0 else Offset_2, v1)

                u103(v2)
            end
    end

    if typeof(a1) == "Vector2" then
        local u142
        local useAnimatedBinding_3 = ReactOtter.useAnimatedBinding
        v2 = {}
        local X = a1.X
        v2.x = if type(X) ~= "number" then 0 else X
        local Y = a1.Y
        v2.y = if type(Y) ~= "number" then 0 else Y
        v1, u142 = useAnimatedBinding_3(v2, v3)

        return (v1:map(function(a1) -- Line: 149; types: a1: table
            return Vector2.new(a1.x, a1.y)
        end)),
            function(a1, a2) -- Line: 153; upvalues: u4 (val), u142 (val), ReactOtter (upval); types: a1: userdata
                if not a1 then
                    return
                end

                if typeof(a1) ~= "Vector2" then
                    warn("Expected Vector2 target but got", (typeof(a1)))
                    return
                end

                u4.current = a2 and a2.onComplete or nil
                local v1 = if not a2 then
                    nil
                else
                    {duration = a2.duration or 0.3, easingStyle = a2.easingStyle}
                local v2 = {}
                local ease = ReactOtter.ease
                local X = a1.X
                v2.x = ease(if type(X) ~= "number" then 0 else X, v1)
                local ease_2 = ReactOtter.ease
                local Y = a1.Y
                v2.y = ease_2(if type(Y) ~= "number" then 0 else Y, v1)

                u142(v2)
            end
    end

    if typeof(a1) ~= "Color3" then
        if typeof(a1) == "number" then
            local u214
            v1, u214 = ReactOtter.useAnimatedBinding(if type(a1) ~= "number" then 0 else a1, v3)

            return (v1:map(function(a1) -- Line: 224; types: a1: number
                return a1
            end)),
                function(a1, a2)
                    -- Line: 228
                    -- upvalues: u4 (val), u214 (val), ReactOtter (upval)
                    -- types: a1: userdata
                    if typeof(a1) ~= "number" then
                        return
                    end

                    u4.current = a2 and a2.onComplete or nil
                    local v1 = if not a2 then
                        nil
                    else
                        {duration = a2.duration or 0.3, easingStyle = a2.easingStyle}

                    u214(ReactOtter.ease(a1, v1))
                end
        end

        warn("Unsupported type for animated value:", (typeof(a1)))

        return (React.createBinding(a1)),
            function() -- Line: 248
            end
    end

    local useAnimatedBinding_4 = ReactOtter.useAnimatedBinding
    v2 = {}
    local R = a1.R
    v2.r = if type(R) ~= "number" then 0 else R
    local G = a1.G
    v2.g = if type(G) ~= "number" then 0 else G
    local B = a1.B
    v2.b = if type(B) ~= "number" then 0 else B
    v1, u190 = useAnimatedBinding_4(v2, v3)

    return (v1:map(function(a1) -- Line: 188; types: a1: table
        return Color3.new(a1.r, a1.g, a1.b)
    end)),
        function(a1, a2) -- Line: 192; upvalues: u4 (val), u190 (val), ReactOtter (upval); types: a1: userdata
            if not a1 then
                return
            end

            if typeof(a1) ~= "Color3" then
                warn("Expected Color3 target but got", (typeof(a1)))
                return
            end

            u4.current = a2 and a2.onComplete or nil
            local v1 = if not a2 then
                nil
            else
                {duration = a2.duration or 0.3, easingStyle = a2.easingStyle}
            local v2 = {}
            local ease = ReactOtter.ease
            local R = a1.R
            v2.r = ease(if type(R) ~= "number" then 0 else R, v1)
            local ease_2 = ReactOtter.ease
            local G = a1.G
            v2.g = ease_2(if type(G) ~= "number" then 0 else G, v1)
            local ease_3 = ReactOtter.ease
            local B = a1.B
            v2.b = ease_3(if type(B) ~= "number" then 0 else B, v1)

            u190(v2)
        end
end