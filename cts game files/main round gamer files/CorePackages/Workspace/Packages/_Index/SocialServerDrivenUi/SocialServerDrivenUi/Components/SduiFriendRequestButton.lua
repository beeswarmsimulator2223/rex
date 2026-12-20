-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialServerDrivenUi.SocialServerDrivenUi.Components.SduiFriendRequestButton
-- Decompile time: 5.96 ms

local SocialServerDrivenUi = script:FindFirstAncestor("SocialServerDrivenUi")
local Parent = SocialServerDrivenUi.Parent
local React = require(Parent.React)
local RoactUtils = require(Parent.RoactUtils)
local Foundation = require(Parent.Foundation)
local SduiCoreSystem = require(Parent.SduiCoreSystem)
local SignalsReact = require(Parent.SignalsReact)
local SharedFlags = require(Parent.SharedFlags)
local useDispatch = RoactUtils.Hooks.RoactRodux.useDispatch
local firePlayerFriendAddTelemetry = require(SocialServerDrivenUi.Analytics.firePlayerFriendAddTelemetry)
local SduiRequestFriendshipAction = require(SocialServerDrivenUi.Actions.SduiRequestFriendshipAction)
local getCurrentUserId = require(SocialServerDrivenUi.Common.getCurrentUserId)
local FriendsStore = require(Parent.DataHydration).Friends.FriendsStore
local friendsStoreChallengeNetwork = require(SocialServerDrivenUi.Networking.friendsStoreChallengeNetwork)
local SetCurrentToastMessage = require(Parent.ToastRodux).Actions.SetCurrentToastMessage
local Enums_2 = (require(Parent.FriendsNetworking)).Enums
local SduiActionType = SduiCoreSystem.SduiActionType
local IconButton = Foundation.IconButton
local Enums = Foundation.Enums
local FFlagSduiSearchPeoplePlayerTileTelemetry = SharedFlags.FFlagSduiSearchPeoplePlayerTileTelemetry
local FFlagSduiFriendRequestButtonHideForSelf = require(SocialServerDrivenUi.Flags.FFlagSduiFriendRequestButtonHideForSelf)
local Small = Enums.InputSize.Small
local u70 = Enums_2.FriendshipOriginSourceType.PlayerSearch.rawValue()

return React.memo(function(a1)
    -- Line: 64
    -- upvalues: useDispatch (val), SignalsReact (val), FriendsStore (val), React (val)
    -- upvalues: SduiRequestFriendshipAction (val), SduiActionType (val), u70 (val), friendsStoreChallengeNetwork (val)
    -- upvalues: SetCurrentToastMessage (val), FFlagSduiSearchPeoplePlayerTileTelemetry (val)
    -- upvalues: firePlayerFriendAddTelemetry (val), FFlagSduiFriendRequestButtonHideForSelf (val)
    -- upvalues: getCurrentUserId (val), IconButton (val), Enums (val), Small (val)
    -- types: a1: table
    local userId = a1.userId
    local u3 = useDispatch()
    local v1 = SignalsReact.useSignalState(FriendsStore.get().GetFriendshipStatus(userId or "").data)
    local u18 = true

    if v1 ~= Enum.FriendStatus.FriendRequestSent then
        u18 = v1 == Enum.FriendStatus.FriendRequestReceived
    end

    local useCallback = React.useCallback
    local v2 = {u18, userId, a1.source, u3, a1.analyticsContext, a1.sduiContext}
    local v3 = useCallback(
        function()
            -- Line: 79
            -- upvalues: u18 (val), userId (val), a1 (val), SduiRequestFriendshipAction (upval), SduiActionType (upval)
            -- upvalues: u70 (upval), FriendsStore (upval), friendsStoreChallengeNetwork (upval), u3 (val)
            -- upvalues: SetCurrentToastMessage (upval), FFlagSduiSearchPeoplePlayerTileTelemetry (upval)
            -- upvalues: firePlayerFriendAddTelemetry (upval)
            if not u18 and userId ~= nil then
                if a1.sduiContext then
                    SduiRequestFriendshipAction(
                        {
                            actionType = SduiActionType.RequestFriendship,
                            actionParams = {targetUserId = userId, source = a1.source},
                        },
                        a1.analyticsContext,
                        a1.sduiContext
                    )
                    return
                end

                local source_2 = if typeof(a1.source) ~= "string" then
                    u70
                else
                    if a1.source == "" then u70 else a1.source
                ;((FriendsStore.get().RequestFriendship(userId, source_2, nil, friendsStoreChallengeNetwork)):andThen(function()
                    -- Line: 98
                    -- upvalues: u3 (upval), SetCurrentToastMessage (upval)
                    u3(
                        SetCurrentToastMessage({toastMessage = "Feature.Friends.Action.FriendRequestSent", isLocalized = false})
                    )
                end)):catch(function(a1) -- Line: 104; upvalues: u3 (upval), SetCurrentToastMessage (upval)
                    u3(
                        SetCurrentToastMessage({
                            toastMessage = "Feature.Toast.NetworkingError.SomethingIsWrong",
                            isLocalized = false,
                        })
                    )
                end)

                if FFlagSduiSearchPeoplePlayerTileTelemetry then
                    firePlayerFriendAddTelemetry(userId, a1.analyticsContext, a1.sduiContext)
                end
            end
        end,
        v2
    )

    if v1 ~= nil and v1 ~= Enum.FriendStatus.Friend then
        if FFlagSduiFriendRequestButtonHideForSelf and userId ~= nil and userId == getCurrentUserId() then
            return nil
        end

        local createElement = React.createElement
        local v4 = {
            BackgroundTransparency = 1,
            Text = "",
            AutomaticSize = Enum.AutomaticSize.XY,
            LayoutOrder = a1.layoutOrder,
            Visible = if a1.visible == nil then true else a1.visible,
        }
        local v5 = {}
        local createElement_2 = React.createElement
        local v6 = {
            icon = "icons/common/plus_small",
            isCircular = true,
            variant = Enums.ButtonVariant.OverMedia,
            isDisabled = u18,
        }
        local size = a1.size or Small
        v6.size = size
        v6.onActivated = v3
        v5.Button = createElement_2(IconButton, v6)

        return createElement("TextButton", v4, v5)
    end

    return nil
end)