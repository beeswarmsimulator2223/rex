-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Telemetry.reportPickedImageUploadFinished
-- Decompile time: 1.64 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
require(BuildExperience.Chat.chatTypes)

local sendBuildExperienceEvent = require(script.Parent.sendBuildExperienceEvent)
require(BuildExperience.FilePicker.startPickedImageUpload)

local function setMilliseconds(a1, a2, a3) -- Line: 12; types: a1: table, a2: string, a3: number?
    if a3 ~= nil then
        a1[a2] = (tostring((math.round(a3 * 1000))))
    end
end

return function(a1, a2, a3) -- Line: 20; upvalues: sendBuildExperienceEvent (val)
    local v1 = {outcome = a2}
    local loadSeconds = a3.loadSeconds

    if loadSeconds ~= nil then
        v1.loadMs = tostring((math.round(loadSeconds * 1000)))
    end

    local uploadSeconds = a3.uploadSeconds

    if uploadSeconds ~= nil then
        v1.uploadMs = tostring((math.round(uploadSeconds * 1000)))
    end

    local moderationSeconds = a3.moderationSeconds

    if moderationSeconds ~= nil then
        v1.moderationMs = tostring((math.round(moderationSeconds * 1000)))
    end

    sendBuildExperienceEvent("CHAT_PHOTO_UPLOAD_FINISHED", a1, v1)
end