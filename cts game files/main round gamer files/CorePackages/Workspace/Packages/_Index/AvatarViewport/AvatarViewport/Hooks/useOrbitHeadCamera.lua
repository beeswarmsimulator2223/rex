-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarViewport.AvatarViewport.Hooks.useOrbitHeadCamera
-- Decompile time: 3.33 ms

local TweenService = game:GetService("TweenService")
local AvatarViewport = script:FindFirstAncestor("AvatarViewport")
local Parent = AvatarViewport.Parent
local React = require(Parent.React)
local computeOrbitHeadCFrame = require(AvatarViewport.Camera.computeOrbitHeadCFrame)
local Constants = require(AvatarViewport.Constants)

require(AvatarViewport.Types)

return function(a1)
    -- Line: 36
    -- upvalues: React (val), computeOrbitHeadCFrame (val), TweenService (val), Constants (val)
    -- types: a1: table
    local u4 = React.useRef(nil)
    local u8 = React.useRef(a1.config)
    u8.current = a1.config
    local u13 = React.useRef(a1.frameCloseupPreviewCamera)
    u13.current = a1.frameCloseupPreviewCamera
    local v1 = React.useRef(a1.yRotDeg)
    local v2 = React.useRef(a1.distanceScale)
    local u24 = a1.yRotDegRef or v1
    local u26 = a1.distanceScaleRef or v2

    if not a1.yRotDegRef then
        v1.current = a1.yRotDeg
    end

    if not a1.distanceScaleRef then
        v2.current = a1.distanceScale
    end

    local u39 = React.useCallback(
        function() -- Line: 56; upvalues: u4 (val)
            local current = u4.current

            if current then
                current:Cancel()

                u4.current = nil
            end
        end,
        {}
    )
    local useCallback_2 = React.useCallback
    local v3 = {a1.model, u39, a1.cameraRef}
    local u56 = useCallback_2(
        function(a1_2)
            -- Line: 64
            -- upvalues: a1 (val), u8 (val), u13 (val), u24 (val), u26 (val), computeOrbitHeadCFrame (upval), u39 (val)
            -- upvalues: TweenService (upval), Constants (upval), u4 (val)
            -- types: a1_2: table?
            local current = a1.cameraRef.current
            local model = a1.model

            if current and model then
                local v1
                local current_2 = u8.current
                local current_3 = u13.current

                if not (if not current_3 then
                    computeOrbitHeadCFrame({
                        character = model,
                        yRotDeg = u24.current,
                        distanceScale = u26.current,
                        baseDistance = current_2.baseDistance,
                        fieldOfViewDeg = current_2.fieldOfViewDeg,
                        fieldOfViewForDistanceScaleDeg = current_2.fieldOfViewForDistanceScaleDeg,
                        focusPartName = current_2.focusPartName,
                        layout = current_2.layout,
                    })
                else
                    current_3({
                        character = model,
                        yRotDeg = u24.current,
                        distanceScale = u26.current,
                        config = current_2,
                    })) then
                    return
                end

                current.FieldOfView = current_2.fieldOfViewDeg

                if a1_2 and a1_2.tween then
                    u39()

                    local u47 = TweenService:Create(
                        current,
                        Constants.EmoteCameraTweenInfo,
                        {CFrame = v1}
                    )
                    u4.current = u47

                    u47.Completed:Connect(function() -- Line: 107; upvalues: u4 (upval), u47 (val)
                        if u4.current == u47 then
                            u4.current = nil
                        end
                    end)

                    u47:Play()

                    return
                end

                u39()

                current.CFrame = v1
            end
        end,
        v3
    )
    local useEffect = React.useEffect
    local v4 = {
        a1.yRotDeg,
        a1.distanceScale,
        a1.model,
        a1.config.fieldOfViewDeg,
        a1.config.fieldOfViewForDistanceScaleDeg,
        a1.config.layout.viewportHeight,
        a1.config.layout.cutoutTopOffset,
        a1.config.layout.cutoutDiameter,
        u56,
    }

    useEffect(
        function() -- Line: 122; upvalues: u56 (val)
            u56()
        end,
        v4
    )

    v4 = {u39}
    React.useEffect(
        function() -- Line: 138; upvalues: u39 (val)
            return function() -- Line: 139; upvalues: u39 (upval)
                u39()
            end
        end,
        v4
    )

    return {frameCamera = u56}
end