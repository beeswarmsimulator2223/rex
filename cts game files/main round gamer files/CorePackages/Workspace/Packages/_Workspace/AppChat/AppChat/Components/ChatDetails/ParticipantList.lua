-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatDetails.ParticipantList
-- Decompile time: 9.47 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local SocialLibraries = require(AppChat.SocialLibraries)
local Cryo = require(Parent.Cryo)
local DataHydration = require(Parent.DataHydration)
local React = require(Parent.React)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local UserModel = require(Parent.UserLib).Models.UserModel
local memo = React.memo
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local Logger = require(script.Parent.Logger)
local presenceSortComparator = SocialLibraries.Utils.presenceSortComparator
local SortedList = SocialLibraries.Components.SortedList
local ParticipantEntryRightFrame = require(script.Parent.ParticipantEntryRightFrame)
local ParticipantEntry = require(script.Parent.ParticipantEntry)
local FFlagDebugAppChatEnableDomLocators = require(AppChat.Flags.FFlagDebugAppChatEnableDomLocators)
local DomLocators = require(AppChat.Utils.DomLocators)
local PresenceType = DataHydration.Presence.PresenceEnums.PresenceType
local u68 = DataHydration.Presence.PresenceStore.get()
local u69 = {}
u69[PresenceType.Offline] = UserModel.PresenceType.OFFLINE
u69[PresenceType.Online] = UserModel.PresenceType.ONLINE
u69[PresenceType.InGame] = UserModel.PresenceType.IN_GAME
u69[PresenceType.InStudio] = UserModel.PresenceType.IN_STUDIO
local u82 = {
    entryHeight = 64,
    pendingKey = "Feature.Chat.Label.Pending",
    invitedKey = "Feature.SettingsHub.Label.Invited",
    LayoutOrder = 0,
    entries = {},
}

function u82.onEntryActivated(a1, a2) -- Line: 52; upvalues: Logger (val)
    Logger:warning("onEntryActivated was not passed to ParticipantList")
end

u82.sortComparator = presenceSortComparator

function ParticipantList(a1)
    -- Line: 65
    -- upvalues: Cryo (val), u82 (val), React (val), useLocalization (val), Signals (val), u68 (val), u69 (val)
    -- upvalues: SignalsReact (val), ParticipantEntry (val), FFlagDebugAppChatEnableDomLocators (val), DomLocators (val)
    -- upvalues: ParticipantEntryRightFrame (val), SortedList (val)
    -- types: a1: table
    local metadata, v1, v2, v3, v4
    local u186 = Cryo.Dictionary.join(u82, a1)
    local onEntryActivated = u186.onEntryActivated

    if not onEntryActivated then
        onEntryActivated = u82.onEntryActivated
    end

    local u191 = React.useRef({})
    local u197 = useLocalization({pendingLabelText = u186.pendingKey, invitedLabelText = u186.invitedKey})
    local useMemo = React.useMemo
    local v5 = {u186.entries}
    local v6 = SignalsReact.useSignalState(
        (useMemo(
            function() -- Line: 76; upvalues: Signals (upval), u186 (val), u68 (upval), u69 (upval)
                return Signals.createComputed(function(a1)
                    -- Line: 77
                    -- upvalues: u186 (upval), u68 (upval), u69 (upval)
                    local v1, v2
                    local v3 = {}

                    for k, v in pairs(u186.entries) do
                        v1 = tostring(v.id)
                        v2 = u68.GetPresenceByUserId(v1).data(a1)

                        if v2 then
                            v3[v1] = u69[v2.userPresenceType]
                        end
                    end

                    return v3
                end)
            end,
            v5
        ))
    )

    local function v7(a1) -- Line: 93; upvalues: u191 (val), React (upval); types: a1: string
        if u191.current[a1] == nil then
            u191.current[a1] = (React.createRef())
        end

        return u191.current[a1]
    end

    function v5(a1, a2)
        -- Line: 102
        -- upvalues: u197 (val), u191 (val), React (upval), u186 (val), onEntryActivated (val), ParticipantEntry (upval)
        local metadata = a1.metadata and a1.metadata.isInvited
        local v1 = tostring(a1.id)
        local v2 = {
            userId = a1.id,
            statusText = if not metadata then nil else u197.invitedLabelText,
        }

        if u191.current[v1] == nil then
            u191.current[v1] = (React.createRef())
        end

        local u29 = u191.current[v1]
        local u33 = u186.activeParticipantId == v1

        function v2.onActivated() -- Line: 112; upvalues: u33 (val), onEntryActivated (upval), a1 (val), u29 (val)
            if not u33 then
                onEntryActivated(a1, u29)
            end
        end

        return React.createElement(ParticipantEntry, v2, a1.children)
    end

    local v8 = {}

    for k, v in pairs(u186.entries) do
        v1 = {}
        v2 = v6 and v6[tostring(v.id)] or nil
        v1.presence = v2
        v2 = not v.isLocalUser
        metadata = v.metadata and v.metadata.isPending

        if v2 or metadata then
            v3 = {
                labelText = if not metadata then nil else u197.pendingLabelText,
                shouldShowDots = v2,
            }
            v3.testId = if not FFlagDebugAppChatEnableDomLocators then
                nil
            else
                if not v2 then nil else DomLocators.chatDetailsParticipantMoreButton(v.displayName)

            if not v2 then
                v3.dotsRef = nil
                v3.onDotsActivated = nil
            else
                v4 = tostring(v.id)

                if u191.current[v4] == nil then
                    u191.current[v4] = (React.createRef())
                end

                local u127 = u191.current[v4]
                v3.dotsRef = u127

                function v3.onDotsActivated() -- Line: 140; upvalues: onEntryActivated (val), v (val), u127 (val)
                    onEntryActivated(v, u127)
                end
            end

            v1.children = {rightFrame = React.createElement(ParticipantEntryRightFrame, v3)}
        end

        table.insert(v8, (Cryo.Dictionary.join(v1, v)))
    end

    return React.createElement(
        SortedList,
        {
            entries = v8,
            entryHeight = u186.entryHeight,
            renderEntry = v5,
            sortComparator = u186.sortComparator,
            LayoutOrder = u186.LayoutOrder,
        }
    )
end

return memo(ParticipantList)