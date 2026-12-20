-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameMenu.Components.InviteFriendsPage.InviteFriendsList
-- Decompile time: 11.21 ms

local CorePackages = game:GetService("CorePackages")
local GuiService = game:GetService("GuiService")
local InGameMenuDependencies = require(CorePackages.Packages.InGameMenuDependencies)
local Roact = InGameMenuDependencies.Roact
local RoactRodux = InGameMenuDependencies.RoactRodux
local t = InGameMenuDependencies.t
local RoactGamepad = require(CorePackages.Packages.RoactGamepad)
local Parent = script.Parent.Parent.Parent
local PlayerLabelV2 = require(Parent.Components.PlayerLabelV2)
local GetFFlagIGMGamepadSelectionHistory = require(Parent.Flags.GetFFlagIGMGamepadSelectionHistory)
local Divider = require(Parent.Components.Divider)
local SendInviteButton = require(script.Parent.SendInviteButton)
local SearchBox = require(script.Parent.SearchBox)
local BarOnTopScrollingFrame = require(Parent.Components.BarOnTopScrollingFrame)
local PlayerSearchPredicate = require(Parent.Utility.PlayerSearchPredicate)
local FocusHandler = require(Parent.Components.Connection.FocusHandler)
local RootedConnection = require(Parent.Components.Connection.RootedConnection)
local Constants = require(Parent.Resources.Constants)
local InviteStatus = Constants.InviteStatus
local InviteUserToPlaceId = require(Parent.Thunks.InviteUserToPlaceId)
local u77 = tostring(game.PlaceId)
local v1 = Roact.PureComponent:extend("InviteFriendsList")
local strictInterface = t.strictInterface
local v2 = {
    friends = t.array(
        t.strictInterface({
            IsOnline = t.boolean,
            Id = t.integer,
            Username = t.string,
            DisplayName = t.string,
        })
    ),
    invitesState = t.table,
}
v2.shouldForgetPreviousSelection = GetFFlagIGMGamepadSelectionHistory() and t.optional(t.boolean)
    or nil
v2.dispatchInviteUserToPlaceId = t.callback
v2.canCaptureFocus = t.boolean
v2.searchBoxRef = t.table
v1.validateProps = strictInterface(v2)

function v1.init(a1) -- Line: 54; upvalues: RoactGamepad (val)
    a1.playerRefs = RoactGamepad.createRefCache()
    a1.state = {searchText = ""}
    a1.inviteAnimationInProgress = {}
end

function v1:renderListEntries()
    -- Line: 63
    -- upvalues: Roact (val), PlayerSearchPredicate (val), PlayerLabelV2 (val), InviteStatus (val), u77 (val)
    -- upvalues: SendInviteButton (val), Divider (val)
    local createElement_2, v1, v2, v3
    local friends = self.props.friends
    local v4 = #friends
    local v5 = 1
    local v6 = {}
    local v7 = 0
    v6.ListLayout = Roact.createElement(
        "UIListLayout",
        {
            SortOrder = Enum.SortOrder.LayoutOrder,
            HorizontalAlignment = Enum.HorizontalAlignment.Right,
        }
    )

    for k, v in pairs(friends) do
        local u30 = tostring(v.Id)
        local u34 = self.props.invitesState[u30]
        v1 = PlayerSearchPredicate(self.state.searchText, v.Username, v.DisplayName)

        if v1 then
            v7 = v7 + 1
        end

        v2 = "friend_" .. k
        createElement_2 = Roact.createElement
        v3 = {
            username = v.Username,
            displayName = v.DisplayName,
            userId = v.Id,
            isOnline = v.IsOnline,
            isSelected = false,
            LayoutOrder = v5,
            Visible = v1,
        }
        v3[Roact.Ref] = self.playerRefs[k]

        function v3.onActivated()
            -- Line: 96
            -- upvalues: u34 (val), InviteStatus (upval), self (val), v (val), u30 (val), u77 (upval)
            local v1 = u34 == InviteStatus.Pending
            local v2 = u34 == InviteStatus.Success
            local v3 = self.inviteAnimationInProgress[v.Id]

            if not v1 and not v2 and not v3 then
                self.props.dispatchInviteUserToPlaceId(u30, u77)
            end
        end

        v6[v2] = (createElement_2(
            PlayerLabelV2,
            v3,
            {
                InviteButton = Roact.createElement(
                    SendInviteButton,
                    {
                        userInviteStatus = u34,
                        onActivated = function() -- Line: 107; upvalues: self (val), u30 (val), u77 (upval)
                            self.props.dispatchInviteUserToPlaceId(u30, u77)
                        end,
                        animationBegun = function() -- Line: 110; upvalues: self (val), v (val)
                            self.inviteAnimationInProgress[v.Id] = true
                        end,
                        animationEnded = function() -- Line: 113; upvalues: self (val), v (val)
                            self.inviteAnimationInProgress[v.Id] = nil
                        end,
                    }
                ),
            }
        ))
        v5 = v5 + 1

        if k < v4 then
            v2 = "divider_" .. v5
            v6[v2] = (Roact.createElement(
                Divider,
                {LayoutOrder = v5, Size = UDim2.new(1, -104, 0, 1), Visible = v1}
            ))
            v5 = v5 + 1
        end
    end

    return v6, v7
end

function v1.render(a1)
    -- Line: 135
    -- upvalues: Roact (val), SearchBox (val), GuiService (val), BarOnTopScrollingFrame (val)
    -- upvalues: GetFFlagIGMGamepadSelectionHistory (val), RootedConnection (val), FocusHandler (val)
    local v1, v2 = a1:renderListEntries()
    local u65 = Roact.createElement(
        "Frame",
        {BackgroundTransparency = 1, Size = UDim2.new(1, 0, 1, 0)},
        {
            SearchBox = Roact.createElement(
                SearchBox,
                {
                    Size = UDim2.new(1, -48, 0, 36),
                    Position = UDim2.new(0.5, 0, 0, 8),
                    AnchorPoint = Vector2.new(0.5, 0),
                    searchUpdated = function(a1_2) -- Line: 148; upvalues: a1 (val)
                        a1:setState({searchText = a1_2})
                    end,
                    searchCleared = function() -- Line: 153; upvalues: a1 (val), GuiService (upval)
                        a1:setState({searchText = ""})

                        if a1.props.canCaptureFocus then
                            GuiService.SelectedCoreObject = a1.props.searchBoxRef:getValue()
                        end
                    end,
                    itemRef = a1.props.searchBoxRef,
                }
            ),
            List = Roact.createElement(
                BarOnTopScrollingFrame,
                {
                    Position = UDim2.new(0, 0, 0, 64),
                    Size = UDim2.new(1, 0, 1, -64),
                    CanvasSize = UDim2.new(1, 0, 0, v2 * 72),
                },
                v1
            ),
        }
    )
    local shouldForgetPreviousSelection = nil

    if GetFFlagIGMGamepadSelectionHistory() then
        shouldForgetPreviousSelection = a1.props.shouldForgetPreviousSelection
    end

    return (Roact.createElement(
        RootedConnection,
        {
            render = function(a1_2)
                -- Line: 177
                -- upvalues: Roact (upval), FocusHandler (upval), a1 (val), shouldForgetPreviousSelection (ref)
                -- upvalues: GetFFlagIGMGamepadSelectionHistory (upval), GuiService (upval), u65 (val)
                local createElement = Roact.createElement
                local v1 = FocusHandler
                local v2 = {
                    isFocused = a1.props.canCaptureFocus and a1_2,
                    shouldForgetPreviousSelection = shouldForgetPreviousSelection,
                }
                v2.didFocus = GetFFlagIGMGamepadSelectionHistory()
                    and function(a1_2) -- Line: 181; upvalues: GuiService (upval), a1 (upval)
                        GuiService.SelectedCoreObject = a1_2
                            or a1:getFirstVisiblePlayerRef() or a1.props.searchBoxRef:getValue()
                    end
                    or function() -- Line: 185; upvalues: GuiService (upval), a1 (upval)
                        local v1 = GuiService
                        local v2 = a1:getFirstVisiblePlayerRef() or a1.props.searchBoxRef:getValue()
                        v1.SelectedCoreObject = v2
                    end

                return createElement(
                    v1,
                    v2,
                    {FriendsList = u65}
                )
            end,
        }
    ))
end

function v1:getFirstVisiblePlayerRef() -- Line: 196; upvalues: PlayerSearchPredicate (val)
    for k, v in pairs(self.props.friends) do
        if PlayerSearchPredicate(self.state.searchText, v.Username, v.DisplayName) then
            return self.playerRefs[k]:getValue()
        end
    end

    return nil
end

return RoactRodux.UNSTABLE_connect2(
    function(a1, a2) -- Line: 207; upvalues: GetFFlagIGMGamepadSelectionHistory (val), Constants (val)
        local v1 = nil

        if GetFFlagIGMGamepadSelectionHistory() then
            local v2 = true

            if a1.menuPage ~= Constants.MainPagePageKey then
                v2 = a1.currentZone == 0
            end

            v1 = v2
        end

        return {invitesState = a1.invites, shouldForgetPreviousSelection = v1}
    end,
    function(a1) -- Line: 217; upvalues: InviteUserToPlaceId (val)
        return {
            dispatchInviteUserToPlaceId = function(a1_2, a2) -- Line: 219; upvalues: a1 (val), InviteUserToPlaceId (upval)
                a1(InviteUserToPlaceId(a1_2, a2))
            end,
        }
    end
)(v1)