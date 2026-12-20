-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GamePlayButton.GamePlayButton.usePlayOnReleaseAfterUnmount
-- Decompile time: 8.57 ms

local Parent = (script:FindFirstAncestor("GamePlayButton")).Parent
local UserInputService = game:GetService("UserInputService")
local React = require(Parent.React)
local PressCaptureUtils = require(script.Parent.PressCaptureUtils)
local isPointInsideBounds = PressCaptureUtils.isPointInsideBounds
local getInputPosition = PressCaptureUtils.getInputPosition
local isPressInput = PressCaptureUtils.isPressInput

local function disconnectGlobalInputEnded(a1) -- Line: 21; types: a1: table
    if a1.inputEndedConnection then
        a1.inputEndedConnection:Disconnect()

        a1.inputEndedConnection = nil
    end
end

local function disconnectInstanceListeners(a1) -- Line: 28; types: a1: table
    if a1.destroyingConnection then
        a1.destroyingConnection:Disconnect()

        a1.destroyingConnection = nil
    end

    if a1.instanceInputEndedConnection then
        a1.instanceInputEndedConnection:Disconnect()

        a1.instanceInputEndedConnection = nil
    end
end

local function clearPressTracking(a1) -- Line: 39; types: a1: table
    a1.isPressed = false
    a1.boundsPosition = nil
    a1.boundsSize = nil

    if a1.destroyingConnection then
        a1.destroyingConnection:Disconnect()

        a1.destroyingConnection = nil
    end

    if a1.instanceInputEndedConnection then
        a1.instanceInputEndedConnection:Disconnect()

        a1.instanceInputEndedConnection = nil
    end
end

local function disconnectAllPressCapture(a1) -- Line: 46; types: a1: table
    a1.isPressed = false
    a1.boundsPosition = nil
    a1.boundsSize = nil

    if a1.destroyingConnection then
        a1.destroyingConnection:Disconnect()

        a1.destroyingConnection = nil
    end

    if a1.instanceInputEndedConnection then
        a1.instanceInputEndedConnection:Disconnect()

        a1.instanceInputEndedConnection = nil
    end

    if a1.inputEndedConnection then
        a1.inputEndedConnection:Disconnect()

        a1.inputEndedConnection = nil
    end
end

return function(a1)
    -- Line: 51
    -- upvalues: React (val), getInputPosition (val), isPointInsideBounds (val), UserInputService (val)
    -- upvalues: isPressInput (val)
    -- types: a1: function
    local u4 = React.useRef(a1)
    u4.current = a1
    local u8 = React.useRef({isPressed = false})
    local u12 = React.useRef(nil)
    local u16 = React.useRef(nil)
    local u20 = React.useRef(false)
    local u25 = React.useCallback(
        function() -- Line: 72; upvalues: u8 (val), u20 (val), u4 (val)
            local current = u8.current

            if not current.isPressed then
                u20.current = false
                u20.current = true
                current.isPressed = false
                current.boundsPosition = nil
                current.boundsSize = nil

                if current.destroyingConnection then
                    current.destroyingConnection:Disconnect()

                    current.destroyingConnection = nil
                end

                if current.instanceInputEndedConnection then
                    current.instanceInputEndedConnection:Disconnect()

                    current.instanceInputEndedConnection = nil
                end

                if current.inputEndedConnection then
                    current.inputEndedConnection:Disconnect()

                    current.inputEndedConnection = nil
                end

                u4.current()

                return
            end

            if u20.current then
                return
            end

            u20.current = true
            current.isPressed = false
            current.boundsPosition = nil
            current.boundsSize = nil

            if current.destroyingConnection then
                current.destroyingConnection:Disconnect()

                current.destroyingConnection = nil
            end

            if current.instanceInputEndedConnection then
                current.instanceInputEndedConnection:Disconnect()

                current.instanceInputEndedConnection = nil
            end

            if current.inputEndedConnection then
                current.inputEndedConnection:Disconnect()

                current.inputEndedConnection = nil
            end

            u4.current()
        end,
        {}
    )
    local v1 = {u25}
    local u31 = React.useCallback(
        function(a1)
            -- Line: 87
            -- upvalues: u8 (val), getInputPosition (upval), isPointInsideBounds (upval), u25 (val)
            -- types: a1: userdata
            local current = u8.current

            if current.isPressed and current.boundsPosition and current.boundsSize then
                local v1 = getInputPosition(a1)

                if isPointInsideBounds(v1, current.boundsPosition, current.boundsSize) then
                    u25()
                    return
                end

                current.isPressed = false
                current.boundsPosition = nil
                current.boundsSize = nil

                if current.destroyingConnection then
                    current.destroyingConnection:Disconnect()

                    current.destroyingConnection = nil
                end

                if current.instanceInputEndedConnection then
                    current.instanceInputEndedConnection:Disconnect()

                    current.instanceInputEndedConnection = nil
                end

                if current.inputEndedConnection then
                    current.inputEndedConnection:Disconnect()

                    current.inputEndedConnection = nil
                end

                return
            end

            current.isPressed = false
            current.boundsPosition = nil
            current.boundsSize = nil

            if current.destroyingConnection then
                current.destroyingConnection:Disconnect()

                current.destroyingConnection = nil
            end

            if current.instanceInputEndedConnection then
                current.instanceInputEndedConnection:Disconnect()

                current.instanceInputEndedConnection = nil
            end

            if current.inputEndedConnection then
                current.inputEndedConnection:Disconnect()

                current.inputEndedConnection = nil
            end
        end,
        v1
    )
    local v2 = {u31}
    local u37 = React.useCallback(
        function() -- Line: 103; upvalues: u8 (val), UserInputService (upval), isPressInput (upval), u31 (val)
            local current = u8.current

            if current.inputEndedConnection then
                return
            end

            current.inputEndedConnection = UserInputService.InputEnded:Connect(function(a1)
                -- Line: 109
                -- upvalues: isPressInput (upval), u31 (upval)
                if not isPressInput(a1) then
                    return
                end

                u31(a1)
            end)
        end,
        v2
    )
    local v3 = {u37}
    local u43 = React.useCallback(
        function(a1)
            -- Line: 117
            -- upvalues: u8 (val), u37 (val), isPressInput (upval), u20 (val)
            -- types: a1: userdata?
            if a1 == nil then
                return function() -- Line: 119
                end
            end

            local function onPressInstanceDestroyed() -- Line: 122; upvalues: u8 (upval), u37 (upval)
                if not u8.current.isPressed then
                    return
                end

                local current = u8.current

                if current.destroyingConnection then
                    current.destroyingConnection:Disconnect()

                    current.destroyingConnection = nil
                end

                if current.instanceInputEndedConnection then
                    current.instanceInputEndedConnection:Disconnect()

                    current.instanceInputEndedConnection = nil
                end

                u37()
            end

            local u7 = a1.InputBegan:Connect(function(a1_2)
                -- Line: 130
                -- upvalues: isPressInput (upval), u8 (upval), u20 (upval), a1 (val), onPressInstanceDestroyed (val)
                if not isPressInput(a1_2) then
                    return
                end

                local current = u8.current
                u20.current = false
                current.isPressed = true
                current.boundsPosition = a1.AbsolutePosition
                current.boundsSize = a1.AbsoluteSize

                if current.destroyingConnection then
                    current.destroyingConnection:Disconnect()

                    current.destroyingConnection = nil
                end

                if current.instanceInputEndedConnection then
                    current.instanceInputEndedConnection:Disconnect()

                    current.instanceInputEndedConnection = nil
                end

                current.destroyingConnection = a1.Destroying:Connect(onPressInstanceDestroyed)
                current.instanceInputEndedConnection = a1.InputEnded:Connect(function(a1)
                    -- Line: 143
                    -- upvalues: isPressInput (upval), u8 (upval)
                    if not isPressInput(a1) then
                        return
                    end

                    if u8.current.isPressed then
                        local current = u8.current
                        current.isPressed = false
                        current.boundsPosition = nil
                        current.boundsSize = nil

                        if current.destroyingConnection then
                            current.destroyingConnection:Disconnect()

                            current.destroyingConnection = nil
                        end

                        if current.instanceInputEndedConnection then
                            current.instanceInputEndedConnection:Disconnect()

                            current.instanceInputEndedConnection = nil
                        end

                        if current.inputEndedConnection then
                            current.inputEndedConnection:Disconnect()

                            current.inputEndedConnection = nil
                        end
                    end
                end)
            end)

            return function() -- Line: 153; upvalues: u7 (val)
                u7:Disconnect()
            end
        end,
        v3
    )
    local v4 = {u43}
    v2 = React.useCallback(
        function(a1) -- Line: 158; upvalues: u12 (val), u43 (val); types: a1: userdata?
            if u12.current then
                u12.current()

                u12.current = nil
            end

            if a1 and a1:IsA("GuiObject") then
                u12.current = u43(a1)
            end
        end,
        v4
    )
    local v5 = {u43}
    v3 = React.useCallback(
        function(a1) -- Line: 169; upvalues: u16 (val), u43 (val); types: a1: userdata?
            if u16.current then
                u16.current()

                u16.current = nil
            end

            if a1 and a1:IsA("GuiObject") then
                u16.current = u43(a1)
            end
        end,
        v5
    )
    local v6 = {u37}

    React.useEffect(
        function() -- Line: 180; upvalues: u12 (val), u16 (val), u8 (val), u37 (val)
            return function() -- Line: 181; upvalues: u12 (upval), u16 (upval), u8 (upval), u37 (upval)
                if u12.current then
                    u12.current()

                    u12.current = nil
                end

                if u16.current then
                    u16.current()

                    u16.current = nil
                end

                local current = u8.current

                if current.isPressed and not current.inputEndedConnection then
                    if current.destroyingConnection then
                        current.destroyingConnection:Disconnect()

                        current.destroyingConnection = nil
                    end

                    if current.instanceInputEndedConnection then
                        current.instanceInputEndedConnection:Disconnect()

                        current.instanceInputEndedConnection = nil
                    end

                    u37()

                    return
                end

                if not current.inputEndedConnection then
                    current.isPressed = false
                    current.boundsPosition = nil
                    current.boundsSize = nil

                    if current.destroyingConnection then
                        current.destroyingConnection:Disconnect()

                        current.destroyingConnection = nil
                    end

                    if current.instanceInputEndedConnection then
                        current.instanceInputEndedConnection:Disconnect()

                        current.instanceInputEndedConnection = nil
                    end
                end
            end
        end,
        v6
    )

    return {onActivated = u25, playButtonRef = v2, loadingCaptureRef = v3}
end