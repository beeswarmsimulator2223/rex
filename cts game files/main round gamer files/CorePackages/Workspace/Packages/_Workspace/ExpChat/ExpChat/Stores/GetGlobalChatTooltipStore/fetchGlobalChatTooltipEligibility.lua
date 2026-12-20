-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.Stores.GetGlobalChatTooltipStore.fetchGlobalChatTooltipEligibility
-- Decompile time: 5.55 ms

local HttpService = game:GetService("HttpService")
local Parent = script:FindFirstAncestor("ExpChat").Parent
local UrlBuilder = require(Parent.UrlBuilder)
local UrlBuilder_2 = UrlBuilder.UrlBuilder
local UrlBase = UrlBuilder.UrlBase
local u26 = (require(Parent.ExpChatShared)).Logger:new("ExpChat/" .. script.Name)
local u32 = UrlBuilder_2.new({
    path = "modals-api/v1/prompts",
    base = UrlBase.APIS,
    query = {entryPoint = "InExperienceChatWindowOpen", promptStyle = "Modal"},
})()
local u37 = UrlBuilder_2.new({path = "modals-api/v1/prompts/impression", base = UrlBase.APIS})()
local u38 = nil

return {
    fetchEligibility = function(a1, a2)
        -- Line: 66
        -- upvalues: u38 (ref), HttpService (val), u32 (val), u26 (val)
        -- types: a1: function?, a2: function?
        if u38 == nil then
            (HttpService:RequestInternal({Method = "GET", Url = u32, Headers = {Accept = "application/json"}})):Start(function(a1_2, a2_2)
                -- Line: 82
                -- upvalues: HttpService (upval), u38 (upval), a1 (val), u26 (upval), a2 (val)
                if a2_2.StatusCode ~= 200 then
                    u38 = false
                    u26:error("GlobalChatTooltip eligibility request failed: {} {}", tostring(a2_2.StatusCode), a2_2.StatusMessage or "")

                    if a2 then
                        a2()
                    end

                    return
                end

                local success, err = pcall(function() -- Line: 84; upvalues: HttpService (upval), a2_2 (val)
                    return HttpService:JSONDecode(a2_2.Body)
                end)

                if success and err then
                    local customPrompts = err.customPrompts
                    local v1 = false

                    if customPrompts ~= nil then
                        v1 = false

                        if type(customPrompts) == "table" then
                            v1 = customPrompts.GlobalChatTooltip ~= nil
                        end
                    end

                    u38 = v1

                    if not a1 then
                        return
                    end

                    a1({shouldShowTooltip = v1})

                    return
                end

                u38 = false
                u26:error("Failed to decode GlobalChatTooltip eligibility response")

                if not a2 then
                    return
                end

                a2()
            end)
            return
        end

        if a1 then
            a1({shouldShowTooltip = u38})
        end
    end,
    reportImpression = function() -- Line: 34; upvalues: HttpService (val), u37 (val), u26 (val)
        (HttpService:RequestInternal({
            Method = "POST",
            Url = u37,
            Headers = {["Content-Type"] = "application/json"},
            Body = HttpService:JSONEncode({promptType = "GlobalChatTooltip", promptId = "GlobalChatTooltip"}),
        })):Start(function(a1, a2) -- Line: 49; upvalues: u26 (upval)
            if a2.StatusCode == 200 then
                u26:debug("GlobalChatTooltip impression reported")
                return
            end

            u26:error("GlobalChatTooltip impression failed: {} {}", tostring(a2.StatusCode), a2.StatusMessage or "")
        end)
    end,
}