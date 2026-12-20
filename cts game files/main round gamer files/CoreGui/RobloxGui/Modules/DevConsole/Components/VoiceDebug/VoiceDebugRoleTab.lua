-- Script path: game:GetService("CoreGui").RobloxGui.Modules.DevConsole.Components.VoiceDebug.VoiceDebugRoleTab
-- Decompile time: 2.01 ms

local CorePackages = game:GetService("CorePackages")
local Roact = require(CorePackages.Packages.Roact)
local Immutable = require(script.Parent.Parent.Parent.Immutable)
local MainViewVoiceDebug = require(script.Parent.MainViewVoiceDebug)
local GetFFlagDevConsoleVoiceDebugPlayerVisible = require(script.Parent.Parent.GetFFlagDevConsoleVoiceDebugPlayerVisible)
local VoiceDebugViewerRole = require(script.Parent.VoiceDebugViewerRole)

local function makeRoleTab(a1)
    -- Line: 12
    -- upvalues: GetFFlagDevConsoleVoiceDebugPlayerVisible (val), Roact (val), MainViewVoiceDebug (val), Immutable (val)
    return function(a1_2)
        -- Line: 13
        -- upvalues: GetFFlagDevConsoleVoiceDebugPlayerVisible (upval), Roact (upval), MainViewVoiceDebug (upval)
        -- upvalues: Immutable (upval), a1 (val)
        if not GetFFlagDevConsoleVoiceDebugPlayerVisible() then
            return nil
        end

        return Roact.createElement(
            MainViewVoiceDebug,
            Immutable.JoinDictionaries(
                a1_2,
                {viewerRole = a1}
            )
        )
    end
end

local v1 = {}
local Player = VoiceDebugViewerRole.Player

function v1.Player(a1)
    -- Line: 13
    -- upvalues: GetFFlagDevConsoleVoiceDebugPlayerVisible (val), Roact (val), MainViewVoiceDebug (val), Immutable (val)
    -- upvalues: Player (val)
    if not GetFFlagDevConsoleVoiceDebugPlayerVisible() then
        return nil
    end

    return Roact.createElement(
        MainViewVoiceDebug,
        Immutable.JoinDictionaries(
            a1,
            {viewerRole = Player}
        )
    )
end

local Creator = VoiceDebugViewerRole.Creator

function v1.Creator(a1)
    -- Line: 13
    -- upvalues: GetFFlagDevConsoleVoiceDebugPlayerVisible (val), Roact (val), MainViewVoiceDebug (val), Immutable (val)
    -- upvalues: Creator (val)
    if not GetFFlagDevConsoleVoiceDebugPlayerVisible() then
        return nil
    end

    return Roact.createElement(
        MainViewVoiceDebug,
        Immutable.JoinDictionaries(
            a1,
            {viewerRole = Creator}
        )
    )
end

return v1