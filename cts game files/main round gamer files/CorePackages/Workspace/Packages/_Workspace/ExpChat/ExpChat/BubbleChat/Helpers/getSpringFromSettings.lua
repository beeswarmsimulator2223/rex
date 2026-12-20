-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.BubbleChat.Helpers.getSpringFromSettings
-- Decompile time: 0.92 ms

local Parent = (script:FindFirstAncestor("ExpChat")).Parent
local Otter = require(Parent.Otter)

return function(a1, a2) -- Line: 7; upvalues: Otter (val); types: a2: string
    local SizeAnimation = if a2 ~= "size" then a1.TransparencyAnimation else a1.SizeAnimation

    if SizeAnimation.Enabled == false then
        return Otter.instant
    end

    local u9 = {
        dampingRatio = SizeAnimation.SpringDampingRatio,
        frequency = SizeAnimation.SpringFrequency,
    }

    return function(a1) -- Line: 25; upvalues: Otter (upval), u9 (val)
        return Otter.spring(a1, u9)
    end
end