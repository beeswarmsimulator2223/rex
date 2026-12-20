-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialServerDrivenUi.SocialServerDrivenUi.Actions.SduiRequestFriendshipAction
-- Decompile time: 4.45 ms

local SocialServerDrivenUi = script:FindFirstAncestor("SocialServerDrivenUi")
local Parent = SocialServerDrivenUi.Parent
local SduiCoreSystem = require(Parent.SduiCoreSystem)
local SduiErrorType = SduiCoreSystem.SduiErrors.SduiErrorType
local SduiActionType = SduiCoreSystem.SduiActionType
local FriendsStore = require(Parent.DataHydration).Friends.FriendsStore
local friendsStoreChallengeNetwork = require(SocialServerDrivenUi.Networking.friendsStoreChallengeNetwork)
local SetCurrentToastMessage = require(Parent.ToastRodux).Actions.SetCurrentToastMessage
local Enums = (require(Parent.FriendsNetworking)).Enums
local firePlayerFriendAddTelemetry = require(SocialServerDrivenUi.Analytics.firePlayerFriendAddTelemetry)
local FFlagSduiSearchPeoplePlayerTileTelemetry = require(Parent.SharedFlags).FFlagSduiSearchPeoplePlayerTileTelemetry
local u41 = Enums.FriendshipOriginSourceType.PlayerSearch.rawValue()

return function(a1, a2, a3)
    -- Line: 25
    -- upvalues: SduiErrorType (val), SduiActionType (val), u41 (val), FriendsStore (val)
    -- upvalues: friendsStoreChallengeNetwork (val), SetCurrentToastMessage (val)
    -- upvalues: FFlagSduiSearchPeoplePlayerTileTelemetry (val), firePlayerFriendAddTelemetry (val)
    local actionParams = a1 and a1.actionParams or nil

    if actionParams == nil then
        a3.dependencies.logger.reportError(
            SduiErrorType.InvalidActionParams,
            {message = "Missing actionParams", name = SduiActionType.RequestFriendship},
            a3.appPage
        )
        return
    end

    local targetUserId = actionParams.targetUserId

    if targetUserId ~= nil and targetUserId ~= "" then
        local source = actionParams.source
        local v1 = if typeof(source) ~= "string" then u41 else if source == "" then u41 else source

        ;((FriendsStore.get().RequestFriendship(targetUserId, v1, nil, friendsStoreChallengeNetwork)):andThen(function()
            -- Line: 54
            -- upvalues: a3 (val), SetCurrentToastMessage (upval)
            a3.dependencies.dispatch(
                SetCurrentToastMessage({toastMessage = "Feature.Friends.Action.FriendRequestSent", isLocalized = false})
            )
        end)):catch(function() -- Line: 60; upvalues: a3 (val), SetCurrentToastMessage (upval)
            a3.dependencies.dispatch(
                SetCurrentToastMessage({toastMessage = "Feature.Toast.NetworkingError.SomethingIsWrong", isLocalized = false})
            )
        end)

        if FFlagSduiSearchPeoplePlayerTileTelemetry then
            firePlayerFriendAddTelemetry(targetUserId, a2, a3)
        end

        return
    end

    a3.dependencies.logger.reportError(
        SduiErrorType.InvalidActionParams,
        {
            message = "Missing actionParam: targetUserId",
            propName = "targetUserId",
            name = SduiActionType.RequestFriendship,
        },
        a3.appPage
    )
end