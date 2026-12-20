-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Chat.adCampaignEligibilityTool
-- Decompile time: 4.13 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local HttpService = game:GetService("HttpService")
local CreatorAgentChat = require(Parent.DataHydration.CreatorAgentChat)
local adCampaignEligibilityUtils = require(BuildExperience.Components.Ads.adCampaignEligibilityUtils)

return {
    isCompletedEligibilityToolCall = function(a1) -- Line: 12
        local v1 = false

        if a1 ~= nil then
            v1 = false

            if a1.title == "check_ad_campaign_eligibility" then
                v1 = false

                if a1.status == "completed" then
                    v1 = false

                    if type(a1.toolCallId) == "string" then
                        v1 = a1.toolCallId ~= ""
                    end
                end
            end
        end

        return v1
    end,
    decodeCompletedEligibility = function(a1) -- Line: 20; upvalues: HttpService (val), CreatorAgentChat (val)
        local v1 = false

        if a1 ~= nil then
            v1 = false

            if a1.title == "check_ad_campaign_eligibility" then
                v1 = false

                if a1.status == "completed" then
                    v1 = false

                    if type(a1.toolCallId) == "string" then
                        v1 = a1.toolCallId ~= ""
                    end
                end
            end
        end

        if v1 and a1.content ~= nil then
            local content, err, success, v2

            for i, j in a1.content do
                content = j.content

                if j.type == "content"
                    and content ~= nil
                    and content.type == "text"
                    and type(content.text) == "string" then
                    success, err = pcall(HttpService.JSONDecode, HttpService, content.text)

                    if success then
                        v2 = CreatorAgentChat.decodeAdCampaignEligibilityResult(err)

                        if v2 ~= nil then
                            return v2
                        end
                    end
                end
            end

            return nil
        end

        return nil
    end,
    getCardOffers = function(a1) -- Line: 41; upvalues: adCampaignEligibilityUtils (val)
        if a1 ~= nil and a1.userEligible and a1.universeEligible and a1.cardType ~= "none" then
            return adCampaignEligibilityUtils.getSelectableOffers(a1)
        end

        return nil
    end,
}