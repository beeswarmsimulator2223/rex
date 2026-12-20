-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.PYMKCarousel.PYMKCarousel.Components.useCallbackWhenVisible
-- Decompile time: 3.37 ms

local Parent = script:FindFirstAncestor("PYMKCarousel").Parent
local React = require(Parent.React)
local useSelector = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector
local useNavigationFocus = require(Parent.Navigation).useNavigationFocus
local FFlagEnableOnScreenAPIIntegration = require(Parent.SharedFlags).FFlagEnableOnScreenAPIIntegration
local useIsRouteOnScreen = if not FFlagEnableOnScreenAPIIntegration then
    nil
else
    require(Parent.RobloxAppNavigation).useIsRouteOnScreen
local u33 = game:DefineFastInt("HomePagePYMKPercentageOfViewPortToStartFetch", 25)

local function u34() -- Line: 28; upvalues: useSelector (val), React (val)
    local u2 = useSelector(function(a1) -- Line: 29
        return a1.ScreenSize
    end)
    local u5 = useSelector(function(a1) -- Line: 32
        return a1.TopBar.topBarHeight
    end)
    local u8 = useSelector(function(a1) -- Line: 35
        return a1.GlobalGuiInset
    end)

    return (React.useMemo(
        function() -- Line: 38; upvalues: u5 (val), u2 (val), u8 (val)
            return {
                min = Vector2.new(0, u5),
                max = Vector2.new(u2.X, u2.Y - u8.bottom),
            }
        end,
        {u5, u2, u8}
    ))
end

local function v1(a1, a2) -- Line: 48; upvalues: u33 (val); types: a1: table, a2: table?
    local current = a2 and a2.current

    if not current then
        return false
    end

    local Y = current.AbsolutePosition.Y
    local v1 = current.AbsolutePosition.Y + current.AbsoluteSize.Y
    local Y_2 = a1.min.Y
    local Y_3 = a1.max.Y
    local v2 = (Y_3 - Y_2) / 100 * u33
    local v3 = false

    if Y_2 - v2 < Y then
        v3 = v1 < Y_3 + v2
    end

    return v3
end

return function(a1)
    -- Line: 73
    -- upvalues: FFlagEnableOnScreenAPIIntegration (val), useIsRouteOnScreen (val), useNavigationFocus (val), u34 (val)
    -- upvalues: React (val), u33 (val)
    -- types: a1: table
    local elementRef = a1.elementRef
    local scrollViewPositionChangedSignal = a1.scrollViewPositionChangedSignal
    local callback = a1.callback
    local u8 = if not FFlagEnableOnScreenAPIIntegration then useNavigationFocus() else useIsRouteOnScreen()
    local u10 = u34()
    local v1 = {elementRef, scrollViewPositionChangedSignal, u8, u10}

    React.useEffect(
        function()
            -- Line: 82
            -- upvalues: u10 (val), elementRef (val), u33 (upval), u8 (val), callback (val)
            -- upvalues: scrollViewPositionChangedSignal (val)
            local v1
            local v2 = u10
            local v3 = elementRef
            local current = v3 and v3.current

            if current then
                local Y = current.AbsolutePosition.Y
                local v4 = current.AbsolutePosition.Y + current.AbsoluteSize.Y
                local Y_2 = v2.min.Y
                local Y_3 = v2.max.Y
                local v5 = (Y_3 - Y_2) / 100 * u33
                local v6 = false

                if Y_2 - v5 < Y then
                    v6 = v4 < Y_3 + v5
                end

                v1 = v6
            else
                v1 = false
            end

            if v1 and u8 then
                callback()
            end

            if scrollViewPositionChangedSignal then
                scrollViewPositionChangedSignal:connect(function()
                    -- Line: 88
                    -- upvalues: u10 (upval), elementRef (upval), u33 (upval), u8 (upval), callback (upval)
                    local v1
                    local v2 = u10
                    local v3 = elementRef
                    local current = v3 and v3.current

                    if current then
                        local Y = current.AbsolutePosition.Y
                        local v4 = current.AbsolutePosition.Y + current.AbsoluteSize.Y
                        local Y_2 = v2.min.Y
                        local Y_3 = v2.max.Y
                        local v5 = (Y_3 - Y_2) / 100 * u33
                        local v6 = false

                        if Y_2 - v5 < Y then
                            v6 = v4 < Y_3 + v5
                        end

                        v1 = v6
                    else
                        v1 = false
                    end

                    if v1 and u8 then
                        callback()
                    end
                end)
            end
        end,
        v1
    )
end