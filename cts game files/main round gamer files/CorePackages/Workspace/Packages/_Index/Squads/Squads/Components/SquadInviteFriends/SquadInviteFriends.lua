-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Squads.Squads.Components.SquadInviteFriends.SquadInviteFriends
-- Decompile time: 20.57 ms

local Squads = script:FindFirstAncestor("Squads")
local Parent = Squads.Parent
local FriendsMenu = require(Parent.FriendsMenu)
local NotificationModalsManager = require(Parent.NotificationModalsManager)
local Promise = require(Parent.Promise)
local UIBlox = require(Parent.UIBlox)
local useAppPolicy = require(Parent.UniversalAppPolicy).useAppPolicy
local useLocalUserId = require(Parent.RobloxAppHooks).useLocalUserId
local ReactFocusNavigation = require(Parent.ReactFocusNavigation)
local CoreGui = ReactFocusNavigation.EngineInterface.CoreGui
local FocusNavigationContext = ReactFocusNavigation.FocusNavigationContext
local FocusNavigationService = ReactFocusNavigation.FocusNavigationService
local FocusBehaviors = require(Parent.FocusBehaviors)
local dependencies = require(Squads.dependencies)
local Constants = require(Squads.Common.Constants)
local InviteToParentChannel = require(Squads.Thunks.InviteToParentChannel)
local SquadInviteSourceEnum = require(Squads.Enums.SquadInviteSourceEnum)
local Cryo = dependencies.Cryo
local React = dependencies.React
local SharedFlags = dependencies.SharedFlags
local Constants_2 = require(Parent.SquadsCore.Constants)
local SquadExternalContractContext = require(Parent.SquadsCore.SquadExternalContractProvider).SquadExternalContractContext
local EventNames = require(Parent.SquadsCore.EventNames)
local SquadPromptType = require(Parent.SquadsCore.Enums).SquadPromptType
local useDispatch = dependencies.Hooks.useDispatch
local useCurrentSquadSelector = dependencies.Hooks.useCurrentSquadSelector
local useLocalization = dependencies.Hooks.useLocalization
local useStore = dependencies.Hooks.useStore
local useNavigation = dependencies.useNavigation
local useIsInviteButtonDisabled = require(Squads.Hooks.useIsInviteButtonDisabled)
local FriendsMenuFriendsList = FriendsMenu.FriendsMenuFriendsList
local FriendsMenuContextWrapper = FriendsMenu.FriendsMenuContextWrapper
local FriendsMenuSearch = FriendsMenu.FriendsMenuSearch
local FriendMenuType = FriendsMenu.FriendMenuType
local SelectedUsersScroller = FriendsMenu.SelectedUsersScroller
local SelectedUsersContext = FriendsMenu.SelectedUsersContext
local FFlagEnablePartyQuickStartButton = SharedFlags.FFlagEnablePartyQuickStartButton
local Images = UIBlox.App.ImageSet.Images
local useStyle = UIBlox.Core.Style.useStyle
local SquadInviteFriendsButton = require(script.Parent.SquadInviteFriendsButton)
local inviteToSquad = require(Squads.Thunks.inviteToSquad)

local function u107() -- Line: 59
end

local u108 = {buttonText = "Add", preselectedUsersUnremovable = false}

function u108.onMultiInvite(a1) -- Line: 63
end

u108.participants = {}
u108.analyticsInfo = {}

function u108.onRemoveCallback() -- Line: 66
end

function u108.onSelectedFriendsChanged() -- Line: 69
end

local function SelectedFriendsListener(a1)
    -- Line: 73
    -- upvalues: React (val), SelectedUsersContext (val), FFlagEnablePartyQuickStartButton (val)
    -- upvalues: useIsInviteButtonDisabled (val)
    -- types: a1: table
    local v1 = React.useContext(SelectedUsersContext)
    local selectedFriendsSize = v1.selectedFriendsSize
    local selectedFriends = v1.selectedFriends
    local useCallback = React.useCallback
    local v2 = {a1.onMultiInvite, a1.fallbackOnMultiInvite, selectedFriends}
    local u14 = useCallback(
        function() -- Line: 82; upvalues: FFlagEnablePartyQuickStartButton (upval), a1 (val), selectedFriends (val)
            if FFlagEnablePartyQuickStartButton and a1.onMultiInvite then
                a1.onMultiInvite(selectedFriends)
                return
            end

            a1.fallbackOnMultiInvite(selectedFriends)
        end,
        v2
    )
    local u29 = useIsInviteButtonDisabled(
        selectedFriendsSize,
        v1.selectedFriends or {},
        v1.preselectedUsers or {}
    )
    local useEffect = React.useEffect
    local v3 = {u29, u14, a1.onSelectedFriendsChanged}

    useEffect(
        function() -- Line: 96; upvalues: a1 (val), u29 (val), u14 (val)
            a1.onSelectedFriendsChanged(not u29, u14)
        end,
        v3
    )

    return nil
end

return function(a1)
    -- Line: 103
    -- upvalues: Cryo (val), u108 (val), React (val), FocusNavigationContext (val), SquadExternalContractContext (val)
    -- upvalues: useDispatch (val), useNavigation (val), useStore (val), useStyle (val), useAppPolicy (val)
    -- upvalues: useLocalUserId (val), useCurrentSquadSelector (val), useLocalization (val), SquadInviteSourceEnum (val)
    -- upvalues: EventNames (val), NotificationModalsManager (val), Images (val), Promise (val)
    -- upvalues: InviteToParentChannel (val), inviteToSquad (val), Constants_2 (val), SquadPromptType (val)
    -- upvalues: FocusBehaviors (val), FocusNavigationService (val), CoreGui (val), FriendsMenuContextWrapper (val)
    -- upvalues: u107 (val), FFlagEnablePartyQuickStartButton (val), Constants (val), SelectedFriendsListener (val)
    -- upvalues: FriendsMenuSearch (val), SelectedUsersScroller (val), FriendsMenuFriendsList (val)
    -- upvalues: FriendMenuType (val), SquadInviteFriendsButton (val)
    local preselectedUsersUnremovable
    local v1 = Cryo.Dictionary.join(u108, a1)
    local u10 = React.useContext(FocusNavigationContext)
    local u14 = React.useContext(SquadExternalContractContext)
    local u16 = useDispatch()
    local u18 = useNavigation()
    local u20 = useStore()
    local Theme = useStyle().Theme
    local v2, u28 = React.useState(0)
    local u36 = useAppPolicy(
        (React.useCallback(
            function(a1) -- Line: 116
                return a1.getCanUsePlatformChat()
            end,
            {}
        ))
    )
    local u40 = React.useRef(nil)
    local u44 = React.useRef(nil)
    local u46 = useLocalUserId()
    local v3 = {u28}
    local v4 = React.useCallback(
        function(a1) -- Line: 126; upvalues: u28 (val)
            u28(a1.AbsoluteSize.Y)
        end,
        v3
    )
    local u54 = useCurrentSquadSelector()
    local parentChannelId = if not u54 then
        ""
    else
        if not u54.parentChannelId then "" else u54.parentChannelId
    local u63 = u14.useGetConversationFromId(parentChannelId)
    local u66 = useLocalization({
        user = "Feature.Squads.Description.User",
        youAddedMoreThanTwoToChat = "Feature.Squads.Description.YouAddedMoreThanTwoToChat",
        youAddedToChat = "Feature.Squads.Description.YouAddedToChat",
        youAddedTwoToChat = "Feature.Squads.Description.YouAddedTwoToChat",
    })
    local useCallback_2 = React.useCallback
    local v5 = {parentChannelId, u14.fireSquadAnalytics}
    local u73 = useCallback_2(
        function(a1)
            -- Line: 143
            -- upvalues: Cryo (upval), parentChannelId (val), SquadInviteSourceEnum (upval), u14 (val)
            -- upvalues: EventNames (upval)
            local v1 = Cryo.Dictionary.union(
                {
                    parentChannelId = parentChannelId,
                    source = SquadInviteSourceEnum.SourceSquadInvitePage,
                },
                a1
            )
            u14.fireSquadAnalytics(EventNames.SquadInvite, v1)
        end,
        v5
    )
    local useCallback_3 = React.useCallback
    local v6 = {u66.youAddedMoreThanTwoToChat, u66.youAddedToChat, u66.youAddedTwoToChat}
    local u81 = useCallback_3(
        function(a1)
            -- Line: 155
            -- upvalues: Cryo (upval), u66 (val), NotificationModalsManager (upval), Images (upval)
            local v1 = Cryo.Dictionary.keys(a1)
            local displayName = a1[v1[1]].displayName
            local v2 = if #v1 > 2 then
                u66.youAddedMoreThanTwoToChat:gsub(
                    "{(.-)}",
                    {username = displayName, userCountMinusOne = tostring(#v1 - 1)}
                )
            else
                if #v1 ~= 2 then
                    u66.youAddedToChat:gsub(
                        "{(.-)}",
                        {username = displayName}
                    )
                else
                    u66.youAddedTwoToChat:gsub(
                        "{(.-)}",
                        {username1 = displayName, username2 = a1[v1[2]].displayName}
                    )

            NotificationModalsManager.SetUIBloxToast({iconImage = Images["icons/actions/friends/friendAdd"], toastTitle = v2})
        end,
        v6
    )
    local useCallback_4 = React.useCallback
    local v7 = {
        u54,
        u16,
        u18,
        u63,
        u73,
        u81,
        u14.setSquadPrompt,
        u14.inviteToParentChannel,
        u14.removeUserFromParentChannel,
        u20,
        u46,
    }
    v5 = useCallback_4(
        function(a1)
            -- Line: 182
            -- upvalues: u54 (val), u63 (val), Cryo (upval), u46 (val), u14 (val), u16 (val), Promise (upval)
            -- upvalues: InviteToParentChannel (upval), u18 (val), inviteToSquad (upval), u73 (val), u81 (val)
            -- upvalues: Constants_2 (upval), u36 (val), u20 (val), SquadPromptType (upval)
            if u54 and u63 then
                local u7 = Cryo.Dictionary.keys(a1)
                local u13 = Cryo.List.toSet(u63.participants)
                local u19 = Cryo.List.filter(
                    u7,
                    function(a1) -- Line: 193; upvalues: u13 (val)
                        return u13[a1] == nil
                    end
                )

                local function u20_2()
                    -- Line: 197
                    -- upvalues: Cryo (upval), u63 (upval), u7 (val), u46 (upval), u14 (upval), u16 (upval)
                    -- upvalues: Promise (upval), u19 (val), InviteToParentChannel (upval), u18 (upval)
                    -- upvalues: inviteToSquad (upval), u54 (upval), u73 (upval), u81 (upval), a1 (val)
                    local u6 = Cryo.List.filter(
                        u63.participants,
                        function(a1) -- Line: 200; upvalues: Cryo (upval), u7 (upval), u46 (upval)
                            local v1 = false

                            if Cryo.List.find(u7, (tostring(a1))) == nil then
                                v1 = a1 ~= u46
                            end

                            return v1
                        end
                    )
                    local v1 = {}

                    for i, v in ipairs(u6) do
                        table.insert(v1, (u14.removeUserFromParentChannel(u16, u63.id, v)))
                    end

                    ;(Promise.all(v1)):andThen(function()
                        -- Line: 215
                        -- upvalues: u19 (upval), u16 (upval), InviteToParentChannel (upval), u6 (val), u18 (upval)
                        -- upvalues: u63 (upval), inviteToSquad (upval), u54 (upval), u46 (upval), u73 (upval)
                        -- upvalues: u81 (upval), a1 (upval), u14 (upval)
                        if #u19 > 0 then
                            u16(
                                InviteToParentChannel({
                                    dispatch = u16,
                                    onErrorCallback = function() -- Line: 219; upvalues: u6 (upval), u18 (upval)
                                        if #u6 > 0 then
                                            u18.pop()
                                        end
                                    end,
                                    onSuccessCallback = function(a1_2)
                                        -- Line: 224
                                        -- upvalues: u63 (upval), u16 (upval), inviteToSquad (upval), u54 (upval)
                                        -- upvalues: u46 (upval), u19 (upval), u73 (upval), u81 (upval), a1 (upval)
                                        -- upvalues: u18 (upval)
                                        -- types: a1_2: string
                                        local v1 = a1_2 ~= u63.id
                                        u16(inviteToSquad(u54.squadId, a1_2, u46, u19, u73, v1))
                                        u81(a1)
                                        u18.pop()
                                    end,
                                    parentChannel = u63,
                                    squadExternalContext = u14,
                                    userIds = u19,
                                })
                            )
                            return
                        end

                        u18.pop()
                    end)
                end

                if u63.type == Constants_2.CONVERSATION_CHANNEL_GROUP_TYPE and u36 and #u19 > 0 then
                    u14.setSquadPrompt(
                        u20,
                        {
                            hideCancelButton = false,
                            promptType = SquadPromptType.ConfirmInviteToSquad,
                            onConfirm = function() -- Line: 257; upvalues: u20_2 (val)
                                u20_2()
                            end,
                        }
                    )
                    return
                end

                u20_2()
            end
        end,
        v7
    )
    local v8 = {u10}

    React.useEffect(
        function()
            -- Line: 278
            -- upvalues: u10 (val), u40 (val), u44 (val), FocusBehaviors (upval), FocusNavigationService (upval)
            -- upvalues: CoreGui (upval)
            if u10 and u40.current ~= nil and u44.current ~= nil then
                if not u10 then
                    return function() -- Line: 296
                    end
                end

                local u10_2 = FocusBehaviors.default(u44.current)
                local current = u40.current

                u10:registerFocusBehavior(current, u10_2)

                return function() -- Line: 284; upvalues: u10 (upval), current (val), u10_2 (val)
                    u10:deregisterFocusBehavior(current, u10_2)
                end
            end

            if u40.current ~= nil and u44.current ~= nil then
                local v1 = CoreGui
                ;(FocusNavigationService.new(v1)):registerFocusBehavior(u40.current, (FocusBehaviors.default(u44.current)))
            end

            return function() -- Line: 296
            end
        end,
        v8
    )

    local createElement = React.createElement
    v8 = {isLoadingCustomParams = false, inviteSingleFriend = u107}
    v8.inviteMultiFriends = if not FFlagEnablePartyQuickStartButton then v5 else v1.onMultiInvite
    v8.selectionLimit = Constants.SQUAD_PARTICIPANT_LIMIT - 1
    local preselectedUsers = if not FFlagEnablePartyQuickStartButton then
        u63
            and u63.participants
                and Cryo.List.filter(
                    u63.participants,
                    function(a1) -- Line: 308; upvalues: u46 (val)
                        return a1 ~= u46
                    end
                )
    else
        v1.preselectedUsers
    v8.preselectedUsers = preselectedUsers

    if FFlagEnablePartyQuickStartButton then
        preselectedUsersUnremovable = v1.preselectedUsersUnremovable
    elseif not u63 then
        preselectedUsersUnremovable = nil
    else
        preselectedUsersUnremovable = true

        if u63.type ~= Constants_2.CONVERSATION_CHANNEL_ONE_TO_ONE_TYPE then
            preselectedUsersUnremovable = u63.initiator ~= tostring(u46)
        end
    end

    v8.preselectedUsersUnremovable = preselectedUsersUnremovable
    v8.onRemoveCallback = if not FFlagEnablePartyQuickStartButton then
        if not u63 then
            nil
        else
            function(a1, a2)
                -- Line: 321
                -- upvalues: Cryo (upval), u63 (val), u14 (val), u20 (val), u66 (val), SquadPromptType (upval)
                if Cryo.List.find(u63.participants, a1) then
                    u14.setSquadPrompt(
                        u20,
                        {
                            hideCancelButton = true,
                            bodyTextLocalizationProps = {displayName = a2 or u66.user},
                            promptType = SquadPromptType.RemoveFromParty,
                        }
                    )
                end
            end
    else
        v1.onRemoveCallback
    local v9 = {
        SelectedFriendsListener = React.createElement(
            SelectedFriendsListener,
            {
                onMultiInvite = v1.onMultiInvite,
                fallbackOnMultiInvite = v5,
                onSelectedFriendsChanged = v1.onSelectedFriendsChanged,
            }
        ),
    }
    local createElement_3 = React.createElement
    local v10 = {BackgroundTransparency = 1, BorderSizePixel = 0}
    local v11 = if not v1.shouldHideFooterButton then
        UDim2.new(1, 0, 1, -52)
    else
        UDim2.fromScale(1, 1)
    v10.Size = v11
    v10.BackgroundColor3 = Theme.BackgroundDefault.Color
    v10.ref = u40
    v9.ContainerFrame = createElement_3(
        "Frame",
        v10,
        {
            VerticalLayout = React.createElement(
                "UIListLayout",
                {
                    FillDirection = Enum.FillDirection.Vertical,
                    Padding = UDim.new(0, 16),
                    SortOrder = Enum.SortOrder.LayoutOrder,
                }
            ),
            SearchSelectFrame = React.createElement(
                "Frame",
                {
                    Size = UDim2.fromScale(1, 0),
                    AutomaticSize = Enum.AutomaticSize.Y,
                    BackgroundTransparency = 1,
                    LayoutOrder = 0,
                    [React.Change.AbsoluteSize] = v4,
                },
                {
                    Padding = React.createElement(
                        "UIPadding",
                        {
                            PaddingLeft = UDim.new(0, 24),
                            PaddingRight = UDim.new(0, 24),
                            PaddingTop = UDim.new(0, 12),
                        }
                    ),
                    VerticalLayout = React.createElement(
                        "UIListLayout",
                        {
                            FillDirection = Enum.FillDirection.Vertical,
                            Padding = UDim.new(0, 16),
                            SortOrder = Enum.SortOrder.LayoutOrder,
                        }
                    ),
                    FriendsMenuSearch = React.createElement(
                        FriendsMenuSearch,
                        {
                            layoutOrder = 0,
                            focusElement = false,
                            size = UDim2.new(1, 0, 0, 36),
                            ref = u44,
                        }
                    ),
                    SelectedUsersScroller = React.createElement(
                        SelectedUsersScroller,
                        {
                            layoutOrder = 1,
                            selectionLimit = Constants.SQUAD_PARTICIPANT_LIMIT - 1,
                        }
                    ),
                }
            ),
            FriendsList = React.createElement(
                FriendsMenuFriendsList,
                {
                    layoutOrder = 1,
                    isFullRowActivatable = true,
                    backgroundTransparency = 1,
                    disableSelectionParentManagement = true,
                    disableListFocus = true,
                    size = UDim2.new(1, 0, 1, -v2 - 16),
                    parentComponentName = Constants.SQUAD_INVITE_PARENT_COMPONENT,
                    menuType = FriendMenuType.MultiSelect,
                }
            ),
        }
    )
    v9.FriendsListButtonFrame = if not v1.shouldHideFooterButton then
        React.createElement(
            "Frame",
            {
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                AnchorPoint = Vector2.new(0, 1),
                Position = UDim2.fromScale(0, 1),
                Size = UDim2.new(1, 0, 0, 52),
                BackgroundColor3 = Theme.BackgroundContrast.Color,
            },
            {
                Padding = React.createElement(
                    "UIPadding",
                    {
                        PaddingRight = UDim.new(0, 12),
                        PaddingLeft = UDim.new(0, 12),
                        PaddingBottom = UDim.new(0, 8),
                        PaddingTop = UDim.new(0, 8),
                    }
                ),
                Button = React.createElement(
                    SquadInviteFriendsButton,
                    {
                        buttonText = v1.buttonText,
                        analyticsInfo = v1.analyticsInfo,
                        partyStartedRef = v1.partyStartedRef,
                    }
                ),
            }
        )
    else
        nil

    return createElement(FriendsMenuContextWrapper, v8, v9)
end