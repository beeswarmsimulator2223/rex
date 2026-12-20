-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarViewport.AvatarViewport.Components.ViewportInteractionOverlay
-- Decompile time: 0.88 ms

local AvatarViewport = script:FindFirstAncestor("AvatarViewport")
local Parent = AvatarViewport.Parent
local React = require(Parent.React)

require(AvatarViewport.Types)

return function(a1) -- Line: 18; upvalues: React (val); types: a1: table
    local createElement = React.createElement
    local v1 = {
        Name = a1.name or "InteractionOverlay",
        Size = a1.size,
        Position = a1.position,
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Active = true,
        Selectable = false,
        ZIndex = a1.zIndex,
    }
    v1[React.Event.InputBegan] = a1.inputHandlers.onInputBegan
    v1[React.Event.InputChanged] = a1.inputHandlers.onInputChanged
    v1[React.Event.InputEnded] = a1.inputHandlers.onInputEnded
    v1[React.Event.TouchPinch] = a1.inputHandlers.onTouchPinch

    return createElement("Frame", v1)
end