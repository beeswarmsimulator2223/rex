-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ModelViewport.ModelViewport.Hooks.useModelViewport
-- Decompile time: 10.01 ms

local RunService = game:GetService("RunService")
local ModelViewport = script:FindFirstAncestor("ModelViewport")
local Parent = ModelViewport.Parent
local React = require(Parent.React)
local Constants = require(ModelViewport.Constants)
local RotationMode = require(ModelViewport.Enums.RotationMode)

require(ModelViewport.Types)

local createCameraController = require(ModelViewport.createCameraController)
local useModelViewportScene = require(ModelViewport.Hooks.useModelViewportScene)
local useViewportGamepadInput = require(ModelViewport.Hooks.useViewportGamepadInput)
local useViewportPointerInput = require(ModelViewport.Hooks.useViewportPointerInput)
local u39 = {}
local u40 = {}

local function applyCameraToScene(a1, a2) -- Line: 54
    local current = a1.camera.current
    local current_2 = a1.viewportFrame.current

    if current and current_2 then
        local AbsoluteSize = current_2.AbsoluteSize

        if not (AbsoluteSize.X <= 0) and not (AbsoluteSize.Y <= 0) then
            local v1 = a2.getCameraCFrame(AbsoluteSize.X / AbsoluteSize.Y)

            if v1 then
                current.FieldOfView = a2.getFieldOfViewDeg()
                current.CFrame = v1
            end
        end
    end
end

return function(a1)
    -- Line: 71
    -- upvalues: u39 (val), u40 (val), useModelViewportScene (val), React (val), applyCameraToScene (val)
    -- upvalues: RunService (val), createCameraController (val), RotationMode (val), Constants (val)
    -- upvalues: useViewportPointerInput (val), useViewportGamepadInput (val)
    -- types: a1: table
    local framing = a1.framing

    if not framing then
        framing = u39
    end

    local interaction = a1.interaction

    if not interaction then
        interaction = u40
    end

    local u7 = useModelViewportScene()
    local u11 = React.useRef(nil)
    local u17 = React.useRef(framing)
    u17.current = framing
    local u22 = React.useRef(a1.onInteractionEnded)
    u22.current = a1.onInteractionEnded
    local u28 = React.useState(function()
        -- Line: 81
        -- upvalues: applyCameraToScene (upval), u7 (val), u11 (val), RunService (upval), createCameraController (upval)
        -- upvalues: framing (val), interaction (val)
        local u0 = nil
        u0 = (createCameraController({
            framing = framing,
            interaction = interaction,
            onChanged = function()
                -- Line: 83
                -- upvalues: applyCameraToScene (upval), u7 (upval), u0 (ref), u11 (upval), RunService (upval)
                applyCameraToScene(u7, u0)

                local current = u11.current

                if u0.isTransitioning() then
                    if current then
                        return
                    end

                    u11.current = RunService.RenderStepped:Connect(u0.step)

                    return
                end

                if current then
                    current:Disconnect()

                    u11.current = nil
                end
            end,
        }))

        return u0
    end)
    local v1 = {u28, framing, interaction}

    React.useLayoutEffect(
        function() -- Line: 104; upvalues: u28 (val), framing (val), interaction (val)
            u28.setOptions(framing, interaction)
        end,
        v1
    )

    local u40_2 = React.useRef(nil)
    local useLayoutEffect_2 = React.useLayoutEffect
    local v2 = {u28, a1.model, framing.focus}

    useLayoutEffect_2(
        function() -- Line: 109; upvalues: framing (val), u40_2 (val), u28 (val), a1 (val), u17 (val)
            local focus = framing.focus

            if focus == u40_2.current then
                u28.setModel(a1.model, true)
                return
            end

            u40_2.current = focus
            u28.setModel(a1.model, false)
            u28.focusOn(focus, u17.current.transition)
        end,
        v2
    )

    local u52 = React.useRef(nil)
    local u56 = React.useRef(nil)
    local u60 = React.useRef(nil)
    local v3 = {u7, u28}
    local u67 = React.useCallback(
        function()
            -- Line: 127
            -- upvalues: u7 (val), u52 (val), u56 (val), u60 (val), applyCameraToScene (upval), u28 (val)
            local current = u7.viewportFrame.current
            local current_2 = u7.camera.current

            if current == u52.current and current_2 == u56.current then
                return
            end

            u56.current = current_2

            if current ~= u52.current then
                u52.current = current

                if u60.current then
                    u60.current:Disconnect()

                    u60.current = nil
                end

                if current then
                    u60.current = (current:GetPropertyChangedSignal("AbsoluteSize")):Connect(function()
                        -- Line: 141
                        -- upvalues: applyCameraToScene (upval), u7 (upval), u28 (upval)
                        applyCameraToScene(u7, u28)
                    end)
                end
            end

            applyCameraToScene(u7, u28)
        end,
        v3
    )

    if u7.onSceneChanged then
        u7.onSceneChanged.current = u67
    end

    React.useEffect(function() -- Line: 151; upvalues: u67 (val)
        u67()
    end)

    React.useEffect(
        function() -- Line: 155; upvalues: u60 (val), u11 (val)
            return function() -- Line: 156; upvalues: u60 (upval), u11 (upval)
                if u60.current then
                    u60.current:Disconnect()

                    u60.current = nil
                end

                if u11.current then
                    u11.current:Disconnect()

                    u11.current = nil
                end
            end
        end,
        {}
    )

    local v4 = interaction.enabled ~= false
    local rotation = interaction.rotation or RotationMode.Yaw
    local v5 = rotation ~= RotationMode.None
    local v6 = interaction.zoom ~= nil
    local v7 = interaction.pan ~= nil
    local v8 = v4 and (v5 or v6 or v7)
    local degreesPerPixel = interaction.degreesPerPixel

    if not degreesPerPixel then
        degreesPerPixel = Constants.DefaultDegreesPerPixel
    end

    local v9 = {u28}
    local v10 = React.useCallback(
        function() -- Line: 176; upvalues: u28 (val), u22 (val)
            local v1 = u28.getState()
            local current = u22.current

            if v1 and current then
                current(v1)
            end
        end,
        v9
    )
    local v11 = useViewportPointerInput({
        enabled = v8,
        canRotate = v5,
        canZoom = v6,
        canPan = v7,
        onRotate = function(a1) -- Line: 189; upvalues: u28 (val), degreesPerPixel (val); types: a1: userdata
            u28.rotate(-a1.X * degreesPerPixel, a1.Y * degreesPerPixel)
        end,
        onZoom = u28.zoomBySteps,
        onPan = function(a1) -- Line: 194; upvalues: u7 (val), u28 (val); types: a1: userdata
            local current = u7.viewportFrame.current

            if current then
                u28.panByPixels(a1, current.AbsoluteSize)
            end
        end,
        onEnded = v10,
    })

    useViewportGamepadInput({
        enabled = v4 and (v5 or v6),
        config = interaction.gamepad,
        rotation = rotation,
        canZoom = v6,
        onRotate = u28.rotate,
        onZoom = u28.zoomBySteps,
        onEnded = v10,
    })

    local v12 = {u28}
    local v13 = {u28}

    return {
        sceneRefs = u7,
        inputHandlers = if not v8 then nil else v11,
        reset = React.useCallback(
            function() -- Line: 213; upvalues: u28 (val), u17 (val)
                u28.reset(u17.current.transition)
            end,
            v12
        ),
        refit = u28.refit,
        focusOn = React.useCallback(
            function(a1, a2) -- Line: 217; upvalues: u28 (val)
                u28.focusOn(a1, a2)
            end,
            v13
        ),
    }
end