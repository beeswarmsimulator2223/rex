-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ShareSheet.ShareSheet.Components.PeoplePicker.PeoplePickerList.usePeoplePickerListViewModel
-- Decompile time: 15.11 ms

local ShareSheet = script:FindFirstAncestor("ShareSheet")
local Parent = ShareSheet.Parent
local React = require(Parent.React)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local Array = require(Parent.LuauPolyfill).Array
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local UserProfile = require(Parent.DataHydration.UserProfile)
local ShareSheetConstants = require(ShareSheet.ShareSheetConstants)
local formatPeoplePickerUserInfo = require(ShareSheet.Utils.formatPeoplePickerUserInfo)
local matchesQuery = require(ShareSheet.Utils.matchesQuery)
local Recipient = require(ShareSheet.Recipients.Recipient)
local Players = game:GetService("Players")

local function getUserInfoResult(a1) -- Line: 59; upvalues: UserProfile (val); types: a1: string?
    if a1 ~= nil and a1 ~= "" then
        return (UserProfile.getAndFetchUserInfo(a1))
    end

    return nil
end

local function readUserInfo(a1, a2) -- Line: 63
    if a1 == nil then
        return nil, false
    end

    return (a1.info(a2)), a1.status(a2) == "NotReady"
end

local function getRowUserIds(a1, a2) -- Line: 71; upvalues: Recipient (val); types: a2: string
    local v1 = Recipient.getParticipantIds(a1, a2)
    return v1[1] or a2, v1[2]
end

local function filterRecipientsByQuery(a1, a2, a3, a4)
    -- Line: 76
    -- upvalues: Array (val), matchesQuery (val)
    -- types: a1: table, a2: string, a3: table, a4: table
    if a2 == "" then
        return a1
    end

    local u6 = string.lower(a2)

    return Array.filter(
        a1,
        function(a1) -- Line: 86; upvalues: matchesQuery (upval), u6 (val), a3 (val), a4 (val)
            return matchesQuery(u6, a3[a1.id] or "", a4[a1.id] or "")
        end
    )
end

local function getDisplayNames(a1, a2, a3, a4)
    -- Line: 91
    -- upvalues: Recipient (val), formatPeoplePickerUserInfo (val)
    -- types: a2: table, a3: table, a4: string
    local id, primary, second, v1, v2, v3, v4, v5, v6, v7, v8, v9
    local v10 = {}
    local v11 = {}
    local v12 = false
    local v13 = {}
    local v14 = nil
    local v15 = nil
    local v16, v17, v18 = a1, a3, a4

    for i, j in a2, v14, v15 do
        id = j.id
        v1 = Recipient.getName(j, v16)
        v2 = v17[id]

        if v2 then
            primary = v2.primary

            if primary ~= nil then
                v3 = primary.info(v16)
                v4 = primary.status(v16) == "NotReady"
            else
                v3 = nil
                v4 = false
            end

            second = v2.second

            if second ~= nil then
                v5 = second.info(v16)
                v6 = second.status(v16) == "NotReady"
            else
                v5 = nil
                v6 = false
            end

            v7 = v4 or v6

            if v7 then
                v12 = true
            end

            v8 = {displayName = v18}
            v9 = {}

            if not v3 then
                table.insert(v9, v8)
            else
                table.insert(v9, v3)
            end

            if v2.second ~= nil then
                if not v5 then
                    table.insert(v9, v8)
                else
                    table.insert(v9, v5)
                end
            end

            if v1 == "" then
                if not v7 then
                    v1 = formatPeoplePickerUserInfo.formatTitle(v9)
                else
                    v13[id] = true
                end
            end

            if not v7 then
                v10[id] = (formatPeoplePickerUserInfo.formatDescription(v9))
            end
        end

        v11[id] = v1
    end

    return {
        descriptionsByConversationId = v10,
        displayNamesByConversationId = v11,
        isLoading = v12,
        loadingConversationIds = v13,
    }
end

local function useConversationDisplayNames(a1, a2, a3)
    -- Line: 147
    -- upvalues: React (val), Recipient (val), UserProfile (val), Signals (val), getDisplayNames (val)
    -- upvalues: SignalsReact (val)
    -- types: a1: table, a2: string, a3: string
    local v1 = {a2, a1}
    local u9 = React.useMemo(
        function() -- Line: 152; upvalues: a1 (val), a2 (val), Recipient (upval), UserProfile (upval)
            local id, v1, v2, v3
            local v4 = {}
            local v5 = nil
            local v6 = nil

            for i, j in a1, v5, v6 do
                v3 = Recipient.getParticipantIds(j, a2)
                v1 = v3[1] or a2
                v2 = v3[2]
                id = j.id
                v3 = {
                    primary = if v1 == nil then
                        nil
                    else
                        if v1 == "" then nil else UserProfile.getAndFetchUserInfo(v1),
                }
                v3.second = if v2 == nil then
                    nil
                else
                    if v2 == "" then nil else UserProfile.getAndFetchUserInfo(v2)
                v4[id] = v3
            end

            return v4
        end,
        v1
    )

    return SignalsReact.useSignalState(
        (React.useMemo(
            function() -- Line: 164; upvalues: Signals (upval), getDisplayNames (upval), a1 (val), u9 (val), a3 (val)
                return Signals.createComputed(function(a1_2)
                    -- Line: 165
                    -- upvalues: getDisplayNames (upval), a1 (upval), u9 (upval), a3 (upval)
                    return (getDisplayNames(a1_2, a1, u9, a3))
                end)
            end,
            {a1, a3, u9}
        ))
    )
end

return function(a1)
    -- Line: 173
    -- upvalues: Players (val), useLocalization (val), useConversationDisplayNames (val), React (val)
    -- upvalues: filterRecipientsByQuery (val), Recipient (val), ShareSheetConstants (val)
    -- types: a1: table
    local u9 = tostring(Players.LocalPlayer and Players.LocalPlayer.UserId or 0)
    local u19 = useConversationDisplayNames(
        a1.recipients,
        u9,
        (useLocalization({unknownUser = "Feature.Chat.Label.UnknownUser"})).unknownUser
    )
    local displayNamesByConversationId = u19.displayNamesByConversationId
    local useMemo = React.useMemo
    local v1 = {
        displayNamesByConversationId,
        u19.descriptionsByConversationId,
        a1.filterQuery,
        a1.recipients,
    }
    local u29 = useMemo(
        function()
            -- Line: 181
            -- upvalues: filterRecipientsByQuery (upval), a1 (val), displayNamesByConversationId (val), u19 (val)
            return filterRecipientsByQuery(a1.recipients, a1.filterQuery, displayNamesByConversationId, u19.descriptionsByConversationId)
        end,
        v1
    )
    local useMemo_2 = React.useMemo
    local v2 = {
        u19.descriptionsByConversationId,
        u19.loadingConversationIds,
        displayNamesByConversationId,
        u9,
        a1.selectedConversationIds,
        u29,
    }
    local v3 = useMemo_2(
        function()
            -- Line: 198
            -- upvalues: u29 (val), u9 (val), Recipient (upval), u19 (val), displayNamesByConversationId (val), a1 (val)
            local id, v1, v2, v3, v4
            local v5 = table.create(#u29)
            local v6 = nil
            local v7 = nil

            for i, j in u29, v6, v7 do
                id = j.id
                v1 = Recipient.getParticipantIds(j, u9)
                v2 = v1[1] or u9
                v3 = v1[2]
                v4 = {
                    description = u19.descriptionsByConversationId[id],
                    displayName = displayNamesByConversationId[id],
                    id = id,
                    isLoading = u19.loadingConversationIds[id] == true,
                    isSelected = a1.selectedConversationIds[id] == true,
                    primaryUserId = v2,
                    secondUserId = v3,
                }
                v5[i] = v4
            end

            return v5
        end,
        v2
    )
    local isLoading = a1.isLoading or u19.isLoading and #v3 == 0
    v2 = {items = v3}
    local v4 = false

    if #v3 == 0 then
        v4 = not isLoading
    end

    v2.shouldShowEmptyState = v4
    v2.skeletonCount = if not isLoading then 0 else ShareSheetConstants.FIntShareSheetNumAvatarSkeletons

    return v2
end