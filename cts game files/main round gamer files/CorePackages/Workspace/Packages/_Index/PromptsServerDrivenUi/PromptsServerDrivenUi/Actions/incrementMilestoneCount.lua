-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.PromptsServerDrivenUi.PromptsServerDrivenUi.Actions.incrementMilestoneCount
-- Decompile time: 0.59 ms

local Parent = (script:FindFirstAncestor("PromptsServerDrivenUi")).Parent
local HttpService = game:GetService("HttpService")
local UrlBuilder = require(Parent.UrlBuilder).UrlBuilder

return function(a1, a2) -- Line: 7; upvalues: UrlBuilder (val), HttpService (val); types: a2: string
    return a1(
        UrlBuilder.fromString("apis:modals-api/v1/prompts/milestones/increment")(),
        "POST",
        {postBody = HttpService:JSONEncode({milestoneId = a2})}
    )
end