-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SocialCommon.SocialCommon.Utils.InputUtilities
-- Decompile time: 1.26 ms

return {
    isActivationInput = function(a1) -- Line: 3; types: a1: userdata
        local v1 = true

        if a1.UserInputType ~= Enum.UserInputType.MouseButton1 then
            v1 = a1.UserInputType == Enum.UserInputType.Touch
        end

        return v1
    end,
    isPointerInput = function(a1) -- Line: 8; types: a1: userdata
        local v1 = true

        if a1.UserInputType ~= Enum.UserInputType.MouseMovement then
            v1 = a1.UserInputType == Enum.UserInputType.Touch
        end

        return v1
    end,
    isTouchInput = function(a1) -- Line: 13; types: a1: userdata
        return a1.UserInputType == Enum.UserInputType.Touch
    end,
}