-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceCommon.AvatarExperienceCommon.Utils.createSelectorSignal
-- Decompile time: 1.81 ms

local AvatarExperienceCommon = script:FindFirstAncestor("AvatarExperienceCommon")
local Parent = AvatarExperienceCommon.Parent
local Signals = require(Parent.Signals)

require(AvatarExperienceCommon.Hooks.useSelectorSignal)

local function u13(a1, a2) -- Line: 9
    return a1 == a2
end

return function(a1, a2, a3) -- Line: 14; upvalues: Signals (val), u13 (val)
    local u9, v1 = Signals.createSignal((a1:getState()))
    a1.changed:connect(v1)

    return Signals.createComputed(
        function(a1) -- Line: 20; upvalues: a2 (val), u9 (val)
            return a2(u9(a1))
        end,
        a3 or u13
    )
end