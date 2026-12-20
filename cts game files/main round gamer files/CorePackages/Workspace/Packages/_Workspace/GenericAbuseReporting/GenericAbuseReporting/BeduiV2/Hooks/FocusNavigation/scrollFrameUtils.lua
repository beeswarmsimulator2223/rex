-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericAbuseReporting.GenericAbuseReporting.BeduiV2.Hooks.FocusNavigation.scrollFrameUtils
-- Decompile time: 4.09 ms

local Parent = (script:FindFirstAncestor("GenericAbuseReporting")).Parent
local GamepadUtils = require(Parent.InputUi).Gamepad.GamepadUtils

return {
    SCROLL_INCREMENT = 300,
    STICK_MAX_SPEED = 1000,
    getScrollableAncestor = function(a1) -- Line: 26; types: a1: userdata?
        if a1 == nil then
            return nil
        end

        if a1:IsA("ScrollingFrame") then
            return a1
        end

        return a1:FindFirstAncestorWhichIsA("ScrollingFrame")
    end,
    canScrollVertically = function(a1) -- Line: 36; types: a1: userdata
        if not a1.ScrollingEnabled then
            return false
        end

        return a1.AbsoluteWindowSize.Y < a1.AbsoluteCanvasSize.Y
    end,
    clampCanvasY = function(a1, a2) -- Line: 44; types: a1: userdata, a2: number
        return (math.clamp(a2, 0, (math.max(0, a1.AbsoluteCanvasSize.Y - a1.AbsoluteWindowSize.Y))))
    end,
    scrollByIncrement = function(a1, a2) -- Line: 51; types: a1: userdata?, a2: number
        if a1 == nil then
            return
        end

        local v1 = a1.AbsoluteCanvasSize.Y - a1.AbsoluteWindowSize.Y

        if a2 > 0 then
            local Y = a1.CanvasPosition.Y

            if v1 - 350 <= Y then
                a1.CanvasPosition = Vector2.new(0, v1)
                return
            end
        end

        if a2 < 0 and a1.CanvasPosition.Y <= 350 then
            a1.CanvasPosition = Vector2.new(0, 0)
            return
        end

        a1.CanvasPosition = a1.CanvasPosition + Vector2.new(0, a2)
    end,
    scrollByAnalogInput = function(a1, a2, a3) -- Line: 69; upvalues: GamepadUtils (val); types: a1: userdata?, a2: userdata, a3: number
        if a1 ~= nil then
            if if a1.ScrollingEnabled then
                a1.AbsoluteWindowSize.Y < a1.AbsoluteCanvasSize.Y
            else
                false then
                local v1 = GamepadUtils.normalizeStickByDeadzone((Vector2.new(a2.Position.X, a2.Position.Y)))

                if v1.Y == 0 then
                    return
                end

                a1.CanvasPosition = Vector2.new(a1.CanvasPosition.X, (math.clamp(a1.CanvasPosition.Y + a3 * -v1.Y * 1000, 0, (math.max(0, a1.AbsoluteCanvasSize.Y - a1.AbsoluteWindowSize.Y)))))
            end
        end
    end,
    isInsideContainer = function(a1, a2) -- Line: 87; types: a1: userdata?, a2: userdata?
        if a1 ~= nil and a2 ~= nil then
            local v1 = true

            if a1 ~= a2 then
                v1 = a1:IsDescendantOf(a2)
            end

            return v1
        end

        return false
    end,
    resolveScrollTarget = function(a1, a2) -- Line: 98; types: a1: userdata?, a2: userdata?
        local v1

        if a2 == nil then
            return nil
        end

        if a1 == nil then
            v1 = false
        elseif a2 ~= nil then
            v1 = true

            if a1 ~= a2 then
                v1 = a1:IsDescendantOf(a2)
            end
        else
            v1 = false
        end

        if not v1 then
            return nil
        end

        if (if a1 ~= nil then
            if not a1:IsA("ScrollingFrame") then a1:FindFirstAncestorWhichIsA("ScrollingFrame") else a1
        else
            nil)
            == nil then
            return nil
        end

        if v1 ~= a2 and not v1:IsDescendantOf(a2) then
            return nil
        end

        return v1
    end,
}