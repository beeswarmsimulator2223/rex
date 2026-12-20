-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.ColorPicker.colorUtils
-- Decompile time: 2.80 ms

local Foundation = script:FindFirstAncestor("Foundation")
require(Foundation.Components.Types)

return {
    calculateSVFromPosition = function(a1, a2, a3) -- Line: 25; types: a1: userdata, a2: userdata, a3: userdata
        local v1 = math.clamp(a1.X - a2.X, 0, a3.X)
        local v2 = math.clamp(a1.Y - a2.Y, 0, a3.Y)

        return v1 / a3.X, 1 - v2 / a3.Y
    end,
    createHSVUpdateHandler = function(a1, a2, a3, a4, a5) -- Line: 39
        return function(a1_2, a2_2, a3_2)
            -- Line: 46
            -- upvalues: a5 (val), a1 (val), a2 (val), a3 (val), a4 (val)
            -- types: a1_2: number, a2_2: number, a3_2: number
            a5.current = true
            a1(a1_2)
            a2(a2_2)
            a3(a3_2)
            a4((Color3.fromHSV(a1_2, a2_2, a3_2)))

            a5.current = false
        end
    end,
    createColorInputChangeHandler = function(a1, a2, a3, a4, a5) -- Line: 60
        return function(a1_2)
            -- Line: 67
            -- upvalues: a1 (val), a2 (val), a3 (val), a4 (val), a5 (val)
            -- types: a1_2: Vector2
            a1(a1_2)

            if not a2.current then
                local v1, v2, v3 = a1_2:ToHSV()
                a3(v1)
                a4(v2)
                a5(v3)
            end
        end
    end,
    isPartialHSV = function(a1) -- Line: 17
        if typeof(a1) == "Color3" then
            return false
        end

        local v1 = true

        if a1.S ~= nil then
            v1 = a1.V == nil
        end

        return v1
    end,
    toColor3 = function(a1) -- Line: 6
        if typeof(a1) == "Color3" then
            return a1
        end

        return Color3.fromHSV(a1.H / 360, (a1.S or 100) / 100, (a1.V or 100) / 100)
    end,
}