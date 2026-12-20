-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameMenu.Components.InviteFriendsPage
-- Decompile time: 9.05 ms

local CorePackages = game:GetService("CorePackages")
local GuiService = game:GetService("GuiService")
local Players = game:GetService("Players")
local InGameMenuDependencies = require(CorePackages.Packages.InGameMenuDependencies)
local Roact = InGameMenuDependencies.Roact
local t = InGameMenuDependencies.t
local RoactRodux = InGameMenuDependencies.RoactRodux
local Cryo = InGameMenuDependencies.Cryo
local Parent = script.Parent.Parent
local Constants = require(Parent.Resources.Constants)
local Promise = require(Parent.Utility.Promise)
local withLocalization = require(Parent.Localization.withLocalization)
local Page = require(Parent.Components.Page)
local ThemedTextLabel = require(Parent.Components.ThemedTextLabel)
local PageNavigationWatcher = require(Parent.Components.PageNavigationWatcher)
local FocusHandler = require(Parent.Components.Connection.FocusHandler)
local RootedConnection = require(Parent.Components.Connection.RootedConnection)
local InviteFriendsList = require(script.InviteFriendsList)
local AddFriendsNow = require(script.AddFriendsNow)
local LoadingFriendsError = require(script.LoadingFriendsError)
local GetFFlagIGMGamepadSelectionHistory = require(Parent.Flags.GetFFlagIGMGamepadSelectionHistory)
local v1 = Roact.PureComponent:extend("InviteFriendsPage")
local strictInterface = t.strictInterface
local v2 = {
    pageTitle = t.string,
    canCaptureFocus = t.optional(t.boolean),
    PlayersService = t.union(t.Instance, t.table),
}
v2.menuPage = GetFFlagIGMGamepadSelectionHistory() and t.string or nil
v1.validateProps = strictInterface(v2)
v1.defaultProps = {PlayersService = Players}

function v1.init(a1) -- Line: 43; upvalues: Roact (val)
    a1.backButtonRef = Roact.createRef()
    a1.searchBoxRef = Roact.createRef()
    a1.state = {loadingFriends = true, loadingFriendsError = false, friends = {}}
end

function v1.renderLoadingPage(a1) -- Line: 54; upvalues: withLocalization (val), Roact (val), ThemedTextLabel (val)
    return withLocalization({loading = "CoreScripts.InGameMenu.InviteFriends.Loading"})(function(a1)
        -- Line: 57
        -- upvalues: Roact (upval), ThemedTextLabel (upval)
        return Roact.createElement(
            ThemedTextLabel,
            {
                fontKey = "Header1",
                themeKey = "TextEmphasis",
                Size = UDim2.new(1, 0, 1, 0),
                Text = a1.loading,
            }
        )
    end)
end

function v1:renderError() -- Line: 68; upvalues: Roact (val), LoadingFriendsError (val)
    return Roact.createElement(
        LoadingFriendsError,
        {
            onRetry = function() -- Line: 70; upvalues: self (val)
                self:setState({loadingFriends = true, loadingFriendsError = false})
                self:loadFriends()
            end,
            canCaptureFocus = self.props.canCaptureFocus,
        }
    )
end

function v1:renderNoFriends() -- Line: 81; upvalues: Roact (val), AddFriendsNow (val)
    return Roact.createElement(
        AddFriendsNow,
        {canCaptureFocus = self.props.canCaptureFocus}
    )
end

local function sortFriends(a1, a2) -- Line: 87
    if a1.IsOnline == a2.IsOnline then
        return (a1.Username:lower()) < a2.Username:lower()
    end

    return a1.IsOnline and not a2.IsOnline
end

function v1:renderFriends() -- Line: 95; upvalues: Roact (val), InviteFriendsList (val)
    return Roact.createElement(
        InviteFriendsList,
        {
            friends = self.state.friends,
            canCaptureFocus = self.props.canCaptureFocus,
            searchBoxRef = self.searchBoxRef,
        }
    )
end

function v1.render(a1)
    -- Line: 103
    -- upvalues: Roact (val), PageNavigationWatcher (val), RootedConnection (val), FocusHandler (val)
    -- upvalues: GetFFlagIGMGamepadSelectionHistory (val), GuiService (val), Page (val)
    local state = a1.state
    local u2 = {}
    u2.Watcher = Roact.createElement(
        PageNavigationWatcher,
        {
            desiredPage = "InviteFriends",
            onNavigateTo = function() -- Line: 108; upvalues: a1 (val)
                a1:loadFriends()
            end,
        }
    )

    if state.loadingFriends then
        u2.Loading = a1:renderLoadingPage()
    elseif state.loadingFriendsError then
        u2.ErrorLoading = a1:renderError()
    elseif #state.friends ~= 0 then
        u2.FriendsList = a1:renderFriends()
    else
        u2.NoFriends = a1:renderNoFriends()
    end

    return Roact.createElement(
        RootedConnection,
        {
            render = function(a1_2)
                -- Line: 125
                -- upvalues: Roact (upval), FocusHandler (upval), GetFFlagIGMGamepadSelectionHistory (upval), a1 (val)
                -- upvalues: state (val), GuiService (upval), Page (upval), u2 (val)
                local v1
                local createElement = Roact.createElement
                local v2 = FocusHandler
                local v3 = {}

                if not GetFFlagIGMGamepadSelectionHistory() then
                    v1 = nil
                else
                    v1 = true

                    if a1.props.menuPage == "InviteFriends" then
                        v1 = nil
                    end
                end

                v3.shouldForgetPreviousSelection = v1
                local canCaptureFocus = a1.props.canCaptureFocus
                    and state.loadingFriends and a1_2
                v3.isFocused = canCaptureFocus

                function v3.didFocus() -- Line: 132; upvalues: GuiService (upval), a1 (upval)
                    GuiService.SelectedCoreObject = a1.backButtonRef:getValue()
                end

                return createElement(
                    v2,
                    v3,
                    {
                        Page = Roact.createElement(
                            Page,
                            {
                                pageTitle = a1.props.pageTitle,
                                buttonRef = a1.backButtonRef,
                                NextSelectionDown = a1.searchBoxRef,
                            },
                            u2
                        ),
                    }
                )
            end,
        }
    )
end

function v1.didMount(a1) -- Line: 146
    a1.mounted = true
    a1:loadFriends()
end

function v1.loadFriends(a1) -- Line: 151; upvalues: Promise (val), Cryo (val), sortFriends (val)
    ((Promise.new(function(a1_2, a2) -- Line: 152; upvalues: a1 (val), Cryo (upval), sortFriends (upval)
        coroutine.wrap(function()
            -- Line: 153
            -- upvalues: a1 (upval), a2 (val), Cryo (upval), sortFriends (upval), a1_2 (val)
            local LocalPlayer = a1.props.PlayersService.LocalPlayer
            local success, err = pcall(function() -- Line: 155; upvalues: a1 (upval), LocalPlayer (val)
                return a1.props.PlayersService:GetFriendsAsync(LocalPlayer.UserId)
            end)

            if not success then
                a2("Error loading friends")
                return
            end

            local v1 = {}

            while true do
                for i, v in ipairs(err:GetCurrentPage()) do
                    v1[#v1 + 1] = {
                        IsOnline = v.IsOnline,
                        Id = v.Id,
                        Username = v.Username,
                        DisplayName = v.DisplayName,
                    }
                end

                if err.IsFinished then
                    v1 = Cryo.List.sort(v1, sortFriends)
                    a1_2(v1)

                    return
                elseif not pcall(function() -- Line: 178; upvalues: err (val)
                    err:AdvanceToNextPageAsync()
                end) then
                    a2("Error loading friends")
                    return
                end
            end
        end)()
    end)):andThen(function(a1_2) -- Line: 194; upvalues: a1 (val)
        if a1.mounted then
            a1:setState({loadingFriends = false, friends = a1_2})
        end
    end)):catch(function() -- Line: 202; upvalues: a1 (val)
        if a1.mounted then
            a1:setState({loadingFriends = false, loadingFriendsError = true})
        end
    end)
end

function v1.willUnmount(a1) -- Line: 212
    a1.mounted = false
end

return RoactRodux.connect(function(a1, a2)
    -- Line: 216
    -- upvalues: Constants (val), GetFFlagIGMGamepadSelectionHistory (val)
    local isMenuOpen = false

    if a1.menuPage == "InviteFriends" then
        isMenuOpen = a1.isMenuOpen

        if isMenuOpen then
            isMenuOpen = false

            if a1.displayOptions.inputType == Constants.InputType.Gamepad then
                isMenuOpen = not a1.respawn.dialogOpen and a1.currentZone == 1
            end
        end
    end

    local v1 = {canCaptureFocus = isMenuOpen}
    v1.menuPage = GetFFlagIGMGamepadSelectionHistory() and a1.menuPage or nil

    return v1
end)(v1)