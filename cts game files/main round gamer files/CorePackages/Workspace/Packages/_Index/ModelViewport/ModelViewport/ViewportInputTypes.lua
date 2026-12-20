-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ModelViewport.ModelViewport.ViewportInputTypes
-- Decompile time: 1.01 ms

return {
    isMouseWheel = function(a1) -- Line: 5; types: a1: userdata
        return a1.UserInputType == Enum.UserInputType.MouseWheel
    end,
    isPrimaryPointer = function(a1) -- Line: 9; types: a1: userdata
        return a1.UserInputType == Enum.UserInputType.MouseButton1
    end,
    isPanPointer = function(a1) -- Line: 13; types: a1: userdata
        local v1 = true

        if a1.UserInputType ~= Enum.UserInputType.MouseButton2 then
            v1 = a1.UserInputType == Enum.UserInputType.MouseButton3
        end

        return v1
    end,
    isMouseMovement = function(a1) -- Line: 18; types: a1: userdata
        return a1.UserInputType == Enum.UserInputType.MouseMovement
    end,
    isTouch = function(a1) -- Line: 22; types: a1: userdata
        return a1.UserInputType == Enum.UserInputType.Touch
    end,
}