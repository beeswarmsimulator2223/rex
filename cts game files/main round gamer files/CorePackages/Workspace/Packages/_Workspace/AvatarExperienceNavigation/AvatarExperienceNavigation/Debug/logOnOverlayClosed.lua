-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceNavigation.AvatarExperienceNavigation.Debug.logOnOverlayClosed
-- Decompile time: 0.47 ms

local Parent = (script:FindFirstAncestor("AvatarExperienceNavigation")).Parent
local u12 = require(Parent.AppDebug).LogTree.logger("ax.rn.overlay")

return function(a1, a2) -- Line: 6; upvalues: u12 (val); types: a2: boolean?
    u12:info("onOverlayClosed {}, captureFocus: {}", a1, a2)
end