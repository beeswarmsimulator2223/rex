-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GameInvite.GameInvite.utils.gameInviteModalHelper
-- Decompile time: 1.32 ms

local GameInvite = script:FindFirstAncestor("GameInvite")
local GameInviteConstants = require(GameInvite.GameInviteConstants)

require(GameInvite.gameInviteModalType)

function isTriggerDDI(a1) -- Line: 5; upvalues: GameInviteConstants (val)
    local v1 = true

    if a1 ~= GameInviteConstants.Triggers.DeveloperSingle then
        v1 = a1 == GameInviteConstants.Triggers.DeveloperMultiple
    end

    return v1
end

function isTriggerGameMenu(a1) -- Line: 9; upvalues: GameInviteConstants (val)
    return a1 == GameInviteConstants.Triggers.GameMenu
end

return {isTriggerDDI = isTriggerDDI, isTriggerGameMenu = isTriggerGameMenu}