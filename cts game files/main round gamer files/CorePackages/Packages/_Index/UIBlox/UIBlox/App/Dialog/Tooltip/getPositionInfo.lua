-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.App.Dialog.Tooltip.getPositionInfo
-- Decompile time: 9.13 ms

local TooltipOrientation = require(script.Parent.Enum.TooltipOrientation)
return function(a1, a2, a3, a4, a5, a6, a7) -- Line: 22; upvalues: TooltipOrientation (val)
    local X, X_2, Y_3, v1, v2, v3
    local v4 = {}
    local v5 = a4 + a5 * 0.5
    local v6 = a4 + a5
    local v7 = 0
    local v8 = 0

    if a3 == TooltipOrientation.Bottom then
        if not a7 then
            v2 = a2 + 8 + 12

            if a6.Y - v6.Y < v2 then
                a3 = TooltipOrientation.Top
            end
        end

        v2 = a6.X - 12 - a1
        X = math.clamp(v5.X - a1 * 0.5, 12, v2)
        X_2 = X - a4.X
        v3 = a1 - 12 - 16

        if a1 < 40 then
            v4.caretPosition = UDim2.fromScale(0.5, 0)
        elseif a7 then
            v4.caretPosition = UDim2.fromOffset(math.clamp(a5.X * 0.5 + (math.abs(a5.X * a7.X.Scale + a7.X.Offset)), 12, v3), 0)
        elseif not (12 <= v5.X - a1 * 0.5) or not (v5.X + a1 * 0.5 <= a6.X - 12) then
            v4.caretPosition = UDim2.fromOffset(math.clamp(v5.X - X, 12, v3), 0)
        else
            v4.caretPosition = UDim2.fromScale(0.5, 0)
        end

        v4.caretFrameSize = UDim2.fromOffset(a1, 8)
        v4.caretImageSize = UDim2.fromOffset(16, 8)
        v4.caretAnchorPoint = Vector2.new(0.5, 0)
        v4.fillDirection = Enum.FillDirection.Vertical

        if a3 ~= TooltipOrientation.Bottom then
            v1 = a4.Y - a2 - 8
            Y_3 = -(a2 + 8)
            v4.caretLayoutOrder = 2
            v4.contentLayoutOrder = 1
            v8 = -4
        else
            v1 = a4.Y + a5.Y
            Y_3 = a5.Y
            v4.caretLayoutOrder = 1
            v4.contentLayoutOrder = 2
            v8 = 4
        end
    elseif a3 ~= TooltipOrientation.Top then
        v2 = a6.Y - 12 - a2
        v1 = math.clamp(v5.Y - a2 * 0.5, 12, v2)
        Y_3 = v1 - a4.Y
        v3 = a2 - 12 - 16

        if not a7 then
            local v9 = v5.Y - a2 * 0.5

            if v9 >= 12 then
                v9 = v5.Y + a2 * 0.5

                if v9 <= a6.Y - 12 then
                    v4.caretPosition = UDim2.fromScale(0, 0.5)
                elseif not (a2 <= 40) then
                    v9 = a2 - 12 - 16
                    v4.caretPosition = UDim2.fromOffset(0, (math.clamp(v5.Y - v1, 12, v9)))
                else
                    v4.caretPosition = UDim2.fromScale(0, 0.5)
                end
            elseif not (a2 <= 40) then
                v9 = a2 - 12 - 16
                v4.caretPosition = UDim2.fromOffset(0, (math.clamp(v5.Y - v1, 12, v9)))
            else
                v4.caretPosition = UDim2.fromScale(0, 0.5)
            end
        else
            v4.caretPosition = UDim2.fromOffset(0, (math.clamp(a5.Y * 0.5 + (math.abs(a5.Y * a7.Y.Scale + a7.Y.Offset)), 12, v3)))
        end

        v4.caretFrameSize = UDim2.fromOffset(8, a2)
        v4.caretImageSize = UDim2.fromOffset(8, 16)
        v4.caretAnchorPoint = Vector2.new(0, 0.5)
        v4.fillDirection = Enum.FillDirection.Horizontal

        if a3 ~= TooltipOrientation.Right then
            X = a4.X - a1 - 8
            X_2 = -(a1 - 8)
            v4.caretLayoutOrder = 2
            v4.contentLayoutOrder = 1
            v7 = -4
        else
            X = v6.X
            X_2 = a5.X
            v4.caretLayoutOrder = 1
            v4.contentLayoutOrder = 2
            v7 = 4
        end
    else
        if not a7 then
            v2 = a2 + 8 + 12

            if a6.Y - v6.Y < v2 then
                a3 = TooltipOrientation.Top
            end
        end

        v2 = a6.X - 12 - a1
        X = math.clamp(v5.X - a1 * 0.5, 12, v2)
        X_2 = X - a4.X
        v3 = a1 - 12 - 16

        if a1 < 40 then
            v4.caretPosition = UDim2.fromScale(0.5, 0)
        elseif a7 then
            v4.caretPosition = UDim2.fromOffset(math.clamp(a5.X * 0.5 + (math.abs(a5.X * a7.X.Scale + a7.X.Offset)), 12, v3), 0)
        elseif not (12 <= v5.X - a1 * 0.5) or not (v5.X + a1 * 0.5 <= a6.X - 12) then
            v4.caretPosition = UDim2.fromOffset(math.clamp(v5.X - X, 12, v3), 0)
        else
            v4.caretPosition = UDim2.fromScale(0.5, 0)
        end

        v4.caretFrameSize = UDim2.fromOffset(a1, 8)
        v4.caretImageSize = UDim2.fromOffset(16, 8)
        v4.caretAnchorPoint = Vector2.new(0.5, 0)
        v4.fillDirection = Enum.FillDirection.Vertical

        if a3 ~= TooltipOrientation.Bottom then
            v1 = a4.Y - a2 - 8
            Y_3 = -(a2 + 8)
            v4.caretLayoutOrder = 2
            v4.contentLayoutOrder = 1
            v8 = -4
        else
            v1 = a4.Y + a5.Y
            Y_3 = a5.Y
            v4.caretLayoutOrder = 1
            v4.contentLayoutOrder = 2
            v8 = 4
        end
    end

    v4.absolutePosition = UDim2.fromOffset(X, v1)
    v4.position = UDim2.fromOffset(X_2, Y_3)
    v4.animatedDistance = UDim2.fromOffset(v7, v8)
    v4.updatedOrientation = a3

    return v4
end