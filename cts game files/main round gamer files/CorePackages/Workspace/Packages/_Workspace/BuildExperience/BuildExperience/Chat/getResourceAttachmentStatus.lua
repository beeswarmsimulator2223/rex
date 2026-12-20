-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Chat.getResourceAttachmentStatus
-- Decompile time: 0.62 ms

require(script.Parent.chatTypes)
return function(a1) -- Line: 4
    if a1.type == "resource" and a1.loadStatus ~= nil then
        return a1.loadStatus
    end

    return "Ready"
end