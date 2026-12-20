-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ServerTriggeredModalImpressions.ServerTriggeredModalImpressions.postPromptImpression
-- Decompile time: 1.63 ms

local HttpService = game:GetService("HttpService")
local Parent = script:FindFirstAncestor("ServerTriggeredModalImpressions").Parent
local Promise = require(Parent.Promise)
local u25 = (require(Parent.UrlBuilder)).UrlBuilder.new({
    path = "modals-api/v1/prompts/impression",
    base = (require(Parent.UrlBuilder)).UrlBase.APIS,
})

return function(a1, a2, a3)
    -- Line: 15
    -- upvalues: u25 (val), HttpService (val), Promise (val)
    -- types: a2: string, a3: string?
    local success, err = pcall(function()
        -- Line: 16
        -- upvalues: a1 (val), u25 (upval), HttpService (upval), a2 (val), a3 (val)
        return a1(
            u25(),
            "POST",
            {postBody = HttpService:JSONEncode({promptType = a2, promptId = a3})}
        )
    end)

    if not success then
        return Promise.reject(err)
    end

    return err
end