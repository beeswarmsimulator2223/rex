-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ModelViewport.ModelViewport.ViewportInputTypeTestFixtures
-- Decompile time: 1.77 ms

local function makeInput(a1, a2) -- Line: 4; types: a2: vector?
    return {UserInputType = a1, Position = a2 or Vector3.new(0, 0, 0)}
end

return {
    mouseMovement = function(a1) -- Line: 12; types: a1: vector?
        return {
            UserInputType = Enum.UserInputType.MouseMovement,
            Position = a1 or Vector3.new(0, 0, 0),
        }
    end,
    mouseButton1 = function(a1) -- Line: 15; types: a1: vector?
        return {
            UserInputType = Enum.UserInputType.MouseButton1,
            Position = a1 or Vector3.new(0, 0, 0),
        }
    end,
    mouseButton2 = function(a1) -- Line: 18; types: a1: vector?
        return {
            UserInputType = Enum.UserInputType.MouseButton2,
            Position = a1 or Vector3.new(0, 0, 0),
        }
    end,
    mouseButton3 = function(a1) -- Line: 21; types: a1: vector?
        return {
            UserInputType = Enum.UserInputType.MouseButton3,
            Position = a1 or Vector3.new(0, 0, 0),
        }
    end,
    mouseWheel = function(a1) -- Line: 24; types: a1: number
        return {
            UserInputType = Enum.UserInputType.MouseWheel,
            Position = (Vector3.new(0, 0, a1)) or Vector3.new(0, 0, 0),
        }
    end,
    touch = function(a1) -- Line: 27; types: a1: vector?
        return {
            UserInputType = Enum.UserInputType.Touch,
            Position = a1 or Vector3.new(0, 0, 0),
        }
    end,
}