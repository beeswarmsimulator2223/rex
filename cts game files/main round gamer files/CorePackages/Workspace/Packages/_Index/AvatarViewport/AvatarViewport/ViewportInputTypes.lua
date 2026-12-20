-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarViewport.AvatarViewport.ViewportInputTypes
-- Decompile time: 0.57 ms

local UserInputService = game:GetService("UserInputService")
return {
    isMouseWheel = function(a1) -- Line: 8; types: a1: userdata
        return a1.UserInputType == Enum.UserInputType.MouseWheel
    end,
    isPrimaryPointerBegan = function(a1) -- Line: 12; types: a1: userdata
        return a1.UserInputType == Enum.UserInputType.MouseButton1
    end,
    isPrimaryPointerEnded = function(a1) -- Line: 16; types: a1: userdata
        return a1.UserInputType == Enum.UserInputType.MouseButton1
    end,
    isMouseMovement = function(a1) -- Line: 20; types: a1: userdata
        return a1.UserInputType == Enum.UserInputType.MouseMovement
    end,
    isTouch = function(a1) -- Line: 24; types: a1: userdata
        return a1.UserInputType == Enum.UserInputType.Touch
    end,
    isTouchEnabled = function() -- Line: 28; upvalues: UserInputService (val)
        return UserInputService.TouchEnabled
    end,
}