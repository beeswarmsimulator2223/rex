-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Chat.getImageAttachmentKind
-- Decompile time: 0.39 ms

require(script.Parent.chatTypes)
return function(a1) -- Line: 3
    if a1.capture ~= nil then
        return "Capture"
    end

    return "Photo"
end