-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatConversation.Utils.RobloxUrlUtils.separateRobloxUrlsFromText
-- Decompile time: 6.39 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local addMessage = require(script.Parent.Parent.Parent.Utils.addMessage)
local RobloxUrlMap = require(script.Parent.RobloxUrlMap)
local Constants_2 = require(script.Parent.Constants)
local FFlagAppChatFullPlaintextBeforeGameCards = require(AppChat.Flags.FFlagAppChatFullPlaintextBeforeGameCards)
local FFlagAppChatShareLinkV2Fallbacks = require(AppChat.Flags.FFlagAppChatShareLinkV2Fallbacks)
local UrlMatching = require(Parent.UrlMatching)
local Cryo = require(Parent.Cryo)
local Text = require(Parent.AppCommonLib).Text
local UrlProcessor = UrlMatching.UrlProcessor
local Constants = UrlMatching.Constants
local Regex = UrlMatching.Regex
local u55 = Regex.zeroOrOneOf(Regex.SLASH .. Constants_2.LOCALE_LANGUAGE_PATTERN .. Regex.zeroOrOneOf(Regex.DASH .. Constants_2.LOCALE_COUNTRY_PATTERN))
local u66 = UrlProcessor.new(
    {
        protocolStrict = false,
        subdomainStrict = false,
        trimPunctuation = true,
        domainsPatterns = Cryo.List.map(
            Constants_2.ROBLOX_DOMAIN_PATTERNS,
            function(a1) -- Line: 22; upvalues: u55 (val); types: a1: string
                return a1 .. u55
            end
        ),
        subdomainPatterns = {Constants.ANY_DOMAIN_NAME},
    },
    RobloxUrlMap
)

local function prepareMatchesForMessages(a1, a2) -- Line: 36; upvalues: Cryo (val); types: a1: table, a2: string
    return Cryo.List.filterMap(
        a1,
        function(a1) -- Line: 40; upvalues: Cryo (upval), a2 (val)
            local result = a1.result

            if result == nil then
                return nil
            end

            if result.shareLink and result.shareLink.version == 2 then
                return Cryo.Dictionary.join(
                    a1,
                    {
                        result = Cryo.Dictionary.join(
                            result,
                            {
                                shareLink = Cryo.Dictionary.join(
                                    result.shareLink,
                                    {url = a2:sub(a1.startIndex, a1.endIndex)}
                                ),
                            }
                        ),
                    }
                )
            end

            return a1
        end
    )
end

return function(a1)
    -- Line: 58
    -- upvalues: u66 (val), FFlagAppChatShareLinkV2Fallbacks (val), Cryo (val)
    -- upvalues: FFlagAppChatFullPlaintextBeforeGameCards (val), addMessage (val), Text (val)
    -- types: a1: string
    local v1 = {}
    local v2 = u66:process(a1)

    if FFlagAppChatShareLinkV2Fallbacks then
        v2 = Cryo.List.filterMap(
            v2,
            function(a1_2) -- Line: 40; upvalues: Cryo (upval), a1 (val)
                local result = a1_2.result

                if result == nil then
                    return nil
                end

                if result.shareLink and result.shareLink.version == 2 then
                    return Cryo.Dictionary.join(
                        a1_2,
                        {
                            result = Cryo.Dictionary.join(
                                result,
                                {
                                    shareLink = Cryo.Dictionary.join(
                                        result.shareLink,
                                        {url = a1:sub(a1_2.startIndex, a1_2.endIndex)}
                                    ),
                                }
                            ),
                        }
                    )
                end

                return a1_2
            end
        )
    end

    if FFlagAppChatFullPlaintextBeforeGameCards then
        v1 = addMessage(v1, a1)

        for k, n in v2 do
            table.insert(v1, n.result)
        end

        return v1
    end

    if v2 ~= nil and #v2 ~= 0 then
        local v3 = 1

        for i, j in v2 do
            v1 = addMessage(v1, Text.Trim(a1:sub(v3, j.startIndex - 1)))
            table.insert(v1, j.result)

            v3 = j.endIndex + 1
        end

        return addMessage(v1, Text.Trim(a1:sub(v3)))
    end

    return addMessage(v1, a1)
end