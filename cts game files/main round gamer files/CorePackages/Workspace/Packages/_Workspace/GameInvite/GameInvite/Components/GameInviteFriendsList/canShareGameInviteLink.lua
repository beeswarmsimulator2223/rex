-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GameInvite.GameInvite.Components.GameInviteFriendsList.canShareGameInviteLink
-- Decompile time: 1.03 ms

local GameInvite = script:FindFirstAncestor("GameInvite")
local ServerType = require(GameInvite.Enums.ServerType)

return function(a1, a2, a3) -- Line: 10; upvalues: ServerType (val); types: a1: number, a2: table, a3: boolean?
    local isCoreScript = false

    if a1 > 0 then
        isCoreScript = a2.isCoreScript

        if isCoreScript then
            isCoreScript = false

            if a2.serverType == ServerType.StandardServer then
                isCoreScript = a3 == true
            end
        end
    end

    return isCoreScript
end