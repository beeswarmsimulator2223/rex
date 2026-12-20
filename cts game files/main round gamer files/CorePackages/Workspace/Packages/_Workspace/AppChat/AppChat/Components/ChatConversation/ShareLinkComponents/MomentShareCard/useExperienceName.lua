-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatConversation.ShareLinkComponents.MomentShareCard.useExperienceName
-- Decompile time: 2.18 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local GameGetGameInfoStore = require(Parent.DataHydration.GameGetGameInfoStore)
local DataStatus = require(Parent.DataHydration).DataStatus
local FFlagAppChatMomentShareCardLoadingSkeletons = require(AppChat.Flags.FFlagAppChatMomentShareCardLoadingSkeletons)
local u26 = Signals.createComputed(function() -- Line: 12
    return nil
end)

return function(a1, a2)
    -- Line: 21
    -- upvalues: GameGetGameInfoStore (val), SignalsReact (val), u26 (val)
    -- upvalues: FFlagAppChatMomentShareCardLoadingSkeletons (val), DataStatus (val)
    -- types: a1: number?, a2: boolean
    local v1 = if not a1 then nil else if a1 == 0 then nil else tostring(a1)
    local v2 = if not a2 then
        nil
    else
        if not v1 then nil else GameGetGameInfoStore(false).getAndFetchGameInfo(v1)
    local v3 = SignalsReact.useSignalState(if not v2 then u26 else v2.data)
    local v4 = nil

    if FFlagAppChatMomentShareCardLoadingSkeletons then
        v4 = SignalsReact.useSignalState(if not v2 then u26 else v2.status)
    end

    return {
        name = if not v3 then nil else v3.name,
        isLoading = v4 == DataStatus.NotReady,
    }
end