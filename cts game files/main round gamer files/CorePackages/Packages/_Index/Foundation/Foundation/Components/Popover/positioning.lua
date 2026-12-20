-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.Popover.positioning
-- Decompile time: 8.78 ms

local Foundation = script:FindFirstAncestor("Foundation")
local PopoverAlign = require(Foundation.Enums.PopoverAlign)
local PopoverSide = require(Foundation.Enums.PopoverSide)

return {
    isOnScreen = function(a1, a2) -- Line: 34; types: a1: Vector2, a2: Vector2
        if not (a2.Max.X < a1.Min.X)
            and not (a1.Max.X < a2.Min.X)
            and not (a2.Max.Y < a1.Min.Y)
            and not (a1.Max.Y < a2.Min.Y) then
            return true
        end

        return false
    end,
    clampRectToScreen = function(a1, a2) -- Line: 26; types: a1: Vector2, a2: Vector2
        local v1 = a1.Max - a1.Min
        local v2 = Vector2.new(math.max(a2.Min.X, (math.min(a1.Min.X, a2.Max.X - v1.X))), (math.max(a2.Min.Y, (math.min(a1.Min.Y, a2.Max.Y - v1.Y)))))

        return Rect.new(v2, v2 + v1)
    end,
    calculateSide = function(a1, a2, a3, a4) -- Line: 47; upvalues: PopoverSide (val); types: a2: Vector2, a3: Vector2, a4: userdata
        if a1 == PopoverSide.Top then
            if a2.Min.Y - a4.Y < a3.Min.Y
                and a2.Max.Y + a4.Y < a3.Max.Y then
                return PopoverSide.Bottom
            end

            return a1
        end

        if a1 == PopoverSide.Bottom then
            if a3.Max.Y < a2.Max.Y + a4.Y
                and a3.Min.Y < a2.Min.Y - a4.Y then
                return PopoverSide.Top
            end

            return a1
        end

        if a1 == PopoverSide.Left then
            if a2.Min.X - a4.X < a3.Min.X
                and a2.Max.X + a4.X < a3.Max.X then
                return PopoverSide.Right
            end

            return a1
        end

        if a1 == PopoverSide.Right
            and a3.Max.X < a2.Max.X + a4.X
            and a3.Min.X < a2.Min.X - a4.X then
            return PopoverSide.Left
        end

        return a1
    end,
    calculatePositions = function(a1, a2, a3, a4, a5, a6, a7, a8)
        -- Line: 102
        -- upvalues: PopoverSide (val), PopoverAlign (val)
        -- types: a2: number, a4: number, a5: Vector2, a6: Vector2, a7: number, a8: userdata
        local v1 = {X = 0, Y = 0}
        local v2 = {X = 0, Y = 0}
        local v3 = {X = 0, Y = 0}
        local v4 = true

        if a1 ~= PopoverSide.Top then
            v4 = a1 == PopoverSide.Bottom
        end

        local v5 = true

        if a1 ~= PopoverSide.Top then
            v5 = a1 == PopoverSide.Left
        end

        local v6 = "X"
        local v7 = "Y"
        local Height = a5.Height
        local X = a5.Min.X
        local Y = a5.Min.Y
        local Y_2 = a8.Y
        local X_2 = a8.X
        local X_3 = a5.Max.X
        local Y_3 = a5.Max.Y
        local Y_4 = a6.Min.Y
        local Y_5 = a6.Max.Y
        local X_4 = a6.Min.X
        local X_5 = a6.Max.X

        if v4 then
            v6 = "Y"
            v7 = "X"
            Height = a5.Width
            X = a5.Min.Y
            Y = a5.Min.X
            Y_2 = a8.X
            X_2 = a8.Y
            X_3 = a5.Max.Y
            Y_3 = a5.Max.X
            Y_4 = a6.Min.X
            Y_5 = a6.Max.X
            X_4 = a6.Min.Y
            X_5 = a6.Max.Y
        end

        local v8 = a2 + a7

        if not v5 then
            v1[v6] = X_3 + v8
            v2[v6] = 0
        else
            v1[v6] = X - v8 - X_2
            v2[v6] = X_2
        end

        if a3 == PopoverAlign.Start then
            v1[v7] = Y + a4
        elseif a3 ~= PopoverAlign.Center then
            v1[v7] = Y_3 + -a4
            v3[v7] = 1
        else
            v1[v7] = Y + Height / 2 - Y_2 / 2 + a4
        end

        local v9 = v1[v7] - v3[v7] * Y_2
        local v10 = v9 + Y_2

        if v9 < Y_4 then
            v3[v7] = 0
            v1[v7] = Y_4
        elseif Y_5 < v10 then
            v3[v7] = 1
            v1[v7] = Y_5
        end

        v9 = v1[v7] - v3[v7] * Y_2
        v10 = v9 + Y_2
        local v11 = math.max(Y, v9)
        local v12 = math.min(Y_3, v10)
        local v13 = if not (v11 <= v12) then
            if not (v10 < Y) then v9 + a7 else v10 - a7
        else
            (v11 + v12) / 2
        v2[v7] = v13 - v1[v7]
        v1[v6] = (math.clamp(v1[v6], X_4, (math.max(X_5 - X_2 - v8, X_4))))
        v1.X = v1.X - a6.Min.X
        v1.Y = v1.Y - a6.Min.Y

        return (Vector2.new(v1.X, v1.Y)), (Vector2.new(v2.X, v2.Y)), Vector2.new(v3.X, v3.Y)
    end,
    calculatePopoverBounds = function(a1, a2, a3, a4, a5)
        -- Line: 9
        -- upvalues: PopoverSide (val)
        -- types: a2: number, a3: number, a4: number, a5: userdata
        local v1 = a5

        if a1 ~= PopoverSide.Top and a1 ~= PopoverSide.Bottom then
            return v1 + Vector2.new(a2 + a4, a3)
        end

        return v1 + Vector2.new(a3, a2 + a4)
    end,
    calculateAlign = function(a1, a2, a3, a4, a5)
        -- Line: 68
        -- upvalues: PopoverSide (val), PopoverAlign (val)
        -- types: a3: Vector2, a4: Vector2, a5: userdata
        local v1 = true

        if a1 ~= PopoverSide.Top then
            v1 = a1 == PopoverSide.Bottom
        end

        if v1 then
            if a2 == PopoverAlign.Start then
                if a4.Max.X < a3.Min.X + a5.X then
                    return PopoverAlign.End
                end

                return a2
            end

            if a2 == PopoverAlign.End and a3.Max.X - a5.X < a4.Min.X then
                return PopoverAlign.Start
            end

            return a2
        end

        if a2 == PopoverAlign.Start then
            if a4.Max.Y < a3.Min.Y + a5.Y then
                return PopoverAlign.End
            end

            return a2
        end

        if a2 == PopoverAlign.End and a3.Max.Y - a5.Y < a4.Min.Y then
            return PopoverAlign.Start
        end

        return a2
    end,
}