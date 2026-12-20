-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCreation.MomentsCreation.resetCreationFlow
-- Decompile time: 1.40 ms

local MomentsCreation = script:FindFirstAncestor("MomentsCreation")
local Parent = MomentsCreation.Parent
local MomentsCommon = require(Parent.MomentsCommon)

require(MomentsCreation.Enums.CreationFlowState)

local GetCreationFlowStore = require(MomentsCreation.Stores.GetCreationFlowStore)

return function(a1) -- Line: 12; upvalues: GetCreationFlowStore (val), MomentsCommon (val)
    local v1 = GetCreationFlowStore(false)
    local v2 = v1.getTTSAudio(false)

    if v2 ~= nil then
        v2.destroy()
        v1.setTTSAudio(nil)
    end

    v1.clearEdits(a1)

    local FunnelTypes = MomentsCommon.Analytics.FunnelEventNames.FunnelTypes
    local SessionManager = MomentsCommon.Analytics.SessionManager

    SessionManager.endSession(FunnelTypes.CreationFlow)
    SessionManager.endSession(FunnelTypes.MusicEnhancement)
    SessionManager.endSession(FunnelTypes.TextOverlayEnhancement)
    SessionManager.endSession(FunnelTypes.StickerOverlayEnhancement)
    SessionManager.endSession(FunnelTypes.TrimEnhancement)
    SessionManager.endSession(FunnelTypes.VoiceEnhancement)
end