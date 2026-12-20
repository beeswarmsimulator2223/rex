-- Script path: game:GetService("CoreGui").RobloxGui.Modules.AbuseReportMenu.V2.inExpChatMessagesLoader
-- Decompile time: 6.01 ms

local CorePackages = game:GetService("CorePackages")
local LocalizationService = game:GetService("LocalizationService")
local Players = game:GetService("Players")
local ExpChat = require(CorePackages.Workspace.Packages.ExpChat)
local ExpChatShared = require(CorePackages.Workspace.Packages.ExpChatShared)
local Localization = (require(CorePackages.Workspace.Packages.InExperienceLocales)).Localization
local Promise = require(CorePackages.Packages.Promise)
local SharedFlags = require(CorePackages.Workspace.Packages.SharedFlags)
local ExpChatMessageHelpers = require(script.Parent.ExpChatMessageHelpers)
local enrichMissingUsernames = require(script.Parent.inExpChatMessagesLoaderUsernameEnrichment).enrichMissingUsernames
local ChannelTabDisplayLabel = ExpChatShared.ChannelTabDisplayLabel
local GetChannelTabsStore = ExpChat.Stores.GetChannelTabsStore
local FFlagExpChatUseChannelTabsStore = SharedFlags.FFlagExpChatUseChannelTabsStore
local FFlagExpChatUseSharedChannelTabDisplayLabel = SharedFlags.FFlagExpChatUseSharedChannelTabDisplayLabel
local u58 = Localization.new(LocalizationService.RobloxLocaleId)

local function getLocalizedChannelTabLabels() -- Line: 21; upvalues: ChannelTabDisplayLabel (val), u58 (val)
    local LocalizationKeys = ChannelTabDisplayLabel.LocalizationKeys
    return {
        yourServer = u58:Format(LocalizationKeys.yourServer),
        moreServers = u58:Format(LocalizationKeys.moreServers),
        friends = u58:Format(LocalizationKeys.friends),
        system = u58:Format(LocalizationKeys.system),
        team = u58:Format(LocalizationKeys.team),
    }
end

return {
    type = "groupedListItem",
    fetch = function(a1)
        -- Line: 37
        -- upvalues: ExpChatShared (val), Promise (val), ExpChatMessageHelpers (val), u58 (val)
        -- upvalues: FFlagExpChatUseSharedChannelTabDisplayLabel (val), ChannelTabDisplayLabel (val)
        -- upvalues: enrichMissingUsernames (val), GetChannelTabsStore (val), getLocalizedChannelTabLabels (val)
        -- upvalues: FFlagExpChatUseChannelTabsStore (val), Players (val)
        local ChannelTabs, type, v1, v2, v3, v4, v5, v6, v7
        local store = ExpChatShared.context.store

        if not store then
            return Promise.resolve({})
        end

        local v8 = store:getState()
        local messagesStore = ExpChatShared.context.messagesStore

        if not messagesStore then
            return Promise.resolve({})
        end

        local v9 = messagesStore.getByMessageId(false) or {}
        local v10 = messagesStore.getWindowMessagesInOrder(false) or {}
        local v11 = messagesStore.getWindowMessagesInOrderByTabId(false) or {}
        local translator = ExpChatShared.context.translator

        if not ExpChatMessageHelpers.areChannelTabsEnabled() then
            local v12
            local v13 = {}
            local v14 = {}

            for i3, j in ipairs(v10) do
                v12 = v9[j]

                if v12 then
                    if not v12.textChannel then
                        table.insert(v14, j)
                    else
                        table.insert(v13, j)
                    end
                end
            end

            v1 = {}
            v2 = ExpChatMessageHelpers.collectItems(v9, v13)

            ExpChatMessageHelpers.annotateWhisperItems(v2, v9, u58:Format("Feature.ReportAbuse.Label.SentPrivately"))

            if #v2 > 0 then
                table.insert(
                    v1,
                    {
                        id = ExpChatMessageHelpers.CHANNEL_GENERAL,
                        label = u58:Format(if not FFlagExpChatUseSharedChannelTabDisplayLabel then "CoreScripts.TextChat.ChannelTabs.Here" else ChannelTabDisplayLabel.LocalizationKeys.yourServer),
                        items = v2,
                    }
                )
            end

            v3 = ExpChatMessageHelpers.collectItems(v9, v14)

            if #v3 > 0 then
                table.insert(
                    v1,
                    {
                        id = ExpChatMessageHelpers.CHANNEL_GLOBAL,
                        label = u58:Format("CoreScripts.TextChat.ChannelTabs.Global2"),
                        items = v3,
                    }
                )
            end

            return enrichMissingUsernames(v1)
        end

        local allTextChannels = v8.TextChannels and v8.TextChannels.allTextChannels or {}
        local allChannelTabs = GetChannelTabsStore(false).getChannelTabsState(false).allChannelTabs
        v1 = if not FFlagExpChatUseSharedChannelTabDisplayLabel then nil else getLocalizedChannelTabLabels()
        v2 = {}
        v3 = {}

        for k, v in pairs(v11) do
            v4 = ExpChatMessageHelpers.collectItems(v9, v)

            if #v4 > 0 then
                if not FFlagExpChatUseSharedChannelTabDisplayLabel then
                    v5 = ExpChatMessageHelpers.localizeString(translator, ExpChatMessageHelpers.formatChannelLabel(k, allTextChannels[k]))
                else
                    if not FFlagExpChatUseChannelTabsStore then
                        ChannelTabs = v8.ChannelTabs and v8.ChannelTabs.allChannelTabs
                        v7 = ChannelTabs and ChannelTabs[k]
                        type = if not v7 then nil else v7.Type
                    else
                        v6 = allChannelTabs[k]
                        type = if not v6 then nil else v6.type
                    end

                    v5 = if not type then
                        k
                    else
                        ChannelTabDisplayLabel.getDisplayLabel(type, k, allTextChannels[k], Players.LocalPlayer, v1)
                end

                table.insert(v3, k)

                v2[k] = {id = k, label = v5, items = v4}
            end
        end

        table.sort(
            v3,
            function(a1, a2) -- Line: 159; upvalues: allChannelTabs (val), ExpChatMessageHelpers (upval)
                local v1 = allChannelTabs[a1]
                local v2 = allChannelTabs[a2]

                if v1 and v2 then
                    return v1.tabIndex < v2.tabIndex
                end

                if v1 then
                    return true
                end

                if v2 then
                    return false
                end

                if a1 == ExpChatMessageHelpers.CHANNEL_GENERAL then
                    return true
                end

                if a2 == ExpChatMessageHelpers.CHANNEL_GENERAL then
                    return false
                end

                return a1 < a2
            end
        )

        local v15 = {}

        for i, i2 in ipairs(v3) do
            table.insert(v15, v2[i2])
        end

        return enrichMissingUsernames(v15)
    end,
}