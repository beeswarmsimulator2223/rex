-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceCommon.AvatarExperienceCommon.Hooks.useArrowNavScrollBehavior
-- Decompile time: 11.43 ms

local AvatarExperienceCommon = script:FindFirstAncestor("AvatarExperienceCommon")
local RunService = game:GetService("RunService")
local Parent = AvatarExperienceCommon.Parent
local Otter = require(Parent.Otter)
local React = require(Parent.React)
local Constants = require(AvatarExperienceCommon.Constants)
local u20 = {dampingRatio = 1, frequency = 3.5}

return function(a1)
    -- Line: 42
    -- upvalues: React (val), Otter (val), Constants (val), u20 (val), RunService (val)
    -- types: a1: table
    local u4 = React.useRef(nil)
    local u8 = React.useRef(nil)
    local u12 = React.useRef(0)

    if a1.defaultUseProps then
        if a1.defaultUseProps.buttonRefs ~= nil then
            if a1.defaultUseProps.buttonWidth ~= nil then
                error("Cannot set both buttonWidth and buttonRefs")
            end

            if a1.defaultUseProps.numButtons ~= nil then
                error("Cannot set both numButtons and buttonRefs")
            end
        end

        if a1.defaultUseProps.buttonWidth ~= nil and a1.defaultUseProps.numButtons == nil then
            error("If setting buttonWidth must also set numButtons")
        end

        if a1.defaultUseProps.buttonWidth == nil and a1.defaultUseProps.numButtons ~= nil then
            error("If setting numButtons must also set buttonWidth")
        end

        if a1.defaultUseProps.buttonRefs == nil
            and a1.defaultUseProps.buttonWidth == nil
            and a1.defaultUseProps.numButtons == nil then
            error("Must set either buttonRefs or (buttonWidth and numButtons)")
        end
    end

    local function getNewCanvasPosition(a1_2) -- Line: 86; upvalues: a1 (val); types: a1_2: number
        return a1.defaultUseProps.scrollingFrameRef.current.CanvasPosition
            + Vector2.new(a1_2, 0)
    end

    local function setMotor(a1_2) -- Line: 91; upvalues: u8 (val), Otter (upval), a1 (val); types: a1_2: number
        if u8.current then
            u8.current:destroy()
        end

        u8.current = Otter.createSingleMotor(a1_2)

        if u8.current then
            u8.current:onStep(function(a1_2) -- Line: 97; upvalues: a1 (upval); types: a1_2: number
                a1.defaultUseProps.updateCanvasPosition(Vector2.new(a1_2, 0))
            end)

            u8.current:onComplete(function(a1_2) -- Line: 100; upvalues: a1 (upval); types: a1_2: number
                a1.defaultUseProps.updateCanvasPosition(Vector2.new(a1_2, 0))
            end)
        end
    end

    local function getScrollToLocation(a1_2)
        -- Line: 106
        -- upvalues: a1 (val), Constants (upval)
        -- types: a1_2: string
        local X, v1, v2, v3, v4, v5
        local v6 = {}
        local buttonRefs = a1.defaultUseProps.buttonRefs
        local buttonWidth = a1.defaultUseProps.buttonWidth
        local numButtons = a1.defaultUseProps.numButtons

        if not buttonWidth then
            if buttonRefs then
                v2 = nil
                v3 = nil

                for i, j in buttonRefs, v2, v3 do
                    if j and j.current then
                        X = j.current.Size.X.Offset or 0

                        if X == 0 then
                            X = j.current.AbsoluteSize.X
                        end

                        table.insert(v6, X)
                    end
                end
            end
        elseif numButtons then
            v6 = table.create(numButtons, buttonWidth)
        elseif buttonRefs then
            v2 = nil
            v3 = nil

            for k, n in buttonRefs, v2, v3 do
                if n and n.current then
                    X = n.current.Size.X.Offset or 0

                    if X == 0 then
                        X = n.current.AbsoluteSize.X
                    end

                    table.insert(v6, X)
                end
            end
        end

        local current = a1.defaultUseProps.scrollingFrameRef.current
        local buttonPadding = a1.defaultUseProps.buttonPadding

        if a1_2 == Constants.NAVIGATION_DIRECTION.IS_LEFT then
            v4 = 0

            for i8, i9 in v6 do
                if not (v4 + i9 + buttonPadding <= current.CanvasPosition.X) then
                    break
                end

                v4 = v4 + i9 + buttonPadding
            end

            v5 = v4
            v1 = 0

            for i10, i11 in v6 do
                if not (v1 + i11 + buttonPadding <= current.AbsoluteSize.X * 0.8) then
                    break
                end

                v1 = v1 + i11 + buttonPadding
                v5 = v5 - i11 - buttonPadding
            end

            return (math.max(0, v5))
        end

        v4 = 0

        for m, i5 in v6 do
            if not (v4 + i5 + buttonPadding <= current.CanvasPosition.X) then
                break
            end

            v4 = v4 + i5 + buttonPadding
        end

        v5 = v4
        v1 = 0

        for i6, i7 in v6 do
            if not (v1 + i7 + buttonPadding <= current.AbsoluteSize.X * 0.8) then
                break
            end

            v1 = v1 + i7 + buttonPadding
            v5 = v5 + i7 + buttonPadding
        end

        return v5
    end

    local function getGoal(a1)
        -- Line: 193
        -- upvalues: Otter (upval), getScrollToLocation (val), u20 (upval)
        -- types: a1: string
        return Otter.spring(getScrollToLocation(a1), u20)
    end

    local function onPressHoldInputBegan(a1_2, a2)
        -- Line: 197
        -- upvalues: u12 (val), u4 (val), RunService (upval), Constants (upval), a1 (val)
        -- types: a2: string
        if a1_2.UserInputState ~= Enum.UserInputState.Begin then
            return
        end

        u12.current = tick()

        if u4.current then
            u4.current:Disconnect()

            u4.current = nil
        end

        u4.current = RunService.RenderStepped:Connect(function(a1_2)
            -- Line: 203
            -- upvalues: u12 (upval), Constants (upval), a2 (val), a1 (upval)
            local v1 = tick() - u12.current
            local v2 = (if a2 ~= Constants.NAVIGATION_DIRECTION.IS_LEFT then 1 else -1) * 500
                * a1_2
                * v1 ^ 2
            local v3 = a1.defaultUseProps.scrollingFrameRef.current.CanvasPosition
                + (Vector2.new(v2, 0))

            a1.defaultUseProps.updateCanvasPosition(v3)
        end)
    end

    local function onPressHoldInputEnded(a1_2, a2)
        -- Line: 212
        -- upvalues: a1 (val), u12 (val), u8 (val), setMotor (val), getGoal (val), Otter (upval), u4 (val)
        -- types: a2: string
        if a1_2.UserInputState ~= Enum.UserInputState.End then
            return
        end

        local current = a1.defaultUseProps.scrollingFrameRef.current

        if tick() - u12.current <= 0.5 then
            if u8.current then
                u8.current:destroy()
            end

            setMotor(current.CanvasPosition.X)

            if u8.current then
                u8.current:setGoal((getGoal(a2)))
            end
        elseif u8.current then
            u8.current:setGoal((Otter.instant(current.CanvasPosition.X)))
        end

        if u4.current then
            u4.current:Disconnect()

            u4.current = nil
        end
    end

    React.useEffect(
        function() -- Line: 248; upvalues: a1 (val), setMotor (val), u4 (val), u8 (val)
            if a1.defaultUseProps then
                setMotor(0)
            end

            return function() -- Line: 254; upvalues: u4 (upval), u8 (upval)
                if u4.current then
                    u4.current:Disconnect()

                    u4.current = nil
                end

                if u8.current then
                    u8.current:destroy()

                    u8.current = nil
                end
            end
        end,
        {}
    )

    return {
        holdConnRef = u4,
        motorRef = u8,
        timeOfInputBeganRef = u12,
        handleInputBegan = function(a1_2, a2) -- Line: 233; upvalues: a1 (val), onPressHoldInputBegan (val)
            local onPressHoldInputBegan_2 = a1.onPressHoldInputBegan or onPressHoldInputBegan

            if onPressHoldInputBegan_2 then
                onPressHoldInputBegan_2(a2, a1.navDirection or "")
            end
        end,
        handleInputEnded = function(a1_2, a2) -- Line: 240; upvalues: a1 (val), onPressHoldInputEnded (val)
            local onPressHoldInputEnded_2 = a1.onPressHoldInputEnded or onPressHoldInputEnded

            if onPressHoldInputEnded_2 then
                onPressHoldInputEnded_2(a2, a1.navDirection or "")
            end
        end,
        disconnectHoldConn = function() -- Line: 79; upvalues: u4 (val)
            if u4.current then
                u4.current:Disconnect()

                u4.current = nil
            end
        end,
    }
end