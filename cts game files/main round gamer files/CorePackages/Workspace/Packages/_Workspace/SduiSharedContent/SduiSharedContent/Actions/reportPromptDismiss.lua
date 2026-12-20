-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiSharedContent.SduiSharedContent.Actions.reportPromptDismiss
-- Decompile time: 1.07 ms

local SduiSharedContent = script:FindFirstAncestor("SduiSharedContent")
local HttpService = game:GetService("HttpService")
local Parent = SduiSharedContent.Parent
local UrlBuilder = require(Parent.UrlBuilder).UrlBuilder

return function(a1, a2, a3)
    -- Line: 9
    -- upvalues: UrlBuilder (val), HttpService (val)
    -- types: a2: string, a3: string?
    return a1(
        UrlBuilder.fromString("apis:modals-api/v1/prompts/dismiss")(),
        "POST",
        {postBody = HttpService:JSONEncode({promptType = a2, promptId = a3})}
    )
end