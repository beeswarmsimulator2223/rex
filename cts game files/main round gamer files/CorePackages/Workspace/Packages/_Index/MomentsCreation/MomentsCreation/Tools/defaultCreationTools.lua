-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCreation.MomentsCreation.Tools.defaultCreationTools
-- Decompile time: 1.25 ms

local MomentsCreation = script:FindFirstAncestor("MomentsCreation")
local Parent = MomentsCreation.Parent
local MomentsCommon = require(Parent.MomentsCommon)

require(MomentsCreation.Types.CreationFlowTypes)

local trimTool = require(MomentsCreation.Tools.trimTool)
local musicTool = require(MomentsCreation.Tools.musicTool)
local textTool = require(MomentsCreation.Tools.textTool)
local generateTextTool = require(MomentsCreation.Tools.generateTextTool)
local stickerTool = require(MomentsCreation.Tools.stickerTool)
local voiceTool = require(MomentsCreation.Tools.voiceTool)
local GetFFlagMomentsStickerButton = MomentsCommon.Flags.GetFFlagMomentsStickerButton
local GetFFlagMomentsTTSAudioOverlay = require(MomentsCreation.Flags.GetFFlagMomentsTTSAudioOverlay)
local FFlagMomentsReframeTool = require(MomentsCreation.Flags.FFlagMomentsReframeTool)
local v1 = {trimTool, musicTool, textTool, generateTextTool}

if GetFFlagMomentsStickerButton() then
    table.insert(v1, stickerTool)
end

if GetFFlagMomentsTTSAudioOverlay and game:GetEngineFeature("TextToSpeechPlatformPreview") then
    table.insert(v1, voiceTool)
end

if FFlagMomentsReframeTool then
    table.insert(v1, (require(MomentsCreation.Tools.reframeTool)))
end

return v1