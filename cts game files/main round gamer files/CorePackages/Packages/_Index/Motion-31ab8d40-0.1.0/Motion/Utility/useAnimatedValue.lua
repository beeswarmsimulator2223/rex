-- Script path: game:GetService("CorePackages").Packages._Index["Motion-31ab8d40-0.1.0"].Motion.Utility.useAnimatedValue
-- Decompile time: 12.05 ms

local Parent_3 = script.Parent
local Parent = Parent_3.Parent
local Parent_2 = Parent.Parent
local React = require(Parent_2.React)
local ReactOtter = require(Parent_2.ReactOtter)
local u19 = require(Parent_3.TimingConfigs).presets[require(Parent.Enums.TransitionPreset).Default]

require(Parent.Types)

local function validateNumber(a1, a2) -- Line: 54; types: a2: number?
    if type(a1) == "number" then
        return a1
    end

    return a2 or 0
end

return function(a1) -- Line: 63; upvalues: React (val), ReactOtter (val), u19 (val)
    local u259, v1
    local u4 = React.useRef(nil)
    local v2 = {u4}
    local v3 = React.useCallback(
        function(...) -- Line: 66; upvalues: u4 (val)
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

    if typeof(a1) == "table" and a1.Color3 and a1.Transparency then
        local u67
        local useAnimatedBinding = ReactOtter.useAnimatedBinding
        v2 = {}
        local R = a1.Color3.R
        v2.r = if type(R) ~= "number" then 0 else R
        local G = a1.Color3.G
        v2.g = if type(G) ~= "number" then 0 else G
        local B = a1.Color3.B
        v2.b = if type(B) ~= "number" then 0 else B
        local Transparency = a1.Transparency
        v2.Transparency = if type(Transparency) ~= "number" then 0 else Transparency
        v1, u67 = useAnimatedBinding(v2, v3)

        return (v1:map(function(a1) -- Line: 85; types: a1: table
            return {
                Color3 = Color3.new(a1.r, a1.g, a1.b),
                Transparency = a1.Transparency,
            }
        end)),
            function(a1, a2)
                -- Line: 92
                -- upvalues: u4 (val), u19 (upval), u67 (val), ReactOtter (upval)
                -- types: a1: userdata
                if typeof(a1) == "table" and a1.Color3 and a1.Transparency ~= nil then
                    local v1 = u4
                    v1.current = a2 and a2.onComplete or nil

                    if not a2 then
                        v1 = nil
                    else
                        v1 = {}
                        local duration = a2.duration or u19.duration
                        v1.duration = duration
                        v1.easingStyle = a2.easingStyle
                    end

                    local v2 = {}
                    local ease = ReactOtter.ease
                    local R = a1.Color3.R
                    v2.r = ease(if type(R) ~= "number" then 0 else R, v1)
                    local ease_2 = ReactOtter.ease
                    local G = a1.Color3.G
                    v2.g = ease_2(if type(G) ~= "number" then 0 else G, v1)
                    local ease_3 = ReactOtter.ease
                    local B = a1.Color3.B
                    v2.b = ease_3(if type(B) ~= "number" then 0 else B, v1)
                    local ease_4 = ReactOtter.ease
                    local Transparency = a1.Transparency
                    v2.Transparency = ease_4(if type(Transparency) ~= "number" then 0 else Transparency, v1)

                    u67(v2)

                    return
                end

                warn("Expected target to be a table with Color3 and Transparency fields")
            end
    end

    if typeof(a1) == "UDim" then
        local u108
        local useAnimatedBinding_2 = ReactOtter.useAnimatedBinding
        v2 = {}
        local Scale = a1.Scale
        v2.scale = if type(Scale) ~= "number" then 0 else Scale
        local Offset = a1.Offset
        v2.offset = if type(Offset) ~= "number" then 0 else Offset
        v1, u108 = useAnimatedBinding_2(v2, v3)

        return (v1:map(function(a1) -- Line: 125; types: a1: table
            return UDim.new(a1.scale, a1.offset)
        end)),
            function(a1, a2)
                -- Line: 129
                -- upvalues: u4 (val), u19 (upval), u108 (val), ReactOtter (upval)
                -- types: a1: userdata
                if not a1 then
                    return
                end

                if typeof(a1) ~= "UDim" then
                    warn("Expected UDim target but got", (typeof(a1)))
                    return
                end

                local v1 = u4
                v1.current = a2 and a2.onComplete or nil

                if not a2 then
                    v1 = nil
                else
                    v1 = {}
                    local duration = a2.duration or u19.duration
                    v1.duration = duration
                    v1.easingStyle = a2.easingStyle
                end

                local v2 = {}
                local ease = ReactOtter.ease
                local Scale = a1.Scale
                v2.scale = ease(if type(Scale) ~= "number" then 0 else Scale, v1)
                local ease_2 = ReactOtter.ease
                local Offset = a1.Offset
                v2.offset = ease_2(if type(Offset) ~= "number" then 0 else Offset, v1)

                u108(v2)
            end
    end

    if typeof(a1) == "UDim2" then
        local u172
        local useAnimatedBinding_3 = ReactOtter.useAnimatedBinding
        v2 = {}
        local Scale_2 = a1.X.Scale
        v2.xScale = if type(Scale_2) ~= "number" then 0 else Scale_2
        local Offset_2 = a1.X.Offset
        v2.xOffset = if type(Offset_2) ~= "number" then 0 else Offset_2
        local Scale_3 = a1.Y.Scale
        v2.yScale = if type(Scale_3) ~= "number" then 0 else Scale_3
        local Offset_3 = a1.Y.Offset
        v2.yOffset = if type(Offset_3) ~= "number" then 0 else Offset_3
        v1, u172 = useAnimatedBinding_3(v2, v3)

        return (v1:map(function(a1) -- Line: 166; types: a1: table
            return UDim2.new(a1.xScale, a1.xOffset, a1.yScale, a1.yOffset)
        end)),
            function(a1, a2)
                -- Line: 170
                -- upvalues: u4 (val), u19 (upval), u172 (val), ReactOtter (upval)
                -- types: a1: userdata
                if not a1 then
                    return
                end

                if typeof(a1) ~= "UDim2" then
                    warn("Expected UDim2 target but got", (typeof(a1)))
                    return
                end

                local v1 = u4
                v1.current = a2 and a2.onComplete or nil

                if not a2 then
                    v1 = nil
                else
                    v1 = {}
                    local duration = a2.duration or u19.duration
                    v1.duration = duration
                    v1.easingStyle = a2.easingStyle
                end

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

                u172(v2)
            end
    end

    if typeof(a1) == "Vector2" then
        local u211
        local useAnimatedBinding_4 = ReactOtter.useAnimatedBinding
        v2 = {}
        local X = a1.X
        v2.x = if type(X) ~= "number" then 0 else X
        local Y = a1.Y
        v2.y = if type(Y) ~= "number" then 0 else Y
        v1, u211 = useAnimatedBinding_4(v2, v3)

        return (v1:map(function(a1) -- Line: 205; types: a1: table
            return Vector2.new(a1.x, a1.y)
        end)),
            function(a1, a2)
                -- Line: 209
                -- upvalues: u4 (val), u19 (upval), u211 (val), ReactOtter (upval)
                -- types: a1: userdata
                if not a1 then
                    return
                end

                if typeof(a1) ~= "Vector2" then
                    warn("Expected Vector2 target but got", (typeof(a1)))
                    return
                end

                local v1 = u4
                v1.current = a2 and a2.onComplete or nil

                if not a2 then
                    v1 = nil
                else
                    v1 = {}
                    local duration = a2.duration or u19.duration
                    v1.duration = duration
                    v1.easingStyle = a2.easingStyle
                end

                local v2 = {}
                local ease = ReactOtter.ease
                local X = a1.X
                v2.x = ease(if type(X) ~= "number" then 0 else X, v1)
                local ease_2 = ReactOtter.ease
                local Y = a1.Y
                v2.y = ease_2(if type(Y) ~= "number" then 0 else Y, v1)

                u211(v2)
            end
    end

    if typeof(a1) ~= "Color3" then
        if typeof(a1) == "number" then
            local u283
            v1, u283 = ReactOtter.useAnimatedBinding(if type(a1) ~= "number" then 0 else a1, v3)

            return (v1:map(function(a1) -- Line: 280; types: a1: number
                return a1
            end)),
                function(a1, a2)
                    -- Line: 284
                    -- upvalues: u4 (val), u19 (upval), u283 (val), ReactOtter (upval)
                    -- types: a1: userdata
                    if typeof(a1) ~= "number" then
                        return
                    end

                    local v1 = u4
                    v1.current = a2 and a2.onComplete or nil

                    if not a2 then
                        v1 = nil
                    else
                        v1 = {}
                        local duration = a2.duration or u19.duration
                        v1.duration = duration
                        v1.easingStyle = a2.easingStyle
                    end

                    u283(ReactOtter.ease(a1, v1))
                end
        end

        warn("Unsupported type for animated value:", (typeof(a1)))

        return (React.createBinding(a1)),
            function() -- Line: 304
            end
    end

    local useAnimatedBinding_5 = ReactOtter.useAnimatedBinding
    v2 = {}
    local R_2 = a1.R
    v2.r = if type(R_2) ~= "number" then 0 else R_2
    local G_2 = a1.G
    v2.g = if type(G_2) ~= "number" then 0 else G_2
    local B_2 = a1.B
    v2.b = if type(B_2) ~= "number" then 0 else B_2
    v1, u259 = useAnimatedBinding_5(v2, v3)

    return (v1:map(function(a1) -- Line: 244; types: a1: table
        return Color3.new(a1.r, a1.g, a1.b)
    end)),
        function(a1, a2)
            -- Line: 248
            -- upvalues: u4 (val), u19 (upval), u259 (val), ReactOtter (upval)
            -- types: a1: userdata
            if not a1 then
                return
            end

            if typeof(a1) ~= "Color3" then
                warn("Expected Color3 target but got", (typeof(a1)))
                return
            end

            local v1 = u4
            v1.current = a2 and a2.onComplete or nil

            if not a2 then
                v1 = nil
            else
                v1 = {}
                local duration = a2.duration or u19.duration
                v1.duration = duration
                v1.easingStyle = a2.easingStyle
            end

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

            u259(v2)
        end
end