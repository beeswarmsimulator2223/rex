-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceContainer.InExperienceContainer.Http.openWebview
-- Decompile time: 0.69 ms

local HttpService = game:GetService("HttpService")
local GuiService = game:GetService("GuiService")

return function(a1) -- Line: 5; upvalues: HttpService (val), GuiService (val); types: a1: string
    GuiService:BroadcastNotification(
        HttpService:JSONEncode({title = "", presentationStyle = 2, visible = true, url = a1}),
        20
    )
end