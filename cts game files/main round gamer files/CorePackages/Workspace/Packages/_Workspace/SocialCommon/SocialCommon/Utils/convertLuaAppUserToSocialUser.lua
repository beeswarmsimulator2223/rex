-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SocialCommon.SocialCommon.Utils.convertLuaAppUserToSocialUser
-- Decompile time: 0.84 ms

local Parent = (script:FindFirstAncestor("SocialCommon")).Parent
local Dash = require(Parent.Dash)

return function(a1) -- Line: 13; upvalues: Dash (val); types: a1: table
    return Dash.join(
        a1,
        {name = a1.username, gameInstanceId = a1.gameId}
    )
end