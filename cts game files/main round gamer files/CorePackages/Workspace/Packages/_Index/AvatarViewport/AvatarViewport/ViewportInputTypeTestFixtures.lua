-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarViewport.AvatarViewport.ViewportInputTypeTestFixtures
-- Decompile time: 0.90 ms

return {
    mouseMovement = function(a1) -- Line: 7; types: a1: vector?
        return {
            UserInputType = Enum.UserInputType.MouseMovement,
            Position = a1 or Vector3.new(0, 0, 0),
        }
    end,
    mouseButton1 = function(a1) -- Line: 16; types: a1: vector?
        return {
            UserInputType = Enum.UserInputType.MouseButton1,
            Position = a1 or Vector3.new(0, 0, 0),
        }
    end,
    mouseButton2 = function(a1) -- Line: 25; types: a1: vector?
        return {
            UserInputType = Enum.UserInputType.MouseButton2,
            Position = a1 or Vector3.new(0, 0, 0),
        }
    end,
    mouseWheel = function(a1) -- Line: 34; types: a1: number
        return {
            UserInputType = Enum.UserInputType.MouseWheel,
            Position = Vector3.new(0, 0, a1),
        }
    end,
    touch = function(a1) -- Line: 43; types: a1: vector?
        return {
            UserInputType = Enum.UserInputType.Touch,
            Position = a1 or Vector3.new(0, 0, 0),
        }
    end,
    keyboard = function() -- Line: 52
        return {UserInputType = Enum.UserInputType.Keyboard}
    end,
}