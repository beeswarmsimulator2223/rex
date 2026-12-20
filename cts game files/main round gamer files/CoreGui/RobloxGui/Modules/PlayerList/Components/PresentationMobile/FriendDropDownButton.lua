-- Script path: game:GetService("CoreGui").RobloxGui.Modules.PlayerList.Components.PresentationMobile.FriendDropDownButton
-- Decompile time: 8.91 ms

local CorePackages = game:GetService("CorePackages")
local Players = game:GetService("Players")
local RbxAnalyticsService = game:GetService("RbxAnalyticsService")
local LocalizationService = game:GetService("LocalizationService")
local Cryo = require(CorePackages.Packages.Cryo)
local Roact = require(CorePackages.Packages.Roact)
local t = require(CorePackages.Packages.t)
local UIBlox = require(CorePackages.Packages.UIBlox)
local Localization = require(CorePackages.Workspace.Packages.InExperienceLocales).Localization
local useFocusGuiObject = (require(CorePackages.Packages.ReactFocusNavigation)).useFocusGuiObject
local DropDownButtonAnimator = require(script.Parent.DropDownButtonAnimator)
local Images = UIBlox.App.ImageSet.Images
local RobloxTranslator = require(CorePackages.Workspace.Packages.RobloxTranslator)
local LocalPlayer = Players.LocalPlayer
local u66 = Roact.PureComponent:extend("FriendDropDownButton")
u66.validateProps = t.strictInterface({
    layoutOrder = t.integer,
    playerRelationship = t.strictInterface({
        isBlocked = t.boolean,
        friendStatus = t.enum(Enum.FriendStatus),
        isFollowing = t.boolean,
        isFollower = t.boolean,
    }),
    selectedPlayer = t.optional(t.instanceIsA("Player")),
    dropDownOpen = t.boolean,
    requestFriendship = t.callback,
    contentVisible = t.boolean,
    isUsingGamepad = t.optional(t.boolean),
    focusGuiObject = t.callback,
})

local function getFriendTextAndIcon(a1)
    -- Line: 46
    -- upvalues: Images (val), Localization (val), LocalizationService (val), RobloxTranslator (val)
    local v1 = Images["icons/actions/friends/friendAdd"]
    local v2 = Images["icons/actions/friends/friendRemove"]
    local v3 = Localization.new(LocalizationService.RobloxLocaleId)

    if a1 == Enum.FriendStatus.Friend then
        return (v3:Format("Feature.Friends.Action.Unfriend")), v2
    end

    if a1 ~= Enum.FriendStatus.Unknown and a1 ~= Enum.FriendStatus.NotFriend then
        if a1 == Enum.FriendStatus.FriendRequestSent then
            return (RobloxTranslator:FormatByKey("InGame.PlayerDropDown.CancelRequest")), v1
        end

        if a1 == Enum.FriendStatus.FriendRequestReceived then
            return (RobloxTranslator:FormatByKey("InGame.PlayerDropDown.Accept")), v1
        end

        return (v3:Format("Feature.Friends.Label.FriendRequest")), v1
    end

    return (v3:Format("Feature.Friends.Label.FriendRequest")), v1
end

function u66.init(a1) -- Line: 64; upvalues: Roact (val)
    a1.state = {unfriendConfirm = false}
    a1.dropDownButtonAnimatorRef = Roact.createRef()

    function a1.onAnimationComplete() -- Line: 71; upvalues: a1 (val)
        if a1.props.isUsingGamepad then
            a1.props.focusGuiObject(a1.dropDownButtonAnimatorRef.current)
        end
    end
end

function u66.render(a1)
    -- Line: 78
    -- upvalues: LocalPlayer (val), RbxAnalyticsService (val), getFriendTextAndIcon (val), Roact (val)
    -- upvalues: DropDownButtonAnimator (val)
    local playerRelationship = a1.props.playerRelationship
    local selectedPlayer = a1.props.selectedPlayer
    local v1 = if playerRelationship.friendStatus ~= Enum.FriendStatus.Friend then
        function()
            -- Line: 90
            -- upvalues: playerRelationship (val), LocalPlayer (upval), selectedPlayer (val), a1 (val)
            -- upvalues: RbxAnalyticsService (upval)
            if playerRelationship.friendStatus == Enum.FriendStatus.Friend then
                LocalPlayer:RevokeFriendship(selectedPlayer)
                return
            end

            if playerRelationship.friendStatus ~= Enum.FriendStatus.Unknown
                and playerRelationship.friendStatus ~= Enum.FriendStatus.NotFriend then
                if playerRelationship.friendStatus == Enum.FriendStatus.FriendRequestSent then
                    RbxAnalyticsService:ReportCounter("PlayerDropDown-RevokeFriendship")
                    RbxAnalyticsService:TrackEvent("Game", "RevokeFriendship", "PlayerDropDown")
                    LocalPlayer:RevokeFriendship(selectedPlayer)

                    return
                end

                if playerRelationship.friendStatus == Enum.FriendStatus.FriendRequestReceived then
                    RbxAnalyticsService:ReportCounter("PlayerDropDown-RequestFriendship")
                    RbxAnalyticsService:TrackEvent("Game", "RequestFriendship", "PlayerDropDown")
                    a1.props.requestFriendship(selectedPlayer, true)
                end

                return
            end

            a1.props.requestFriendship(selectedPlayer, false)
        end
    else
        if a1.state.unfriendConfirm then
            function()
                -- Line: 90
                -- upvalues: playerRelationship (val), LocalPlayer (upval), selectedPlayer (val), a1 (val)
                -- upvalues: RbxAnalyticsService (upval)
                if playerRelationship.friendStatus == Enum.FriendStatus.Friend then
                    LocalPlayer:RevokeFriendship(selectedPlayer)
                    return
                end

                if playerRelationship.friendStatus ~= Enum.FriendStatus.Unknown
                    and playerRelationship.friendStatus ~= Enum.FriendStatus.NotFriend then
                    if playerRelationship.friendStatus == Enum.FriendStatus.FriendRequestSent then
                        RbxAnalyticsService:ReportCounter("PlayerDropDown-RevokeFriendship")
                        RbxAnalyticsService:TrackEvent("Game", "RevokeFriendship", "PlayerDropDown")
                        LocalPlayer:RevokeFriendship(selectedPlayer)

                        return
                    end

                    if playerRelationship.friendStatus == Enum.FriendStatus.FriendRequestReceived then
                        RbxAnalyticsService:ReportCounter("PlayerDropDown-RequestFriendship")
                        RbxAnalyticsService:TrackEvent("Game", "RequestFriendship", "PlayerDropDown")
                        a1.props.requestFriendship(selectedPlayer, true)
                    end

                    return
                end

                a1.props.requestFriendship(selectedPlayer, false)
            end
        else
            function() -- Line: 84; upvalues: a1 (val)
                a1:setState({unfriendConfirm = true})
            end
    local v2 = nil

    if playerRelationship.friendStatus == Enum.FriendStatus.FriendRequestReceived then
        function v2() -- Line: 112; upvalues: LocalPlayer (upval), selectedPlayer (val)
            LocalPlayer:RevokeFriendship(selectedPlayer)
        end
    end

    local v3 = nil

    if a1.state.unfriendConfirm then
        function v3() -- Line: 118; upvalues: a1 (val)
            a1:setState({unfriendConfirm = false})
        end
    end

    local v4, v5 = getFriendTextAndIcon(playerRelationship.friendStatus)

    return Roact.createElement(
        DropDownButtonAnimator,
        {
            lastButton = false,
            layoutOrder = a1.props.layoutOrder,
            text = v4,
            icon = v5,
            onActivated = v1,
            forceShowOptions = a1.state.unfriendConfirm,
            selectedPlayer = selectedPlayer,
            onDecline = v2,
            onDismiss = v3,
            contentVisible = a1.props.contentVisible,
            forwardRef = a1.dropDownButtonAnimatorRef,
            onAnimationComplete = a1.onAnimationComplete,
        }
    )
end

function u66.didUpdate(a1, a2, a3) -- Line: 142
    if a2.playerRelationship.friendStatus ~= a1.props.playerRelationship.friendStatus then
        a1:setState({unfriendConfirm = false})
    end

    if a2.selectedPlayer ~= a1.props.selectedPlayer
        or a2.dropDownOpen ~= a1.props.dropDownOpen then
        a1:setState({unfriendConfirm = false})
    end

    if not a1.props.isUsingGamepad then
        if a2.isUsingGamepad ~= a1.props.isUsingGamepad then
            a1.props.focusGuiObject(nil)
        end

        return
    end

    local unfriendConfirm = a1.state.unfriendConfirm
        or a1.props.playerRelationship.friendStatus
            == Enum.FriendStatus.FriendRequestReceived
    local unfriendConfirm_2 = a3.unfriendConfirm
        or a2.playerRelationship.friendStatus == Enum.FriendStatus.FriendRequestReceived

    if unfriendConfirm and unfriendConfirm ~= unfriendConfirm_2 then
        a1.props.focusGuiObject(a1.dropDownButtonAnimatorRef.current)
    end
end

function FriendDropDownButtonWrapper(a1)
    -- Line: 171
    -- upvalues: useFocusGuiObject (val), Roact (val), u66 (val), Cryo (val)
    return Roact.createElement(
        u66,
        Cryo.Dictionary.join(
            a1,
            {focusGuiObject = useFocusGuiObject()}
        )
    )
end

return FriendDropDownButtonWrapper