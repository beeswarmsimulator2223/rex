-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AppPageShell.AppPageShell.PullToRefreshSpinner
-- Decompile time: 11.49 ms

local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local AppPageShell = script:FindFirstAncestor("AppPageShell")
local Parent = AppPageShell.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local Otter = require(Parent.Otter)
local RobloxAppEvents = require(Parent.RobloxAppEvents)
local scrollToTop = require(AppPageShell.scrollToTop)
local View = Foundation.View
local Icon = Foundation.Icon
local FFlagAppPageShellScrollToTopFocus = (require(Parent.SharedFlags)).FFlagAppPageShellScrollToTopFocus

return React.memo(function(a1)
    -- Line: 41
    -- upvalues: React (val), Otter (val), RobloxAppEvents (val), FFlagAppPageShellScrollToTopFocus (val)
    -- upvalues: scrollToTop (val), UserInputService (val), RunService (val), View (val), Icon (val)
    -- types: a1: table
    local u4, u5 = React.useBinding(0)
    local u9, u10 = React.useBinding(0)
    local u14, u15 = React.useBinding(0)
    local u19, u20 = React.useBinding(0)
    local idle, idle_2 = React.useState("idle")
    local idle_3 = React.useRef("idle")
    local u33 = React.useRef(0)
    local u37 = React.useRef(0)
    local u41 = React.useRef(nil)

    if u41.current == nil then
        u41.current = Otter.createSingleMotor(0)
    end

    React.useEffect(
        function() -- Line: 64; upvalues: u41 (val), u10 (val), idle_3 (val), idle_2 (val)
            local current = u41.current
            local u5 = current:onStep(function(a1) -- Line: 67; upvalues: u10 (upval)
                u10(a1)
            end)
            local u9 = current:onComplete(function()
                -- Line: 70
                -- upvalues: idle_3 (upval), idle_2 (upval), u10 (upval)
                if idle_3.current ~= "tweenBack" then
                    return
                end

                idle_3.current = "idle"
                idle_2("idle")
                u10(0)
            end)

            return function() -- Line: 79; upvalues: u5 (val), u9 (val), current (val)
                u5()
                u9()
                current:destroy()
            end
        end,
        {}
    )

    local useCallback = React.useCallback
    local v1 = {a1.onRefresh}
    local u64 = useCallback(
        function()
            -- Line: 87
            -- upvalues: a1 (val), idle_3 (val), idle_2 (val), u37 (val), u41 (val), Otter (upval), u10 (val), u20 (val)
            if a1.onRefresh and idle_3.current == "idle" then
                idle_3.current = "refreshing"
                idle_2("refreshing")

                if not (-52 <= u37.current) then
                    u10(52)
                else
                    u41.current:setGoal(
                        (Otter.spring(
                            52,
                            {dampingRatio = 0.735, frequency = 1.95}
                        ))
                    )
                end

                local function onSettled()
                    -- Line: 108
                    -- upvalues: idle_3 (upval), idle_2 (upval), u20 (upval), u41 (upval), Otter (upval)
                    idle_3.current = "tweenBack"
                    idle_2("tweenBack")
                    u20(0)

                    u41.current:setGoal(
                        (Otter.spring(
                            0,
                            {dampingRatio = 0.735, frequency = 1.95, startingValue = 52}
                        ))
                    )
                end

                local success, err = pcall(a1.onRefresh)

                if not success then
                    onSettled()
                    return
                end

                if err and typeof(err) == "table" and err.andThen then
                    err:finally(onSettled)
                    return
                end

                onSettled()
            end
        end,
        v1
    )
    local useEffect_2 = React.useEffect
    local v2 = {u64, a1.appEventName, a1.scrollingFrameRef}

    useEffect_2(
        function()
            -- Line: 134
            -- upvalues: a1 (val), RobloxAppEvents (upval), FFlagAppPageShellScrollToTopFocus (upval)
            -- upvalues: scrollToTop (upval), u64 (val)
            if not a1.appEventName then
                return nil
            end

            local u8 = RobloxAppEvents.ReloadPage:connect(function(a1_2)
                -- Line: 139
                -- upvalues: a1 (upval), FFlagAppPageShellScrollToTopFocus (upval), scrollToTop (upval), u64 (upval)
                if a1_2 ~= a1.appEventName then
                    return
                end

                local current = a1.scrollingFrameRef.current

                if not current then
                    return
                end

                if current.CanvasPosition.Y == 0 then
                    u64()
                    return
                end

                if FFlagAppPageShellScrollToTopFocus then
                    scrollToTop(current)
                    return
                end

                current:ScrollToTop()
            end)

            return function() -- Line: 158; upvalues: u8 (val)
                u8:disconnect()
            end
        end,
        v2
    )

    if FFlagAppPageShellScrollToTopFocus then
        local useEffect_3 = React.useEffect
        v2 = {a1.scrollingFrameRef}

        useEffect_3(
            function() -- Line: 164; upvalues: UserInputService (upval), a1 (val), scrollToTop (upval)
                local u5 = UserInputService.StatusBarTapped:Connect(function()
                    -- Line: 165
                    -- upvalues: a1 (upval), scrollToTop (upval)
                    local current = a1.scrollingFrameRef.current

                    if current then
                        scrollToTop(current)
                    end
                end)
                return function() -- Line: 172; upvalues: u5 (val)
                    u5:Disconnect()
                end
            end,
            v2
        )
    end

    v2 = {u64}
    React.useEffect(
        function() -- Line: 179; upvalues: UserInputService (upval), u33 (val), u37 (val), idle_3 (val), u64 (val)
            local u5 = UserInputService.InputBegan:Connect(function(a1) -- Line: 180; upvalues: u33 (upval)
                if a1.UserInputType ~= Enum.UserInputType.Touch then
                    return
                end

                local v1 = u33
                v1.current = v1.current + 1
            end)
            local u11 = UserInputService.InputEnded:Connect(function(a1)
                -- Line: 187
                -- upvalues: u33 (upval), u37 (upval), idle_3 (upval), u64 (upval)
                if a1.UserInputType ~= Enum.UserInputType.Touch then
                    return
                end

                if 0 < u33.current then
                    local v1 = u33
                    v1.current = v1.current - 1
                end

                if 0 < u33.current then
                    return
                end

                if u37.current < -52 and idle_3.current == "idle" then
                    u64()
                end
            end)

            return function() -- Line: 206; upvalues: u5 (val), u11 (val)
                u5:Disconnect()
                u11:Disconnect()
            end
        end,
        v2
    )

    local useEffect_5 = React.useEffect
    v2 = {a1.scrollingFrameRef, a1.onRefresh}

    useEffect_5(
        function() -- Line: 213; upvalues: a1 (val), u37 (val), u5 (val)
            local scrollingFrameRef = a1.scrollingFrameRef

            if scrollingFrameRef then
                scrollingFrameRef = a1.scrollingFrameRef.current
            end

            if not scrollingFrameRef then
                return nil
            end

            local u14 = (scrollingFrameRef:GetPropertyChangedSignal("CanvasPosition")):Connect(function()
                -- Line: 219
                -- upvalues: a1 (upval), scrollingFrameRef (val), u37 (upval), u5 (upval)
                if not a1.onRefresh then
                    return
                end

                local Y = scrollingFrameRef.CanvasPosition.Y
                u37.current = Y

                u5(if not (Y < 0) then 0 else Y)
            end)

            return function() -- Line: 228; upvalues: u14 (val)
                u14:Disconnect()
            end
        end,
        v2
    )

    v2 = {idle}
    React.useEffect(
        function() -- Line: 234; upvalues: idle (val), RunService (upval), idle_3 (val), u15 (val), u20 (val)
            if idle == "idle" then
                return nil
            end

            local u2 = 0
            local u8 = RunService.RenderStepped:Connect(function(a1)
                -- Line: 240
                -- upvalues: u2 (ref), idle_3 (upval), u15 (upval), u20 (upval)
                u2 = u2 + a1

                if idle_3.current == "refreshing" then
                    u15(u2 * 540)
                    return
                end

                if idle_3.current == "tweenBack" then
                    u20(u2)
                end
            end)

            return function() -- Line: 249; upvalues: u8 (val)
                u8:Disconnect()
            end
        end,
        v2
    )

    return React.createElement(
        View,
        {
            BackgroundTransparency = 1,
            ZIndex = 2,
            Size = React.useMemo(
                function() -- Line: 255; upvalues: React (upval), u4 (val), u9 (val), idle_3 (val), u33 (val)
                    return (React.joinBindings({u4, u9})):map(function(a1)
                        -- Line: 256
                        -- upvalues: idle_3 (upval), u33 (upval)
                        local v1 = a1[1]
                        local v2 = a1[2]

                        if idle_3.current ~= "idle" then
                            if idle_3.current == "refreshing" then
                                return UDim2.new(1, 0, 0, (math.max(v2, 0)))
                            end

                            return UDim2.new(1, 0, 0, v2)
                        end

                        if u33.current ~= 0 and not (v1 >= 0) then
                            return UDim2.new(1, 0, 0, (math.min(52, (math.abs(v1)))))
                        end

                        return UDim2.new(1, 0, 0, 0)
                    end)
                end,
                {}
            ),
            GroupTransparency = React.useMemo(
                function()
                    -- Line: 291
                    -- upvalues: React (upval), u4 (val), u9 (val), u19 (val), idle_3 (val), u33 (val)
                    return (React.joinBindings({u4, u9, u19})):map(function(a1)
                        -- Line: 292
                        -- upvalues: idle_3 (upval), u33 (upval)
                        local v1 = a1[1]
                        local v2 = a1[2]
                        local v3 = a1[3]

                        if idle_3.current ~= "idle" then
                            if idle_3.current == "refreshing" then
                                if v2 < 52 then
                                    return (math.max(0, 1 - v2 / 52))
                                end

                                return 0
                            end

                            return (math.min(1, 2 * v3))
                        end

                        if u33.current ~= 0 and not (v1 >= 0) then
                            if v1 <= -52 then
                                return 0
                            end

                            return 1 - math.abs(v1) * 0.04
                        end

                        return 1
                    end)
                end,
                {}
            ),
            LayoutOrder = a1.LayoutOrder,
        },
        {
            Spinner = React.createElement(
                Icon,
                {
                    name = "two-arrows-spin-clockwise",
                    Rotation = React.useMemo(
                        function() -- Line: 273; upvalues: React (upval), u4 (val), u14 (val), idle_3 (val)
                            return (React.joinBindings({u4, u14})):map(function(a1)
                                -- Line: 274
                                -- upvalues: idle_3 (upval)
                                local v1 = a1[1]
                                local v2 = a1[2]

                                if idle_3.current ~= "idle" then
                                    if idle_3.current == "refreshing" then
                                        return v2
                                    end

                                    return 0
                                end

                                if not (v1 >= 0) and not (v1 <= -52) then
                                    return math.abs(v1) * 9.6 - 240
                                end

                                return 0
                            end)
                        end,
                        {}
                    ),
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Position = UDim2.fromScale(0.5, 0.5),
                }
            ),
        }
    )
end)