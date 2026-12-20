-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameChat.BubbleChat.Helpers.getTransparencySpringFromSettings
-- Decompile time: 0.71 ms

local CorePackages = game:GetService("CorePackages")
local Otter = require(CorePackages.Packages.Otter)

return function(a1) -- Line: 5; upvalues: Otter (val)
    local TransparencyAnimation = a1.TransparencyAnimation

    if not TransparencyAnimation.Enabled then
        return Otter.instant
    end

    local u5 = {
        dampingRatio = TransparencyAnimation.SpringDampingRatio,
        frequency = TransparencyAnimation.SpringFrequency,
    }

    return function(a1) -- Line: 15; upvalues: Otter (upval), u5 (val)
        return Otter.spring(a1, u5)
    end
end