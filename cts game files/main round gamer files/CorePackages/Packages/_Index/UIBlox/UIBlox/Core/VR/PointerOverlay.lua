-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.Core.VR.PointerOverlay
-- Decompile time: 5.91 ms

local RunService = game:GetService("RunService")
local ContextActionService = game:GetService("ContextActionService")
local Parent = script.Parent
local Parent_2 = Parent.Parent.Parent.Parent
local React = require(Parent_2.React)
local Roact = require(Parent_2.Roact)
local EventConnection = (require(Parent_2.ReactUtils)).EventConnection
local Object = (require(Parent_2.LuauPolyfill)).Object

require(Parent.Constants)

local u32 = {}
u32.VRService = game:GetService("VRService")
u32.UpdateEvent = RunService.Heartbeat

local function setLaserPointerModeBasedOnUserCFrame(a1, a2) -- Line: 45
    if a2:GetUserCFrameEnabled(Enum.UserCFrame.RightHand)
        and a2:GetUserCFrameEnabled(Enum.UserCFrame.LeftHand) then
        a1.current:setMode(a1.current.Mode.DualPointer)
        return
    end

    if not a2:GetUserCFrameEnabled(Enum.UserCFrame.RightHand)
        and not a2:GetUserCFrameEnabled(Enum.UserCFrame.LeftHand) then
        a1.current:setMode(a1.current.Mode.Disabled)
        return
    end

    a1.current:setMode(a1.current.Mode.Pointer)
end

return function(a1)
    -- Line: 61
    -- upvalues: Object (val), u32 (val), React (val), setLaserPointerModeBasedOnUserCFrame (val)
    -- upvalues: ContextActionService (val), Roact (val), EventConnection (val)
    -- types: a1: table
    local v1 = Object.assign(
        {},
        u32,
        a1
    )
    local LaserPointer = v1.LaserPointer
    local VRControllerModel = v1.VRControllerModel
    local VRService = v1.VRService
    local u13 = React.useRef(nil)
    local u17 = React.useRef(nil)
    local u21 = React.useRef(nil)
    local success, err = pcall(function() -- Line: 74; upvalues: VRService (val)
        return VRService:GetPropertyChangedSignal("VRSessionState")
    end)
    local v2 = {u17, u21, u13, LaserPointer, VRControllerModel}
    local u35 = React.useCallback(
        function()
            -- Line: 78
            -- upvalues: u13 (val), LaserPointer (val), setLaserPointerModeBasedOnUserCFrame (upval), VRService (val)
            -- upvalues: u17 (val), VRControllerModel (val), u21 (val), ContextActionService (upval)
            if not u13.current then
                u13.current = LaserPointer.new()
                setLaserPointerModeBasedOnUserCFrame(u13, VRService)
                u13.current:setEnableAmbidexterousPointer(true)

                u17.current = VRControllerModel.new(Enum.UserCFrame.LeftHand)
                u21.current = VRControllerModel.new(Enum.UserCFrame.RightHand)
            end

            u17.current:setEnabled(VRService.VREnabled)
            u21.current:setEnabled(VRService.VREnabled)

            if VRService.VREnabled then
                ContextActionService:BindActivate(Enum.UserInputType.Gamepad1, Enum.KeyCode.ButtonA, Enum.KeyCode.ButtonX, Enum.KeyCode.ButtonR2, Enum.KeyCode.ButtonL2)
            end
        end,
        v2
    )
    local v3 = {u17, u21, u13, LaserPointer, VRControllerModel}
    local u47 = React.useCallback(
        function() -- Line: 101; upvalues: u17 (val), u21 (val), u13 (val), ContextActionService (upval)
            if u17.current then
                u17.current:setEnabled(false)
            end

            if u21.current then
                u21.current:setEnabled(false)
            end

            if u13.current then
                u13.current:disableComponent()
            end

            ContextActionService:UnbindActivate(Enum.UserInputType.Gamepad1, Enum.KeyCode.ButtonA)
            ContextActionService:UnbindActivate(Enum.UserInputType.Gamepad1, Enum.KeyCode.ButtonR2)
        end,
        v3
    )
    v3 = {u17, u21, u13, LaserPointer, VRControllerModel}
    v2 = React.useCallback(
        function()
            -- Line: 115
            -- upvalues: VRService (val), u13 (val), setLaserPointerModeBasedOnUserCFrame (upval), u17 (val), u21 (val)
            local v1 = true

            if VRService.VRSessionState ~= Enum.VRSessionState.Idle then
                v1 = VRService.VRSessionState == Enum.VRSessionState.Visible
            end

            local v2 = not v1

            if u13.current then
                if not v2 then
                    u13.current:setMode(u13.current.Mode.Disabled)
                else
                    setLaserPointerModeBasedOnUserCFrame(u13, VRService)
                end
            end

            if u17.current then
                u17.current:setEnabled(v2)
            end

            if u21.current then
                u21.current:setEnabled(v2)
            end
        end,
        v3
    )
    local v4 = {u13}
    local v5 = React.useCallback(
        function() -- Line: 135; upvalues: setLaserPointerModeBasedOnUserCFrame (upval), u13 (val), VRService (val)
            setLaserPointerModeBasedOnUserCFrame(u13, VRService)
        end,
        v4
    )

    React.useEffect(
        function() -- Line: 140; upvalues: VRService (val), u35 (val), u47 (ref)
            if VRService.VREnabled then
                u35()
            end

            return u47
        end,
        {}
    )

    return (React.createElement(
        Roact.Portal,
        {target = workspace},
        {
            UserCFrameChangedConnection = React.createElement(
                EventConnection,
                {
                    event = v1.UpdateEvent,
                    callback = function() -- Line: 152; upvalues: u13 (val), u17 (val), u21 (val)
                        if u13.current then
                            u13.current:update()
                        end

                        if u17.current then
                            u17.current:update()
                        end

                        if u21.current then
                            u21.current:update()
                        end
                    end,
                }
            ),
            VREnabledConnection = React.createElement(
                EventConnection,
                {event = VRService:GetPropertyChangedSignal("VREnabled"), callback = u35}
            ),
            VRUserCFrameEnabledConnection = React.createElement(
                EventConnection,
                {event = VRService.UserCFrameEnabled, callback = v5}
            ),
            VRSessionStateConnection = if not success then
                nil
            else
                React.createElement(
                    EventConnection,
                    {event = err, callback = v2}
                ),
        }
    ))
end