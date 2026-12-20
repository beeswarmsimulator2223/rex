-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.TextChannelWindow.TextChannelWindow.PlayerRoles.getPlayerRoles
-- Decompile time: 1.09 ms

require(script.Parent.IdentityRoleTypes)

local getMockPlayerRoles = require(script.Parent.getMockPlayerRoles)
local FFlagDebugExpChatTextChannelWindowMockPlayerRoles = require(script.Parent.Parent.Flags.FFlagDebugExpChatTextChannelWindowMockPlayerRoles)
local EngineFeatureTextChatPlayerRolesSnapshot = require(script.Parent.Parent.Flags.EngineFeatureTextChatPlayerRolesSnapshot)

return function(a1)
    -- Line: 30
    -- upvalues: FFlagDebugExpChatTextChannelWindowMockPlayerRoles (val), getMockPlayerRoles (val)
    -- upvalues: EngineFeatureTextChatPlayerRolesSnapshot (val)
    -- types: a1: userdata
    if FFlagDebugExpChatTextChannelWindowMockPlayerRoles then
        return getMockPlayerRoles(a1)
    end

    if not EngineFeatureTextChatPlayerRolesSnapshot then
        return {}
    end

    return a1:GetPlayerRolesInternal()
end