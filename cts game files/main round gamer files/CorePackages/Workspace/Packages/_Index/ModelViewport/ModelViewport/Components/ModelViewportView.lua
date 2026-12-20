-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ModelViewport.ModelViewport.Components.ModelViewportView
-- Decompile time: 4.41 ms

local ModelViewport = script:FindFirstAncestor("ModelViewport")
local Parent = ModelViewport.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local Constants = require(ModelViewport.Constants)

require(ModelViewport.Types)

local function bindCurrentCamera(a1, a2) -- Line: 32; types: a1: userdata?, a2: userdata?
    if a1 and a2 then
        a1.CurrentCamera = a2
    end
end

local function notifySceneChanged(a1) -- Line: 38
    local onSceneChanged = a1.onSceneChanged and a1.onSceneChanged.current

    if onSceneChanged then
        onSceneChanged()
    end
end

return function(a1) -- Line: 45; upvalues: Constants (val), React (val), Foundation (val); types: a1: table
    local sceneRefs = a1.sceneRefs
    local inputHandlers = a1.inputHandlers
    local lighting = a1.lighting or Constants.DefaultLighting
    local v1 = {sceneRefs}
    local v2 = React.useCallback(
        function(a1) -- Line: 50; upvalues: sceneRefs (val); types: a1: userdata?
            sceneRefs.viewportFrame.current = a1
            local current = sceneRefs.camera.current

            if a1 and current then
                a1.CurrentCamera = current
            end

            local onSceneChanged = sceneRefs.onSceneChanged and sceneRefs.onSceneChanged.current

            if onSceneChanged then
                onSceneChanged()
            end
        end,
        v1
    )
    local v3 = {sceneRefs}
    local v4 = React.useCallback(
        function(a1) -- Line: 56; upvalues: sceneRefs (val); types: a1: userdata?
            sceneRefs.camera.current = a1
            local current = sceneRefs.viewportFrame.current

            if current and a1 then
                current.CurrentCamera = a1
            end

            local onSceneChanged = sceneRefs.onSceneChanged and sceneRefs.onSceneChanged.current

            if onSceneChanged then
                onSceneChanged()
            end
        end,
        v3
    )
    local createElement = React.createElement
    local View = Foundation.View
    local v5 = {
        Size = a1.Size,
        tag = {["size-full"] = a1.Size == nil},
        LayoutOrder = a1.LayoutOrder,
        testId = a1.testId,
    }
    local v6 = {}
    local createElement_2 = React.createElement
    local v7 = {
        Size = UDim2.fromScale(1, 1),
        ZIndex = 1,
        BackgroundColor3 = a1.backgroundColor3,
        BackgroundTransparency = a1.backgroundTransparency or 1,
        BorderSizePixel = 0,
        Ambient = lighting.ambient,
        LightColor = lighting.lightColor,
        LightDirection = lighting.lightDirection,
        Active = inputHandlers ~= nil,
        Selectable = false,
    }
    local InputBegan = React.Event.InputBegan
    v7[InputBegan] = inputHandlers and inputHandlers.onInputBegan
    local InputChanged = React.Event.InputChanged
    v7[InputChanged] = inputHandlers and inputHandlers.onInputChanged
    local InputEnded = React.Event.InputEnded
    v7[InputEnded] = inputHandlers and inputHandlers.onInputEnded
    local TouchPinch = React.Event.TouchPinch
    v7[TouchPinch] = inputHandlers and inputHandlers.onTouchPinch
    v7.ref = v2
    v6.Viewport = createElement_2(
        "ViewportFrame",
        v7,
        {
            WorldModel = React.createElement(
                "WorldModel",
                {ref = sceneRefs.worldModel}
            ),
            Camera = React.createElement(
                "Camera",
                {CameraType = Enum.CameraType.Scriptable, ref = v4}
            ),
        }
    )
    v6.Overlay = if not a1.children then
        nil
    else
        React.createElement(
            Foundation.View,
            {tag = "size-full", ZIndex = 2},
            a1.children
        )

    return createElement(View, v5, v6)
end