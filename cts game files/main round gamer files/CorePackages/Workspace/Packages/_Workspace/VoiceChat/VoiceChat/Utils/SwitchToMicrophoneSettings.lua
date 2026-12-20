-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.VoiceChat.VoiceChat.Utils.SwitchToMicrophoneSettings
-- Decompile time: 2.04 ms

local VoiceChat = script:FindFirstAncestor("VoiceChat")
local dependencies = require(VoiceChat.dependencies)
local Promise = dependencies.Promise
local default = dependencies.LinkingProtocol.LinkingProtocol.default
local SettingsRoute = dependencies.LinkingProtocol.Enums.SettingsRoute

return function() -- Line: 9; upvalues: Promise (val), default (val), SettingsRoute (val)
    return Promise.new(function(a1, a2) -- Line: 10; upvalues: default (upval), SettingsRoute (upval)
        ((default:switchToSettingsApp(SettingsRoute.Microphone)):andThen(function() -- Line: 12; upvalues: a1 (val)
            a1()
        end)):catch(function() -- Line: 15; upvalues: a2 (val)
            a2()
        end)
    end)
end