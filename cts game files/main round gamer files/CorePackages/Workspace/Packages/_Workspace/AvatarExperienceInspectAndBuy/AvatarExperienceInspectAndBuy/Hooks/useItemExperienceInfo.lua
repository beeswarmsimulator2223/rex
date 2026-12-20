-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceInspectAndBuy.AvatarExperienceInspectAndBuy.Hooks.useItemExperienceInfo
-- Decompile time: 0.79 ms

local Parent = script:FindFirstAncestor("AvatarExperienceInspectAndBuy").Parent
local useSelector = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector
local tutils = require(Parent.tutils)

return function(a1) -- Line: 11; upvalues: useSelector (val), tutils (val)
    return (useSelector(
        function(a1_2) -- Line: 12; upvalues: a1 (val)
            if not a1 then
                return nil
            end

            return a1_2.creatingExperiences[tostring(a1)]
        end,
        tutils.deepEqual
    ))
end