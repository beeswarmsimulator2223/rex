-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameDetail.GameDetail.PeekView.UseGameDetailsPeekView
-- Decompile time: 0.68 ms

local Parent = (script:FindFirstAncestor("GameDetail")).Parent
local isSubjectToDesktopPolicies = require(Parent.SharedFlags).isSubjectToDesktopPolicies
local Players = game:GetService("Players")

return function() -- Line: 6; upvalues: Players (val), isSubjectToDesktopPolicies (val)
    if not Players.LocalPlayer or isSubjectToDesktopPolicies() then
        return false
    end

    return true
end