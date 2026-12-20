-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Chat.getImageAttachmentStatus
-- Decompile time: 0.64 ms

require(script.Parent.chatTypes)

local u5 = {uploading = "Loading", uploaded = "Ready", failed = "Error"}

return function(a1) -- Line: 12; upvalues: u5 (val)
    if a1.uploadStatus == nil then
        return "Ready"
    end

    return u5[a1.uploadStatus]
end