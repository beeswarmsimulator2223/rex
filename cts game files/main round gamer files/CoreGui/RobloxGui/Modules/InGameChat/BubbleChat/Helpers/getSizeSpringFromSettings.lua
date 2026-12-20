-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameChat.BubbleChat.Helpers.getSizeSpringFromSettings
-- Decompile time: 0.50 ms

local CorePackages = game:GetService("CorePackages")
local Otter = require(CorePackages.Packages.Otter)

return function(a1) -- Line: 5; upvalues: Otter (val)
    local SizeAnimation = a1.SizeAnimation

    if not SizeAnimation.Enabled then
        return Otter.instant
    end

    local u5 = {
        dampingRatio = SizeAnimation.SpringDampingRatio,
        frequency = SizeAnimation.SpringFrequency,
    }

    return function(a1) -- Line: 15; upvalues: Otter (upval), u5 (val)
        return Otter.spring(a1, u5)
    end
end