-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.Stores.GetChatTooltipStore.promptsApi
-- Decompile time: 4.89 ms

local HttpService = game:GetService("HttpService")
local Parent = script:FindFirstAncestor("ExpChat").Parent
local UrlBuilder = require(Parent.UrlBuilder)
local UrlBuilder_2 = UrlBuilder.UrlBuilder
local UrlBase = UrlBuilder.UrlBase
local ExpChatShared = require(Parent.ExpChatShared)
local u26 = ExpChatShared.Logger:new("ExpChat/" .. script.Name)
local FFlagExpChatUseUnifiedTooltipStore = ExpChatShared.Flags.FFlagExpChatUseUnifiedTooltipStore
local v1 = game:DefineFastFlag("ExpChatUseTooltipPromptStyle", false)
local new = UrlBuilder_2.new
local u46 = new({
    path = "modals-api/v1/prompts",
    base = UrlBase.APIS,
    query = {
        entryPoint = "InExperienceChatWindowOpen",
        promptStyle = if not v1 then "Modal" else "Tooltip",
    },
})()
local u53 = UrlBuilder_2.new({path = "modals-api/v1/prompts/impression", base = UrlBase.APIS})()
local u54 = nil

return {
    fetchAllTooltipEligibility = function(a1, a2)
        -- Line: 87
        -- upvalues: FFlagExpChatUseUnifiedTooltipStore (val), u54 (ref), HttpService (val), u46 (val), u26 (val)
        -- types: a1: function?, a2: function?
        if not FFlagExpChatUseUnifiedTooltipStore then
            return
        end

        if u54 == nil then
            (HttpService:RequestInternal({Method = "GET", Url = u46, Headers = {Accept = "application/json"}})):Start(function(a1_2, a2_2)
                -- Line: 107
                -- upvalues: HttpService (upval), u54 (upval), a1 (val), u26 (upval), a2 (val)
                if a2_2.StatusCode ~= 200 then
                    u54 = {}
                    u26:error("ChatTooltip eligibility request failed: {} {}", tostring(a2_2.StatusCode), a2_2.StatusMessage or "")

                    if a2 then
                        a2()
                    end

                    return
                end

                local success, err = pcall(function() -- Line: 109; upvalues: HttpService (upval), a2_2 (val)
                    return HttpService:JSONDecode(a2_2.Body)
                end)

                if success and err then
                    local customPrompts = err.customPrompts

                    if type(customPrompts) ~= "table" then
                        customPrompts = {}
                    end

                    u54 = customPrompts

                    if not a1 then
                        return
                    end

                    a1({customPrompts = customPrompts})

                    return
                end

                u54 = {}
                u26:error("Failed to decode ChatTooltip eligibility response")

                if not a2 then
                    return
                end

                a2()
            end)
            return
        end

        if a1 then
            a1({customPrompts = u54})
        end
    end,
    reportImpression = function(a1)
        -- Line: 50
        -- upvalues: FFlagExpChatUseUnifiedTooltipStore (val), HttpService (val), u53 (val), u26 (val)
        -- types: a1: string
        if not FFlagExpChatUseUnifiedTooltipStore then
            return
        end

        ;(HttpService:RequestInternal({
            Method = "POST",
            Url = u53,
            Headers = {["Content-Type"] = "application/json"},
            Body = HttpService:JSONEncode({promptType = a1, promptId = a1}),
        })):Start(function(a1_2, a2) -- Line: 69; upvalues: u26 (upval), a1 (val)
            if a2.StatusCode == 200 then
                u26:debug("ChatTooltip impression reported: {}", a1)
                return
            end

            u26:error("ChatTooltip impression failed for {}: {} {}", a1, tostring(a2.StatusCode), a2.StatusMessage or "")
        end)
    end,
}