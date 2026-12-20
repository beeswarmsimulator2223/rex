-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GameInvite.GameInvite.utils.getCanSendAndCanCustomizeInvites
-- Decompile time: 1.12 ms

local GameInvite = script:FindFirstAncestor("GameInvite")
local networkImpl = (require(GameInvite.GameInviteDependencies)).networkImpl

require(GameInvite.gameInviteModalType)

local GetCanSendAndCanCustomizeInvites = require(GameInvite.Requests.GetCanSendAndCanCustomizeInvites)

return function(a1, a2)
    -- Line: 9
    -- upvalues: GetCanSendAndCanCustomizeInvites (val), networkImpl (val)
    -- types: a2: number?
    local v1, v2 = GetCanSendAndCanCustomizeInvites(networkImpl, a1, a2):await()

    if v1 and v2 and v2.responseBody then
        return v2.responseBody.canPrompt or false, v2.responseBody.canCustomize or false
    end

    return true, false
end