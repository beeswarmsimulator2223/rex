-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.VerticalPager.pagerNavigation
-- Decompile time: 1.75 ms

local u0 = {
    [Enum.KeyCode.Up] = "VerticalPagerPrevious",
    [Enum.KeyCode.PageUp] = "VerticalPagerPrevious",
    [Enum.KeyCode.Down] = "VerticalPagerNext",
    [Enum.KeyCode.PageDown] = "VerticalPagerNext",
}
local u9 = {
    [Enum.KeyCode.DPadUp] = "VerticalPagerPrevious",
    [Enum.KeyCode.DPadDown] = "VerticalPagerNext",
}

return {
    PREVIOUS_EVENT = "VerticalPagerPrevious",
    NEXT_EVENT = "VerticalPagerNext",
    KEYBOARD_KEY_EVENTS = u0,
    DPAD_KEY_EVENTS = u9,
    buildEventMap = function(a1, a2) -- Line: 40; upvalues: u9 (val), u0 (val); types: a1: boolean, a2: string
        if not a1 then
            return {}
        end

        local v1 = table.clone(u9)

        if a2 == "focused" then
            for i, j in u0 do
                v1[i] = j
            end
        end

        return v1
    end,
    thumbstickDirection = function(a1, a2) -- Line: 59; types: a1: number, a2: number
        if math.abs(a1) < a2 then
            return nil
        end

        if a2 <= a1 then
            return "previous"
        end

        return "next"
    end,
    shouldTrackDrag = function(a1, a2) -- Line: 77; types: a1: boolean, a2: boolean
        if not a1 then
            return true
        end

        return a2
    end,
    resolveWheelGesture = function(a1, a2, a3) -- Line: 99; types: a1: number, a2: number, a3: number
        return a3 <= a1 - a2, a1
    end,
}