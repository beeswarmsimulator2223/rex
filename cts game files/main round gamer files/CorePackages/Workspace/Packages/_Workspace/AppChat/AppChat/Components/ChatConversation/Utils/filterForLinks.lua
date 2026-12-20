-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatConversation.Utils.filterForLinks
-- Decompile time: 6.15 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local Cryo = require(Parent.Cryo)
local ArgCheck = require(Parent.ArgCheck)
local EnumMessageTypes = require(AppChat.Components.ChatConversation.EnumMessageTypes)
local formatMessages = require(script.Parent.formatMessages)
local separateRobloxUrlsFromText = require(script.Parent.RobloxUrlUtils.separateRobloxUrlsFromText)
local FFlagAppChatPlusReferralAssetCard = require(AppChat.Flags.FFlagAppChatPlusReferralAssetCard)

return function(a1, a2)
    -- Line: 18
    -- upvalues: ArgCheck (val), EnumMessageTypes (val), Cryo (val), FFlagAppChatPlusReferralAssetCard (val)
    -- upvalues: formatMessages (val), separateRobloxUrlsFromText (val)
    ArgCheck.isType(a1, "table", "filterForLinks.text")
    ArgCheck.isType(a2, "table", "filterForLinks.whitelistedDomains")

    if a1.messageType == EnumMessageTypes.System then
        return {a1}
    end

    if a1.messageType ~= EnumMessageTypes.Link then
        if a1.content and not a1.moderated then
            if not a1.content:lower():match("%/games[^%d]*(%d+)/?")
                and not a1.content:match("%/share%?.*code=([%w%-]+)") then
                if FFlagAppChatPlusReferralAssetCard
                    and a1.content:match("%/plus%-referral%?.*code=([%w%-]+)") then
                    return formatMessages(separateRobloxUrlsFromText(a1.content), a1)
                end

                return {a1}
            end

            return formatMessages(separateRobloxUrlsFromText(a1.content), a1)
        end

        return {a1}
    end

    if a1.gameLink and a1.gameLink.universeId then
        if a1.content and not a1.moderated then
            if not a1.content:lower():match("%/games[^%d]*(%d+)/?")
                and not a1.content:match("%/share%?.*code=([%w%-]+)") then
                if FFlagAppChatPlusReferralAssetCard
                    and a1.content:match("%/plus%-referral%?.*code=([%w%-]+)") then
                    return formatMessages(separateRobloxUrlsFromText(a1.content), a1)
                end

                return {a1}
            end

            return formatMessages(separateRobloxUrlsFromText(a1.content), a1)
        end

        return {a1}
    end

    return {
        Cryo.Dictionary.join(
            a1,
            {messageType = Cryo.None}
        ),
    }
end