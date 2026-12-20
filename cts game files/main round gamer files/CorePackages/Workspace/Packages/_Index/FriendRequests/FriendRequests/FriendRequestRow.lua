-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FriendRequests.FriendRequests.FriendRequestRow
-- Decompile time: 9.59 ms

local Parent = script:FindFirstAncestor("FriendRequests").Parent
local React = require(Parent.React)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local Foundation = require(Parent.Foundation)
local UserList = require(Parent.UserList)
local FFlagUserRowCtaAnalytics = require(Parent.SharedFlags).FFlagUserRowCtaAnalytics
local DataHydration = require(Parent.DataHydration)
local FriendsRequests = require(Parent.DataHydration.FriendsRequests)
local removeAcceptedFriendRequest = require(script.Parent.removeAcceptedFriendRequest)
local useFriendRequestContextInfoSource = require(script.Parent.useFriendRequestContextInfoSource)
local ButtonVariant = Foundation.Enums.ButtonVariant
local ButtonTypes = UserList.Enums.ButtonTypes
local ClientCtaActions = UserList.Enums.ClientCtaActions
local RowLayoutMode = UserList.Enums.RowLayoutMode
local RowSize = UserList.Enums.RowSize
local u52 = {skipFetch = true}
local u55 = Signals.createComputed(function() -- Line: 51
    return nil
end)

local function NOOP() -- Line: 55
end

local function useFriendshipStatus(a1)
    -- Line: 57
    -- upvalues: React (val), DataHydration (val), u52 (val), SignalsReact (val), u55 (val)
    -- types: a1: string
    local v1 = {a1}
    local v2 = React.useMemo(
        function() -- Line: 58; upvalues: DataHydration (upval), a1 (val), u52 (upval)
            return DataHydration.Friends.FriendsStore.get().GetFriendshipStatus(a1, u52)
        end,
        v1
    )

    return SignalsReact.useSignalState(if not v2 then u55 else v2.data)
end

local function usePresence(a1, a2)
    -- Line: 64
    -- upvalues: React (val), DataHydration (val), SignalsReact (val), u55 (val)
    -- types: a1: string, a2: boolean
    local v1 = {a1, a2}
    local v2 = React.useMemo(
        function() -- Line: 65; upvalues: a2 (val), DataHydration (upval), a1 (val)
            if a2 then
                return nil
            end

            return (DataHydration.Presence.PresenceStore.get().GetPresenceByUserId(a1))
        end,
        v1
    )
    local v3 = SignalsReact.useSignalState(if not v2 then u55 else v2.data)

    if v3 then
        return v3.userPresenceType
    end

    return nil
end

local function useAcceptedCtaAction(a1)
    -- Line: 73
    -- upvalues: React (val), ButtonVariant (val), NOOP (val), UserList (val)
    -- types: a1: table?
    return React.useMemo(
        function() -- Line: 74; upvalues: a1 (val), ButtonVariant (upval), NOOP (upval), UserList (upval)
            if a1 == nil then
                return nil
            end

            local v1 = {type = a1.type, variant = ButtonVariant.Standard}
            local onActivated = a1.onActivated or NOOP
            v1.onActivated = onActivated
            v1.isDisabled = if a1.onActivated ~= nil then nil else true
            v1.minWidth = UserList.DefaultPrimaryCtaMinWidth
            v1.maxWidth = UserList.DefaultPrimaryCtaMaxWidth

            return v1
        end,
        {a1}
    )
end

return React.memo(function(a1)
    -- Line: 89
    -- upvalues: useFriendshipStatus (val), usePresence (val), React (val), ButtonVariant (val), NOOP (val)
    -- upvalues: UserList (val), useFriendRequestContextInfoSource (val), ClientCtaActions (val)
    -- upvalues: removeAcceptedFriendRequest (val), FriendsRequests (val), FFlagUserRowCtaAnalytics (val)
    -- upvalues: RowLayoutMode (val)
    -- types: a1: table
    local UserRow, createElement, v1, v2
    local request = a1.request
    local id = request.id
    local v3 = useFriendshipStatus(id)
    local v4 = usePresence(id, a1.hidePresence == true)
    local acceptedCta = a1.acceptedCta
    local v5 = {acceptedCta}
    local v6 = React.useMemo(
        function() -- Line: 74; upvalues: acceptedCta (val), ButtonVariant (upval), NOOP (upval), UserList (upval)
            if acceptedCta == nil then
                return nil
            end

            local v1 = {type = acceptedCta.type, variant = ButtonVariant.Standard}
            local onActivated = acceptedCta.onActivated or NOOP
            v1.onActivated = onActivated
            v1.isDisabled = if acceptedCta.onActivated ~= nil then nil else true
            v1.minWidth = UserList.DefaultPrimaryCtaMinWidth
            v1.maxWidth = UserList.DefaultPrimaryCtaMaxWidth

            return v1
        end,
        v5
    )
    local v7 = useFriendRequestContextInfoSource(request, v3)
    v5 = {id}
    local v8 = React.useCallback(
        function(a1)
            -- Line: 98
            -- upvalues: ClientCtaActions (upval), removeAcceptedFriendRequest (upval), id (val)
            -- upvalues: FriendsRequests (upval)
            if a1 == ClientCtaActions.AcceptFriendRequest then
                removeAcceptedFriendRequest(id)
                return
            end

            if a1 == ClientCtaActions.DeclineFriendRequest then
                FriendsRequests.FriendsRequestsStore.get().removeFriendRequestByUserId(id)
            end
        end,
        v5
    )
    local v9 = true

    if v3 ~= nil then
        v9 = v3 == Enum.FriendStatus.FriendRequestReceived
    end

    v5 = v3 == Enum.FriendStatus.Friend

    if v9 then
        createElement = React.createElement
        UserRow = UserList.UserRow
        v1 = {
            entityId = id,
            analytics = if not FFlagUserRowCtaAnalytics then nil else a1.analytics,
            layoutMode = RowLayoutMode.Wide,
            rowSize = a1.rowSize,
            layoutOrder = a1.layoutOrder,
            onActivated = a1.onActivated,
            primaryClientAction = if not v9 then nil else ClientCtaActions.AcceptFriendRequest,
            secondaryClientAction = if not v9 then
                nil
            else
                if a1.hideDeclineCta then nil else ClientCtaActions.DeclineFriendRequest,
            primaryCta = if not v9 then v6 else nil,
            onClientActionSuccess = v8,
            contextualInfoSource = v7,
            showToast = a1.showToast,
            presence = v4,
        }
        v2 = false

        if a1.shouldShowNewIndicator == true then
            v2 = request.isUnseen == true
        end

        v1.shouldShowNewIndicator = v2

        return createElement(UserRow, v1)
    end

    if v5 and v6 then
        createElement = React.createElement
        UserRow = UserList.UserRow
        v1 = {entityId = id}
        v1.analytics = if not FFlagUserRowCtaAnalytics then nil else a1.analytics
        v1.layoutMode = RowLayoutMode.Wide
        v1.rowSize = a1.rowSize
        v1.layoutOrder = a1.layoutOrder
        v1.onActivated = a1.onActivated
        v1.primaryClientAction = if not v9 then nil else ClientCtaActions.AcceptFriendRequest
        v1.secondaryClientAction = if not v9 then
            nil
        else
            if a1.hideDeclineCta then nil else ClientCtaActions.DeclineFriendRequest
        v1.primaryCta = if not v9 then v6 else nil
        v1.onClientActionSuccess = v8
        v1.contextualInfoSource = v7
        v1.showToast = a1.showToast
        v1.presence = v4
        v2 = false

        if a1.shouldShowNewIndicator == true then
            v2 = request.isUnseen == true
        end

        v1.shouldShowNewIndicator = v2

        return createElement(UserRow, v1)
    end

    return nil
end)