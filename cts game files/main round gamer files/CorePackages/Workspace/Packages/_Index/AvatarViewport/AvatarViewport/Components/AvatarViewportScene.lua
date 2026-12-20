-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarViewport.AvatarViewport.Components.AvatarViewportScene
-- Decompile time: 2.67 ms

local AvatarViewport = script:FindFirstAncestor("AvatarViewport")
local Parent = AvatarViewport.Parent
local React = require(Parent.React)
local Constants = require(AvatarViewport.Constants)

require(AvatarViewport.Types)

local function bindCurrentCamera(a1, a2) -- Line: 24; types: a1: userdata?, a2: userdata?
    if a1 and a2 then
        a1.CurrentCamera = a2
    end
end

return function(a1) -- Line: 30; upvalues: Constants (val), React (val); types: a1: table
    local refs = a1.refs
    local inputHandlers = a1.inputHandlers
    local lighting = a1.lighting
        or {
            ambient = Constants.DefaultAmbient,
            lightColor = Constants.DefaultLightColor,
            lightDirection = Constants.DefaultLightDirection,
        }
    local v1 = {refs}
    local v2 = React.useCallback(
        function(a1) -- Line: 40; upvalues: refs (val); types: a1: userdata?
            refs.viewportFrame.current = a1
            local current = refs.camera.current

            if a1 and current then
                a1.CurrentCamera = current
            end
        end,
        v1
    )
    local v3 = {refs}
    local v4 = React.useCallback(
        function(a1) -- Line: 45; upvalues: refs (val); types: a1: userdata?
            refs.camera.current = a1
            local current = refs.viewportFrame.current

            if current and a1 then
                current.CurrentCamera = a1
            end
        end,
        v3
    )
    local createElement = React.createElement
    local v5 = {
        Size = a1.size,
        BackgroundColor3 = a1.backgroundColor3,
        BackgroundTransparency = a1.backgroundTransparency or 0,
        BorderSizePixel = 0,
        Ambient = lighting.ambient,
        LightColor = lighting.lightColor,
        LightDirection = lighting.lightDirection,
        Active = inputHandlers ~= nil,
        Selectable = false,
    }
    local InputBegan = React.Event.InputBegan
    v5[InputBegan] = inputHandlers and inputHandlers.onInputBegan
    local InputChanged = React.Event.InputChanged
    v5[InputChanged] = inputHandlers and inputHandlers.onInputChanged
    local InputEnded = React.Event.InputEnded
    v5[InputEnded] = inputHandlers and inputHandlers.onInputEnded
    local TouchPinch = React.Event.TouchPinch
    v5[TouchPinch] = inputHandlers and inputHandlers.onTouchPinch
    v5.ref = v2

    return createElement(
        "ViewportFrame",
        v5,
        {
            WorldModel = React.createElement(
                "WorldModel",
                {ref = refs.worldModel}
            ),
            Camera = React.createElement(
                "Camera",
                {CameraType = Enum.CameraType.Scriptable, ref = v4}
            ),
        }
    )
end