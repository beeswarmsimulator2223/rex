-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.VoiceChatCore.VoiceChatCore.Flags.GetFFlagBatchVoiceParticipantsUpdates
-- Decompile time: 3.89 ms

local Parent = (script:FindFirstAncestor("VoiceChatCore")).Parent
local IXPServiceWrapper = require(Parent.IXPServiceWrapper).IXPServiceWrapper

game:DefineFastFlag("BatchVoiceParticipantsUpdates", false)

local u21 = game:DefineFastString("ThrottleVoiceParticipantsUpdateLayerName", "Voice.Performance")
local u27 = game:DefineFastString("ThrottleVoiceParticipantsUpdateLayerValue", "BatchVoiceParticipantsUpdates")
local u39 = nil
local u40 = nil

if game:GetFastFlag("BatchVoiceParticipantsUpdates") then
    local success, err = pcall(function() -- Line: 12; upvalues: IXPServiceWrapper (val), u21 (val)
        return IXPServiceWrapper:GetLayerData(u21)
    end)
    u39 = success
    u40 = err
end

return function() -- Line: 17; upvalues: u39 (ref), u40 (ref), u27 (val)
    return game:GetFastFlag("BatchVoiceParticipantsUpdates") and u39 and u40 and u40[u27]
end