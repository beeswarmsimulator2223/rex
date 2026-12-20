-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CapturesInExperience.CapturesInExperience.Hooks.useCarouselController
-- Decompile time: 28.01 ms

local Parent_2 = script.Parent.Parent
local Parent = Parent_2.Parent
local ContextActionService = game:GetService("ContextActionService")
local RunService = game:GetService("RunService")
local UserGameSettings = UserSettings():GetService("UserGameSettings")
local UserInputService = game:GetService("UserInputService")
local Otter = require(Parent.Otter)
local React = require(Parent.React)
local ReactUtils = require(Parent.ReactUtils)
local Responsive = require(Parent.Responsive)
local RoactUtils = require(Parent.RoactUtils)
local SocialCommon = require(Parent.SocialCommon)
local useAnalytics = require(Parent_2.Analytics.useAnalytics)
local useBinding = React.useBinding
local useEffectOnce = RoactUtils.Hooks.useEffectOnce
local useEventConnection = ReactUtils.useEventConnection
local useIsHovered = SocialCommon.Hooks.useIsHovered
local useIsTouchDown = SocialCommon.Hooks.useIsTouchDown
local useLastInput = Responsive.useLastInput
local EventNames = require(Parent_2.Analytics.EventNames)
local getClosestItemToCenter = require(Parent_2.Utils.getClosestItemToCenter)
local FFlagUseMediaPlayerInCarousel = (require(Parent.SharedFlags)).FFlagUseMediaPlayerInCarousel
local u68 = {dampingRatio = 1, frequency = 4}

local function isWithinEpsilon(a1, a2, a3) -- Line: 75; types: a1: number, a2: number, a3: number
    return math.abs(a1 - a2) < a3
end

local function createController(a1, a2, a3)
    -- Line: 79
    -- upvalues: Otter (val), u68 (val), UserGameSettings (val), getClosestItemToCenter (val), RunService (val)
    -- types: a1: table
    local u3 = nil
    local u4 = false
    local u5 = nil
    local u6 = false
    local u7 = 0
    local u8 = false

    local function resetMotor(a1_2, a2, a3)
        -- Line: 111
        -- upvalues: u5 (ref), Otter (upval), u4 (ref), u7 (ref), a1 (val)
        -- types: a1_2: number, a2: function?, a3: function?
        if u5 then
            u5:destroy()

            u5 = nil
        end

        local u13 = Otter.createSingleMotor(a1_2)
        u5 = u13

        u13:onStep(function(a1_3)
            -- Line: 123
            -- upvalues: u5 (upval), u13 (val), u4 (upval), u7 (upval), a2 (val), a1_2 (val), a1 (upval)
            if u5 ~= u13 then
                u13:destroy()
                return
            end

            if u4 then
                u13:destroy()

                u5 = nil

                return
            end

            local v1 = if not ((math.abs(a1_3 - u7)) < 0.5) then a1_3 else u7

            if a2 and a2(a1_2, v1) then
                return
            end

            if a1.current then
                a1.current.CanvasPosition = Vector2.new(v1, 0)
            end
        end)

        if a3 then
            u13:onComplete(a3)
        end

        u13:start()
    end

    local function setGoal(a1, a2, a3)
        -- Line: 156
        -- upvalues: u5 (ref), u7 (ref), Otter (upval), u68 (upval)
        -- types: a1: userdata, a2: number, a3: boolean
        if not u5 then
            return
        end

        assert(u5 ~= nil, "setGoal called before resetMotor")

        u7 = a1.X * (a2 - 1)

        if a3 then
            local v1 = u7
            u5:setGoal((Otter.instant(v1)))

            return
        end

        local v2 = u68
        u5:setGoal((Otter.spring(u7, v2)))
    end

    local v1 = {
        carouselRef = a1,
        getWasTouched = function() -- Line: 91; upvalues: u8 (ref)
            return u8
        end,
        getIsNavigationLocked = function() -- Line: 100; upvalues: u6 (ref)
            return u6
        end,
        handleDeleteTransition = function(a1_2, a2_2, a3, a4, a5, a6)
            -- Line: 171
            -- upvalues: a1 (val), a2 (val), u4 (ref), u8 (ref), u6 (ref), resetMotor (val), setGoal (val)
            -- upvalues: UserGameSettings (upval), Otter (upval), u5 (ref), u7 (ref)
            -- types: a1_2: function, a2_2: function, a3: userdata, a4: number, a5: boolean, a6: function
            local current = a1.current
            local current_2 = a2.current

            if current and current_2 then
                local v1
                assert(current ~= nil, "carousel should exist")
                assert(current_2 ~= nil, "selectedItem should exist")

                local ScrollingEnabled = current.ScrollingEnabled
                current.ScrollingEnabled = false
                u4 = false
                u8 = false
                u6 = true

                local function handleDeleteImagesFadeIn()
                    -- Line: 216
                    -- upvalues: a2_2 (val), a4 (val), resetMotor (upval), current (val), a6 (val), current_2 (val)
                    -- upvalues: Otter (upval), a1_2 (val), u6 (upval), ScrollingEnabled (val), a3 (val), u5 (upval)
                    -- upvalues: u7 (upval)
                    if not a2_2 then
                        return
                    end

                    assert(a2_2 ~= nil, "setPostDeletionItemBinding should exist")

                    resetMotor(
                        current.CanvasPosition.X,
                        function(a1, a2) -- Line: 221; upvalues: a4 (upval); types: a2: number
                            return a4 == 1
                        end,
                        function()
                            -- Line: 225
                            -- upvalues: a6 (upval), current_2 (upval), Otter (upval), a1_2 (upval), a2_2 (upval)
                            -- upvalues: u6 (upval), current (upval), ScrollingEnabled (upval)
                            a6()

                            current_2.Visible = false
                            local v1 = Otter.createSingleMotor(0)

                            v1:onStep(function(a1) -- Line: 229; upvalues: a1_2 (upval), a2_2 (upval)
                                a1_2(a1)
                                a2_2(1)
                            end)

                            v1:onComplete(function()
                                -- Line: 233
                                -- upvalues: u6 (upval), current (upval), ScrollingEnabled (upval)
                                u6 = false
                                current.ScrollingEnabled = ScrollingEnabled
                            end)

                            v1:setGoal(
                                (Otter.spring(
                                    1,
                                    {frequency = 2}
                                ))
                            )
                        end
                    )

                    local v1 = a4 - 1

                    if not u5 then
                        return
                    end

                    assert(u5 ~= nil, "setGoal called before resetMotor")

                    u7 = a3.X * (v1 - 1)
                    local v2 = u7

                    u5:setGoal((Otter.instant(v2)))
                end

                local v2 = Otter.createSingleMotor(1)

                v2:onStep(a1_2)

                if not UserGameSettings.ReducedMotion then
                    v1 = 4
                    v2:onComplete(function()
                        -- Line: 194
                        -- upvalues: a3 (val), current_2 (val), a4 (val), resetMotor (upval), current (val), a6 (val)
                        -- upvalues: a1_2 (val), u6 (upval), ScrollingEnabled (val), setGoal (upval), a5 (val)
                        -- upvalues: UserGameSettings (upval)
                        resetMotor(
                            current.CanvasPosition.X,
                            function(a1, a2)
                                -- Line: 195
                                -- upvalues: a3 (upval), current_2 (upval), a4 (upval)
                                -- types: a1: number, a2: number
                                local v1 = math.abs(a1 - a2)
                                local v2 = math.round(a3.X - v1)
                                current_2.Size = UDim2.fromOffset(v2, a3.Y)

                                return a4 == 1
                            end,
                            function()
                                -- Line: 205
                                -- upvalues: a6 (upval), current_2 (upval), a1_2 (upval), u6 (upval), current (upval)
                                -- upvalues: ScrollingEnabled (upval)
                                a6()

                                current_2.Visible = false
                                a1_2(1)

                                u6 = false
                                current.ScrollingEnabled = ScrollingEnabled
                            end
                        )

                        local v1 = setGoal
                        local v2 = a4 - 1
                        local ReducedMotion = a5 or UserGameSettings.ReducedMotion

                        v1(a3, v2, ReducedMotion)
                    end)
                else
                    v1 = 6
                    v2:onComplete(function()
                        -- Line: 243
                        -- upvalues: a2_2 (val), Otter (upval), handleDeleteImagesFadeIn (val)
                        if not a2_2 then
                            return
                        end

                        assert(a2_2 ~= nil, "setPostDeletionItemBinding should exist")

                        local v1 = Otter.createSingleMotor(1)
                        v1:onStep(a2_2)
                        v1:onComplete(handleDeleteImagesFadeIn)

                        v1:setGoal(
                            (Otter.spring(
                                0,
                                {frequency = 6}
                            ))
                        )
                    end)
                end

                v2:setGoal(
                    (Otter.spring(
                        0,
                        {frequency = v1}
                    ))
                )
            end
        end,
        handleInertialMove = function(a1_2, a2)
            -- Line: 267
            -- upvalues: a1 (val), u4 (ref), getClosestItemToCenter (upval), u5 (ref), Otter (upval), u7 (ref)
            -- upvalues: u68 (upval), u3 (ref), RunService (upval), a3 (val)
            -- types: a1_2: userdata, a2: number
            local current = a1.current

            if not u4 and current then
                assert(current ~= nil, "carousel should not be nil")

                local u17 = -current:GetSampledInertialVelocity().X
                current:ClearInertialScrolling()

                local v1, v2 = getClosestItemToCenter(a1_2, current)

                if (math.abs(u17)) < 60 and v1 == a2 then
                    if v2 > 0.5 then
                        local X = current.CanvasPosition.X

                        if u5 then
                            u5:destroy()

                            u5 = nil
                        end

                        local u45 = Otter.createSingleMotor(X)
                        u5 = u45
                        local u46 = nil

                        u45:onStep(function(a1_2)
                            -- Line: 123
                            -- upvalues: u5 (upval), u45 (val), u4 (upval), u7 (upval), u46 (val), X (val), a1 (upval)
                            if u5 ~= u45 then
                                u45:destroy()
                                return
                            end

                            if u4 then
                                u45:destroy()

                                u5 = nil

                                return
                            end

                            local v1 = if not ((math.abs(a1_2 - u7)) < 0.5) then a1_2 else u7

                            if u46 and u46(X, v1) then
                                return
                            end

                            if a1.current then
                                a1.current.CanvasPosition = Vector2.new(v1, 0)
                            end
                        end)

                        u45:start()

                        if u5 then
                            assert(u5 ~= nil, "setGoal called before resetMotor")

                            u7 = a1_2.X * (a2 - 1)
                            local v3 = u68

                            u5:setGoal((Otter.spring(u7, v3)))
                        end
                    end

                    return
                end

                if u3 then
                    u3:Disconnect()

                    u3 = nil
                end

                u3 = RunService.RenderStepped:Connect(function(a1_3)
                    -- Line: 297
                    -- upvalues: a1 (upval), u4 (upval), u3 (upval), getClosestItemToCenter (upval), a1_2 (val)
                    -- upvalues: u17 (ref), a2 (val), u5 (upval), Otter (upval), u7 (upval), u68 (upval), a3 (upval)
                    local current = a1.current

                    if current and not u4 then
                        assert(current ~= nil, "carousel should not be nil")

                        local v1, v2 = getClosestItemToCenter(a1_2, current)

                        if not ((math.abs(u17)) < 60) then
                            current.CanvasPosition = current.CanvasPosition
                                + Vector2.new(u17 * a1_3, 0)
                            local v3 = math.max(v2 / (a1_2.X / 2) * 1.25, 0.85)
                            local v4 = if not ((math.abs(u17)) < 120) then v3 * 0.95 else 0.7
                            u17 = u17 * v4 ^ (a1_3 / 0.016666666666666666)

                            return
                        end

                        assert(u3 ~= nil, "handleInertialMoveConn should exist")
                        u3:Disconnect()

                        u3 = nil

                        if v1 ~= a2 then
                            a3(v1)
                            return
                        end

                        local X = current.CanvasPosition.X

                        if u5 then
                            u5:destroy()

                            u5 = nil
                        end

                        local u47 = Otter.createSingleMotor(X)
                        u5 = u47
                        local u48 = nil

                        u47:onStep(function(a1_2)
                            -- Line: 123
                            -- upvalues: u5 (upval), u47 (val), u4 (upval), u7 (upval), u48 (val), X (val), a1 (upval)
                            if u5 ~= u47 then
                                u47:destroy()
                                return
                            end

                            if u4 then
                                u47:destroy()

                                u5 = nil

                                return
                            end

                            local v1 = if not ((math.abs(a1_2 - u7)) < 0.5) then a1_2 else u7

                            if u48 and u48(X, v1) then
                                return
                            end

                            if a1.current then
                                a1.current.CanvasPosition = Vector2.new(v1, 0)
                            end
                        end)

                        u47:start()

                        if not u5 then
                            return
                        end

                        assert(u5 ~= nil, "setGoal called before resetMotor")

                        u7 = a1_2.X * (a2 - 1)
                        local v5 = u68

                        u5:setGoal((Otter.spring(u7, v5)))

                        return
                    end

                    assert(u3 ~= nil, "handleInertialMoveConn should exist")
                    u3:Disconnect()

                    u3 = nil
                end)
            end
        end,
        onInputBegan = function(a1, a2) -- Line: 343; upvalues: u6 (ref), u4 (ref), u8 (ref); types: a1: userdata, a2: userdata
            if u6 then
                return
            end

            if a2.UserInputType == Enum.UserInputType.Touch then
                u4 = true
                u8 = true
            end
        end,
        resetMotor = resetMotor,
        resetTouchState = function() -- Line: 95; upvalues: u4 (ref), u8 (ref)
            u4 = false
            u8 = false
        end,
        setGoal = setGoal,
        setIsNavigationLocked = function(a1) -- Line: 104; upvalues: u4 (ref), u8 (ref), u6 (ref); types: a1: boolean
            if a1 == true then
                u4 = false
                u8 = false
            end

            u6 = a1
        end,
    }

    v1.resetMotor(0)

    return v1
end

return function(a1, a2, a3)
    -- Line: 372
    -- upvalues: useAnalytics (val), useBinding (val), React (val), useIsHovered (val), useIsTouchDown (val)
    -- upvalues: useLastInput (val), createController (val), UserGameSettings (val), useEffectOnce (val)
    -- upvalues: getClosestItemToCenter (val), useEventConnection (val), UserInputService (val)
    -- upvalues: ContextActionService (val), EventNames (val), FFlagUseMediaPlayerInCarousel (val)
    -- types: a1: userdata, a2: number, a3: function
    local u4 = useAnalytics()
    local v1, u8 = useBinding(1)
    local v2, u12 = useBinding(1)
    local u16 = React.useRef(nil)
    local u18, u19, u20 = useIsHovered()
    local u22 = useIsTouchDown()
    local v3 = React.useRef(nil)
    local u28 = useLastInput()
    local v4 = React.useRef(nil)

    if v4.current == nil then
        v4.current = createController(u16, v3, a3)
    end

    local current = v4.current
    assert(current ~= nil, "carouselController should exist")

    local v5 = {a2}
    React.useEffect(
        function() -- Line: 392; upvalues: u16 (val), UserGameSettings (upval), current (val), a1 (val), a2 (val)
            local current_2 = u16.current

            if not current_2 then
                return
            end

            assert(current_2 ~= nil, "carousel should exist")

            local v1 = false

            if UserGameSettings.ReducedMotion then
                v1 = true
            end

            current.resetMotor(current_2.CanvasPosition.X)
            current.setGoal(a1, a2, v1)
        end,
        v5
    )

    v5 = a2 ~= nil
    useEffectOnce(
        function() -- Line: 410; upvalues: current (val), a1 (val), a2 (val)
            current.setGoal(a1, a2, true)
        end,
        v5
    )

    v5 = {a1}
    React.useEffect(
        function() -- Line: 416; upvalues: current (val), a1 (val), a2 (val)
            current.setGoal(a1, a2, true)
        end,
        v5
    )

    v5 = {u22}
    React.useEffect(
        function() -- Line: 421; upvalues: u22 (val), current (val), a1 (val), a2 (val)
            if not u22 and current.getWasTouched() then
                current.resetTouchState()
                current.handleInertialMove(a1, a2)
            end
        end,
        v5
    )

    v5 = {u18, a1}
    useEventConnection(
        UserInputService.PointerAction,
        (React.useCallback(
            function(a1_2)
                -- Line: 428
                -- upvalues: u16 (val), current (val), getClosestItemToCenter (upval), a1 (val), u18 (val), a3 (val)
                -- types: a1_2: number
                local current_2 = u16.current

                if not current_2 then
                    return
                end

                assert(current_2 ~= nil, "carousel should exist")

                if current.getIsNavigationLocked() then
                    return
                end

                local v1 = getClosestItemToCenter(a1, current_2)

                if u18 and a1_2 > 0 then
                    a3(v1 - 1)
                    return
                end

                if u18 and a1_2 < 0 then
                    a3(v1 + 1)
                end
            end,
            v5
        ))
    )

    useEventConnection(
        UserInputService.TouchSwipe,
        (React.useCallback(
            function(a1_2)
                -- Line: 449
                -- upvalues: UserGameSettings (upval), u16 (val), current (val), getClosestItemToCenter (upval)
                -- upvalues: a1 (val), a3 (val)
                if not UserGameSettings.ReducedMotion then
                    return
                end

                local current_2 = u16.current

                if not current_2 then
                    return
                end

                assert(current_2 ~= nil, "carousel should exist")

                if current.getIsNavigationLocked() then
                    return
                end

                local v1 = getClosestItemToCenter(a1, current_2)

                if a1_2 == Enum.SwipeDirection.Left then
                    a3(v1 + 1)
                    return
                end

                if a1_2 == Enum.SwipeDirection.Right then
                    a3(v1 - 1)
                end
            end,
            {}
        ))
    )

    React.useEffect(
        function()
            -- Line: 473
            -- upvalues: ContextActionService (upval), u16 (val), current (val), u4 (val), EventNames (upval)
            -- upvalues: getClosestItemToCenter (upval), a1 (val), a3 (val)
            local v1 = ContextActionService
            local Left = Enum.KeyCode.Left
            local Right = Enum.KeyCode.Right

            v1:BindCoreAction(
                "CapturesCarouselNavigateShortcutAction",
                function(a1_2, a2, a3_2)
                    -- Line: 474
                    -- upvalues: u16 (upval), current (upval), u4 (upval), EventNames (upval)
                    -- upvalues: getClosestItemToCenter (upval), a1 (upval), a3 (upval)
                    local current_2 = u16.current

                    if not current_2 then
                        return
                    end

                    assert(current_2 ~= nil, "carousel should exist")

                    if current.getIsNavigationLocked() then
                        return
                    end

                    if a2 == Enum.UserInputState.End then
                        u4.fireEvent(EventNames.CapturesCarouselNavigatedByKeyboard)

                        local v1 = getClosestItemToCenter(a1, current_2)

                        if a3_2.KeyCode == Enum.KeyCode.Left then
                            a3(v1 - 1)
                            return
                        end

                        if a3_2.KeyCode == Enum.KeyCode.Right then
                            a3(v1 + 1)
                        end
                    end
                end,
                false,
                Left,
                Right
            )

            return function() -- Line: 496; upvalues: ContextActionService (upval)
                ContextActionService:UnbindCoreAction("CapturesCarouselNavigateShortcutAction")
            end
        end,
        {}
    )

    local useCallback_3 = React.useCallback
    local v6 = {current.onInputBegan, u19}
    v5 = useCallback_3(
        function(a1, a2)
            -- Line: 501
            -- upvalues: current (val), UserGameSettings (upval), u19 (val)
            -- types: a1: userdata, a2: userdata
            if current.getIsNavigationLocked() then
                return
            end

            if UserGameSettings.ReducedMotion then
                u19(a1, a2)
                return
            end

            current.onInputBegan(a1, a2)
            u19(a1, a2)
        end,
        v6
    )
    local v7 = {u20}
    local v8 = {a1, a2, u8}

    return {
        carouselInputBegan = v5,
        carouselInputEnded = React.useCallback(
            function(a1, a2)
                -- Line: 515
                -- upvalues: FFlagUseMediaPlayerInCarousel (upval), u28 (val), current (val), u20 (val)
                -- types: a1: userdata, a2: userdata
                if FFlagUseMediaPlayerInCarousel and u28 == "Touch" and not current.getWasTouched() then
                    current.onInputBegan(a1, a2)
                end

                u20(a1, a2)
            end,
            v7
        ),
        carouselRef = u16,
        deleteSelectedItem = React.useCallback(
            function(a1_2) -- Line: 522; upvalues: current (val), u8 (val), u12 (val), a1 (val), a2 (val)
                current.handleDeleteTransition(u8, u12, a1, a2, false, a1_2)
            end,
            v8
        ),
        postDeletionItemBinding = v2,
        selectedItemFadeOutBinding = v1,
        selectedItemRef = v3,
        setIsNavigationLocked = current.setIsNavigationLocked,
    }
end