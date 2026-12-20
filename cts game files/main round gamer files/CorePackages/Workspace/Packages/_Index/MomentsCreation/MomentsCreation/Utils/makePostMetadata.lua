-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCreation.MomentsCreation.Utils.makePostMetadata
-- Decompile time: 7.33 ms

local MomentsCreation = script:FindFirstAncestor("MomentsCreation")
local Parent = MomentsCreation.Parent

require(Parent.MomentsTypes)

local GetFFlagMomentsTTSAudioOverlay = require(MomentsCreation.Flags.GetFFlagMomentsTTSAudioOverlay)
local FFlagMomentsTextOverlayV2Redesign = require(Parent.MomentsCommon).Flags.FFlagMomentsTextOverlayV2Redesign
local FFlagMomentsCommentsCreatorControl = require(MomentsCreation.Flags.FFlagMomentsCommentsCreatorControl)
local FFlagMomentsCreationSessionId = require(MomentsCreation.Flags.FFlagMomentsCreationSessionId)

local function enumName(a1) -- Line: 19
    if typeof(a1) == "EnumItem" then
        return a1.Name
    end

    return a1
end

local function convertTextOverlayStyle(a1) -- Line: 23; upvalues: FFlagMomentsTextOverlayV2Redesign (val)
    local Name, Name_2
    local v1 = {}

    if not FFlagMomentsTextOverlayV2Redesign then
        Name = a1.font.Name
    else
        local font = a1.font
        Name = if typeof(font) ~= "EnumItem" then font else font.Name
    end

    v1.font = Name
    v1.fontColor = {a1.fontColor.R, a1.fontColor.G, a1.fontColor.B}
    v1.fontSize = a1.fontSize

    if not FFlagMomentsTextOverlayV2Redesign then
        Name_2 = a1.textXAlignment.Name
    else
        local textXAlignment = a1.textXAlignment
        Name_2 = if typeof(textXAlignment) ~= "EnumItem" then textXAlignment else textXAlignment.Name
    end

    v1.textXAlignment = Name_2

    return v1
end

local function convertTextOverlay(a1) -- Line: 34; upvalues: convertTextOverlayStyle (val)
    return {
        text = a1.text,
        rotation = a1.rotation,
        scale = a1.scale,
        zIndex = a1.zIndex,
        position = {a1.position.X.Scale, a1.position.Y.Scale},
        textOverlayStyle = convertTextOverlayStyle(a1.textOverlayStyle),
    }
end

return function(a1, a2, a3)
    -- Line: 45
    -- upvalues: FFlagMomentsCreationSessionId (val), FFlagMomentsCommentsCreatorControl (val), convertTextOverlay (val)
    -- upvalues: GetFFlagMomentsTTSAudioOverlay (val), FFlagMomentsTextOverlayV2Redesign (val)
    -- types: a3: string?
    local v1
    local v2 = {caption = a1.description}

    if FFlagMomentsCreationSessionId and a3 ~= nil and a3 ~= "" then
        v2.creationSessionId = a3
    end

    if FFlagMomentsCommentsCreatorControl and a1.commentsEnabled == false then
        v2.commentsEnabled = false
    end

    local captureType = a1.captureType

    if (if typeof(captureType) ~= "EnumItem" then captureType else captureType.Name)
        == Enum.CaptureType.Screenshot.Name then
        v2.widthPixels = a1.widthPixels
        v2.heightPixels = a1.heightPixels
    end

    if a1.edits then
        if a1.edits.music then
            v2.music = {
                assetId = a1.edits.music.assetId,
                startTime = a1.edits.music.startTime,
            }
        end

        if a1.edits.trim then
            v2.trim = {
                startTime = a1.edits.trim.startTime,
                endTime = a1.edits.trim.endTime,
            }
        end

        if a1.edits.textOverlays then
            local v3 = {}

            for i, j in a1.edits.textOverlays do
                table.insert(v3, (convertTextOverlay(j)))
            end

            v2.textOverlays = v3
        end

        if GetFFlagMomentsTTSAudioOverlay
            and a1.edits.tts
            and a1.edits.tts.text ~= nil
            and a1.edits.tts.text ~= "" then
            local tts = a1.edits.tts
            v2.textToSpeech = {
                {
                    pitch = 0,
                    speed = 1,
                    text = tts.text,
                    voiceId = tts.voiceId,
                    startTime = tts.startTime,
                },
            }
        end
    end

    if not a1.universeIdOverride then
        local universeId = a1.universeId
    end

    local universeId_2 = a1.universeId
    local universeIdOverride = if universeId_2 == nil then
        a1.universeIdOverride
    else
        if not (universeId_2 > 0) then a1.universeIdOverride else universeId_2

    if universeIdOverride and a1.placeId then
        v2.primaryCta = {experienceId = universeIdOverride, placeId = a1.placeId}
    end

    if not FFlagMomentsTextOverlayV2Redesign then
        v1 = a1.captureType == Enum.CaptureType.Video
    else
        local captureType_2 = a1.captureType
        v1 = (if typeof(captureType_2) ~= "EnumItem" then captureType_2 else captureType_2.Name)
            == Enum.CaptureType.Video.Name
    end

    if v1 then
        v2.durationSeconds = a1.assetTotalDuration
    end

    if a2 ~= nil then
        v2.media = {
            {
                capture = a2,
                widthPixels = v2.widthPixels,
                heightPixels = v2.heightPixels,
                durationSeconds = v2.durationSeconds,
                trim = v2.trim,
            },
        }
        v2.widthPixels = nil
        v2.heightPixels = nil
        v2.durationSeconds = nil
        v2.trim = nil
    end

    return v2
end