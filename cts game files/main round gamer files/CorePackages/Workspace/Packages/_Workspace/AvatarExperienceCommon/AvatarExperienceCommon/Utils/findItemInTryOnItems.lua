-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceCommon.AvatarExperienceCommon.Utils.findItemInTryOnItems
-- Decompile time: 1.11 ms

local Parent = (script:FindFirstAncestor("AvatarExperienceCommon")).Parent
local Dash = require(Parent.Dash)
local getTryOnItemReducerKey = require(script.Parent.getTryOnItemReducerKey)

return function(a1, a2, a3)
    -- Line: 8
    -- upvalues: getTryOnItemReducerKey (val), Dash (val)
    -- types: a1: table, a3: string?
    if a3 then
        return a1[getTryOnItemReducerKey(tostring(a2), a3)]
    end

    return Dash.find(
        a1,
        function(a1) -- Line: 19; upvalues: a2 (val)
            return (tostring(a1.itemId)) == tostring(a2)
        end
    )
end