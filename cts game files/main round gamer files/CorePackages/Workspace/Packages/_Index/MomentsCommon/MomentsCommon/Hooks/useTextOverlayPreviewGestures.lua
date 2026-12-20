-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCommon.MomentsCommon.Hooks.useTextOverlayPreviewGestures
-- Decompile time: 11.11 ms

local MomentsCommon = script:FindFirstAncestor("MomentsCommon")
local Parent = MomentsCommon.Parent
local React = require(Parent.React)
local Responsive = require(Parent.Responsive)
local TextOverlayPreviewGestureUtils = require(MomentsCommon.Utils.TextOverlayPreviewGestureUtils)
local GuiService = game:GetService("GuiService")
local UserInputService = game:GetService("UserInputService")
local useCallback = React.useCallback
local useEffect = React.useEffect
local useRef = React.useRef

local function shapeScale(a1, a2) -- Line: 46; types: a1: number, a2: number
    return (math.max(0.3, a1 * (if not (a2 >= 1) then 1 - (1 - a2) ^ 1.5 else (a2 - 1) ^ 1.5 + 1)))
end

local function touchesStartOnOverlay(a1, a2)
    -- Line: 51
    -- upvalues: TextOverlayPreviewGestureUtils (val)
    -- types: a1: table, a2: userdata?
    if a2 == nil then
        return false
    end

    return TextOverlayPreviewGestureUtils.touchGestureStartsOnOverlay(a1, a2.AbsolutePosition, a2.AbsoluteSize)
end

return function(a1)
    -- Line: 84
    -- upvalues: UserInputService (val), GuiService (val), Responsive (val), useRef (val), useCallback (val)
    -- upvalues: useEffect (val), TextOverlayPreviewGestureUtils (val)
    -- types: a1: table
    local userInputService = a1.userInputService

    if not userInputService then
        userInputService = UserInputService
    end

    local guiService = a1.guiService

    if not guiService then
        guiService = GuiService
    end

    local u8 = Responsive.useDeviceInsets()
    local u12 = useRef(a1.scale)
    u12.current = a1.scale
    local u16 = useRef(a1.rotation)
    u16.current = a1.rotation
    local u20 = useRef(a1.onScaleChanged)
    u20.current = a1.onScaleChanged
    local u24 = useRef(a1.onRotationChanged)
    u24.current = a1.onRotationChanged
    local u28 = useRef(1)
    local u31 = useRef(0)
    local u34 = useRef(0)
    local u37 = useRef(0)
    local u40 = useRef(false)
    local u43 = useRef(false)
    local v1 = {u8, guiService}
    local u50 = useCallback(
        function() -- Line: 110; upvalues: guiService (val), u8 (val)
            return guiService:GetGuiInset() + Vector2.new(u8.left, u8.top)
        end,
        v1
    )
    local v2 = {a1.containerRef}
    local u55 = useCallback(
        function() -- Line: 115; upvalues: a1 (val)
            local current

            if (if not a1.containerRef then nil else a1.containerRef.current) == nil then
                return nil
            end

            return current.AbsolutePosition + current.AbsoluteSize / 2
        end,
        v2
    )
    local enabled = a1.enabled

    if enabled then
        enabled = false

        if a1.selected == true then
            enabled = a1.preferredInput == Responsive.Input.Touch
        end
    end

    local enabled_2 = a1.enabled

    if enabled_2 then
        enabled_2 = false

        if a1.selected == true then
            enabled_2 = a1.preferredInput == Responsive.Input.Pointer
        end
    end

    local v3 = {enabled, a1.containerRef, userInputService}
    useEffect(
        function()
            -- Line: 127
            -- upvalues: enabled (val), a1 (val), userInputService (val), u20 (val), u40 (val)
            -- upvalues: TextOverlayPreviewGestureUtils (upval), u28 (val), u12 (val), u24 (val), u43 (val), u34 (val)
            -- upvalues: u16 (val), u37 (val)
            if not enabled then
                return nil
            end

            local function overlayContainer() -- Line: 132; upvalues: a1 (upval)
                if a1.containerRef then
                    return a1.containerRef.current
                end

                return nil
            end

            local u8 = userInputService.TouchPinch:Connect(function(...)
                -- Line: 136
                -- upvalues: u20 (upval), u40 (upval), a1 (upval), TextOverlayPreviewGestureUtils (upval), u28 (upval)
                -- upvalues: u12 (upval)
                local v1, v2, v3
                v1, v2, _, v3 = ...
                local current = u20.current

                if v3 == Enum.UserInputState.Begin then
                    u40.current = false

                    if current ~= nil then
                        local current_2 = if not a1.containerRef then
                            nil
                        else
                            a1.containerRef.current

                        if if current_2 ~= nil then
                            TextOverlayPreviewGestureUtils.touchGestureStartsOnOverlay(v1, current_2.AbsolutePosition, current_2.AbsoluteSize)
                        else
                            false then
                            u28.current = u12.current
                            u40.current = true

                            return
                        end
                    end

                    return
                end

                if v3 ~= Enum.UserInputState.Change or #v1 < 2 then
                    u40.current = false
                    return
                end

                if u40.current and current then
                    current((math.max(0.3, u28.current * (if not (v2 >= 1) then 1 - (1 - v2) ^ 1.5 else (v2 - 1) ^ 1.5 + 1))))
                end
            end)
            local u14 = userInputService.TouchRotate:Connect(function(...)
                -- Line: 157
                -- upvalues: u24 (upval), TextOverlayPreviewGestureUtils (upval), u43 (upval), a1 (upval), u34 (upval)
                -- upvalues: u16 (upval), u37 (upval)
                local v1, v2
                v1, _, _, v2 = ...
                local current = u24.current
                local v3 = TextOverlayPreviewGestureUtils.getTouchLineAngleDegrees(v1)

                if v2 == Enum.UserInputState.Begin then
                    u43.current = false

                    if current ~= nil and v3 ~= nil then
                        local current_2 = if not a1.containerRef then
                            nil
                        else
                            a1.containerRef.current

                        if if current_2 ~= nil then
                            TextOverlayPreviewGestureUtils.touchGestureStartsOnOverlay(v1, current_2.AbsolutePosition, current_2.AbsoluteSize)
                        else
                            false then
                            u34.current = u16.current
                            u37.current = v3
                            u43.current = true

                            return
                        end
                    end

                    return
                end

                if v2 ~= Enum.UserInputState.Change or v3 == nil then
                    u43.current = false
                    return
                end

                if u43.current and current then
                    local v4 = u34
                    v4.current = v4.current
                        + TextOverlayPreviewGestureUtils.getTouchRotationStepDegrees(u37.current, v3)
                    u37.current = v3

                    current(u34.current)
                end
            end)

            return function() -- Line: 191; upvalues: u8 (val), u14 (val), u40 (upval), u43 (upval)
                u8:Disconnect()
                u14:Disconnect()

                u40.current = false
                u43.current = false
            end
        end,
        v3
    )

    local u109 = useRef(nil)
    local u112 = useRef(false)
    local u115 = useRef(1)
    local u118 = useRef(0)
    local u121 = useRef(nil)
    local u124 = useRef(nil)
    local u128 = useCallback(
        function() -- Line: 207; upvalues: u109 (val), u112 (val), u121 (val), u124 (val)
            u109.current = nil
            u112.current = false

            if u121.current then
                u121.current:Disconnect()

                u121.current = nil
            end

            if u124.current then
                u124.current:Disconnect()

                u124.current = nil
            end
        end,
        {}
    )
    local v4 = {enabled_2, u55, u50, u128, userInputService}
    local u144 = useCallback(
        function(a1)
            -- Line: 220
            -- upvalues: enabled_2 (val), u128 (val), u109 (val), u112 (val), u28 (val), u12 (val), u31 (val), u16 (val)
            -- upvalues: u121 (val), userInputService (val), u55 (val), u50 (val), u115 (val), u118 (val), u20 (val)
            -- upvalues: u24 (val), u124 (val)
            -- types: a1: string
            if not enabled_2 then
                return
            end

            u128()

            u109.current = a1
            u112.current = true
            u28.current = u12.current
            u31.current = u16.current
            u121.current = userInputService.InputChanged:Connect(function(a1)
                -- Line: 230
                -- upvalues: u109 (upval), u55 (upval), userInputService (upval), u50 (upval), u112 (upval)
                -- upvalues: u115 (upval), u118 (upval), u20 (upval), u28 (upval), u24 (upval), u31 (upval)
                -- types: a1: userdata
                if u109.current == nil then
                    return
                end

                local v1 = u55()

                if v1 == nil then
                    return
                end

                local v2 = (userInputService:GetMouseLocation()) - u50()

                if u112.current then
                    u115.current = math.max((v2 - v1).Magnitude, 1)
                    u118.current = math.atan2(v2.Y - v1.Y, v2.X - v1.X)
                    u112.current = false

                    return
                end

                if u109.current ~= "resize" then
                    local current_3 = u24.current

                    if current_3 then
                        local v3 = math.atan2(v2.Y - v1.Y, v2.X - v1.X)
                        current_3(u31.current + math.deg(v3 - u118.current))
                    end

                    return
                end

                local current = u20.current

                if not current then
                    return
                end

                local current_2 = u28.current
                local v4 = (v2 - v1).Magnitude / u115.current

                current((math.max(0.3, current_2 * (if not (v4 >= 1) then 1 - (1 - v4) ^ 1.5 else (v4 - 1) ^ 1.5 + 1))))
            end)
            u124.current = userInputService.InputEnded:Connect(function()
                -- Line: 264
                -- upvalues: userInputService (upval), u128 (upval)
                if #userInputService:GetMouseButtonsPressed() == 0 then
                    u128()
                end
            end)
        end,
        v4
    )
    local v5 = {enabled_2, u128}

    useEffect(
        function() -- Line: 272; upvalues: enabled_2 (val), u128 (val)
            if not enabled_2 then
                u128()
            end

            return function() -- Line: 276; upvalues: u128 (upval)
                u128()
            end
        end,
        v5
    )

    v5 = {u144}
    local v6 = {u144}

    return {
        onResizeHandleInputBegan = useCallback(
            function(a1) -- Line: 281; upvalues: u144 (val); types: a1: userdata
                u144("resize")
            end,
            v5
        ),
        onRotateHandleInputBegan = useCallback(
            function(a1) -- Line: 284; upvalues: u144 (val); types: a1: userdata
                u144("rotate")
            end,
            v6
        ),
    }
end