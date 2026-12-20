-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SocialCommon.SocialCommon.Hooks.useIsWideMode
-- Decompile time: 0.75 ms

local Parent = script:FindFirstAncestor("SocialCommon").Parent
local FormFactor = require(Parent.FormFactor)
local useSelector = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector

return function() -- Line: 7; upvalues: useSelector (val), FormFactor (val)
    return useSelector(function(a1) -- Line: 8; upvalues: FormFactor (upval)
        return a1.FormFactor == FormFactor.Enums.FormFactor.WIDE
    end)
end