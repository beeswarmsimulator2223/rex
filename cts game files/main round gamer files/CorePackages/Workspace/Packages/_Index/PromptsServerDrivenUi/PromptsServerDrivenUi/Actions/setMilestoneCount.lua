-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.PromptsServerDrivenUi.PromptsServerDrivenUi.Actions.setMilestoneCount
-- Decompile time: 0.52 ms

local Parent = (script:FindFirstAncestor("PromptsServerDrivenUi")).Parent
local HttpService = game:GetService("HttpService")
local UrlBuilder = require(Parent.UrlBuilder).UrlBuilder

return function(a1, a2, a3) -- Line: 7; upvalues: UrlBuilder (val), HttpService (val); types: a2: string, a3: number
    return a1(
        UrlBuilder.fromString("apis:modals-api/v1/prompts/milestones/set")(),
        "POST",
        {postBody = HttpService:JSONEncode({milestoneId = a2, count = a3})}
    )
end