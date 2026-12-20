-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.VirtualCursorModular.VirtualCursorModular.Util.getThumbstickInputFromDirectionalInput
-- Decompile time: 1.84 ms

local Parent = script.Parent.Parent
game:GetService("GuiService")
require(Parent.Properties)

return function(a1, a2) -- Line: 8; types: a2: number
    local zero = Vector2.zero

    if a1 == Enum.KeyCode.ButtonUp then
        return (Vector2.new(0, a2))
    end

    if a1 == Enum.KeyCode.ButtonDown then
        return (Vector2.new(0, -a2))
    end

    if a1 == Enum.KeyCode.ButtonLeft then
        return (Vector2.new(-a2, 0))
    end

    if a1 == Enum.KeyCode.ButtonRight then
        zero = Vector2.new(a2, 0)
    end

    return zero
end