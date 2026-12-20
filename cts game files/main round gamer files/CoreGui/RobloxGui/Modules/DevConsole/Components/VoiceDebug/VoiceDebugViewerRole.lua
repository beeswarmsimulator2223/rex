-- Script path: game:GetService("CoreGui").RobloxGui.Modules.DevConsole.Components.VoiceDebug.VoiceDebugViewerRole
-- Decompile time: 1.45 ms

local ShouldShowVoiceDebugRoleViews = require(script.Parent.Parent.ShouldShowVoiceDebugRoleViews)
local GetFFlagDevConsoleVoiceDebugRoleSwitcher = require(script.Parent.Parent.GetFFlagDevConsoleVoiceDebugRoleSwitcher)
local u12 = {player = {"player"}, creator = {"player", "creator"}, builder = {"player", "creator", "builder"}}

local function permittedRoles(a1)
    -- Line: 31
    -- upvalues: GetFFlagDevConsoleVoiceDebugRoleSwitcher (val), u12 (val)
    -- types: a1: string?
    if not GetFFlagDevConsoleVoiceDebugRoleSwitcher() then
        return {}
    end

    return u12[a1 or "builder"] or {"player"}
end

return {
    Player = "player",
    Creator = "creator",
    Builder = "builder",
    isRoleView = function(a1) -- Line: 17; upvalues: ShouldShowVoiceDebugRoleViews (val); types: a1: string?
        if not ShouldShowVoiceDebugRoleViews() then
            return false
        end

        local v1 = true

        if a1 ~= "player" then
            v1 = a1 == "creator"
        end

        return v1
    end,
    resolveTabRole = function(a1) -- Line: 24; upvalues: ShouldShowVoiceDebugRoleViews (val); types: a1: string?
        if not ShouldShowVoiceDebugRoleViews() then
            return "builder"
        end

        return a1 or "builder"
    end,
    permittedRoles = permittedRoles,
    isPermitted = function(a1, a2)
        -- Line: 38
        -- upvalues: GetFFlagDevConsoleVoiceDebugRoleSwitcher (val), permittedRoles (val)
        -- types: a1: string?, a2: string?
        if not GetFFlagDevConsoleVoiceDebugRoleSwitcher() or a2 == nil then
            return false
        end

        return table.find(permittedRoles(a1), a2) ~= nil
    end,
    resolveViewerRole = function(a1, a2)
        -- Line: 48
        -- upvalues: GetFFlagDevConsoleVoiceDebugRoleSwitcher (val), permittedRoles (val)
        -- types: a1: string?, a2: string?
        if not GetFFlagDevConsoleVoiceDebugRoleSwitcher() then
            return nil
        end

        if if not GetFFlagDevConsoleVoiceDebugRoleSwitcher() then
            false
        else
            if a2 ~= nil then table.find(permittedRoles(a1), a2) ~= nil else false then
            return a2
        end

        return a1
    end,
}