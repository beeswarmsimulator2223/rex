-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.TrustedContacts.TrustedContacts.Components.FriendsRenameInfoModal.FriendsRenameInfoModal
-- Decompile time: 13.82 ms

local Parent = script:FindFirstAncestor("TrustedContacts").Parent
local React = require(Parent.React)
local PeekView_2 = require(Parent.PeekView)
local PeekView = PeekView_2.PeekView
local PeekViewState = PeekView_2.PeekViewState
local useDispatch = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local UIBlox = require(Parent.UIBlox)
local InteractiveAlert = UIBlox.App.Dialog.Alert.InteractiveAlert
local ButtonType = UIBlox.App.Button.Enum.ButtonType
local Foundation = require(Parent.Foundation)
local View = Foundation.View
local Text = Foundation.Text
local InputLabel = Foundation.InputLabel
local InputLabelSize = Foundation.Enums.InputLabelSize
local Responsive = require(Parent.Responsive)
local usePreferredInput = Responsive.usePreferredInput
local useScreenSize = require(Parent.RobloxAppHooks).useScreenSize
local useNavigation = require(Parent.Navigation).useNavigation
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local AppPage = require(Parent.RobloxAppEnums).AppPage
local NavigateDown = require(Parent.NavigationRodux).Thunks.NavigateDown
local FFlagSignalsNavP3Dispatch = require(Parent.SharedFlags).FFlagSignalsNavP3Dispatch
local NavigationCommands = if not FFlagSignalsNavP3Dispatch then
    nil
else
    require(Parent.RobloxAppNavigation).NavigationCommands
local useAppPolicy = require(Parent.UniversalAppPolicy).useAppPolicy
local Analytics = require(script.Parent.Parent.Parent.Analytics)
local useTCAnalytics = Analytics.useTCAnalytics
local EventNames = Analytics.EventNames
local u93 = game:DefineFastFlag("FriendsRenameModalUnboldText", false)

return function()
    -- Line: 48
    -- upvalues: usePreferredInput (val), useDispatch (val), useScreenSize (val), useNavigation (val)
    -- upvalues: useTCAnalytics (val), React (val), EventNames (val), Responsive (val), useLocalization (val)
    -- upvalues: PeekViewState (val), useAppPolicy (val), AppPage (val), FFlagSignalsNavP3Dispatch (val)
    -- upvalues: NavigationCommands (val), NavigateDown (val), Text (val), View (val), u93 (val), InputLabel (val)
    -- upvalues: InputLabelSize (val), InteractiveAlert (val), ButtonType (val), PeekView (val)
    local v1 = usePreferredInput()
    local u3 = useDispatch()
    local v2 = useScreenSize()
    local u7 = useNavigation()
    local fireAnalyticsEvent = useTCAnalytics().fireAnalyticsEvent

    React.useEffect(
        function() -- Line: 56; upvalues: fireAnalyticsEvent (val), EventNames (upval)
            fireAnalyticsEvent(EventNames.FriendsRenameInfoModalSeen)
        end,
        {}
    )

    local u20 = v1 ~= Responsive.Input.Touch
    local u23 = useLocalization({
        gotIt = "Feature.Avatar.Action.GotIt",
        learnMore = "Feature.Chat.Action.LearnMore",
        introducingConnections = "Feature.Friends.Label.IntroducingConnections",
        renameInfoText = "Feature.Friends.Label.RenameInfoText",
    })
    local v3 = {u7}
    local v4 = React.useCallback(
        function() -- Line: 70; upvalues: u7 (val)
            u7.pop()
        end,
        v3
    )
    local v5 = {u7}
    local v6 = React.useCallback(
        function(a1, a2) -- Line: 74; upvalues: PeekViewState (upval), u7 (val)
            if a1 == PeekViewState.Closed or a1 == PeekViewState.Hidden then
                u7.goBack()
            end
        end,
        v5
    )
    local u39 = useAppPolicy(function(a1) -- Line: 80
        return a1.getWebViewSupport()
    end)
    local v7 = {u3}
    local u47 = React.useCallback(
        function()
            -- Line: 84
            -- upvalues: fireAnalyticsEvent (val), EventNames (upval), AppPage (upval)
            -- upvalues: FFlagSignalsNavP3Dispatch (upval), NavigationCommands (upval), u3 (val), NavigateDown (upval)
            fireAnalyticsEvent(EventNames.FriendsRenameLearnMoreClicked)

            local v1 = {
                detail = "https://en.help.roblox.com/hc/en-us/articles/37725513985812",
                name = AppPage.GenericWebPage,
                extraProps = {title = ""},
            }

            if FFlagSignalsNavP3Dispatch then
                NavigationCommands.down(NavigationCommands.fromLegacyPage(v1))
                return
            end

            u3(NavigateDown(v1, nil))
        end,
        v7
    )
    local introducingConnections = u23.introducingConnections
    local v8 = {introducingConnections}
    v7 = React.useMemo(
        function() -- Line: 101; upvalues: React (upval), Text (upval), introducingConnections (val)
            return React.createElement(
                Text,
                {
                    LayoutOrder = 1,
                    tag = "auto-y size-full-0 text-align-x-left text-wrap text-heading-small",
                    Text = introducingConnections,
                }
            )
        end,
        v8
    )
    local v9 = {u47, u23, u20}
    local v10 = React.useCallback(
        function()
            -- Line: 109
            -- upvalues: React (upval), View (upval), u20 (val), u93 (upval), Text (upval), InputLabel (upval)
            -- upvalues: InputLabelSize (upval), u23 (val), u39 (val), u47 (val)
            local createElement = React.createElement
            local v1 = View
            local v2 = {}
            local createElement_2 = React.createElement
            local v3 = {
                LayoutOrder = 1,
                RichText = true,
                tag = if not u93 then
                    "auto-y size-full-0 text-wrap grow"
                else
                    "auto-y size-full-0 text-wrap grow text-align-x-left",
                size = if not u93 then InputLabelSize.Large else nil,
                Text = u23.renameInfoText,
            }
            v2.BodyText = createElement_2(if not u93 then InputLabel else Text, v3)
            local v4 = u39

            if v4 then
                local createElement_3 = React.createElement
                v3 = {
                    LayoutOrder = 2,
                    RichText = true,
                    tag = if not u93 then "auto-y size-full-0" else "auto-y size-full-0 text-align-x-left",
                    Text = ("<u>%*</u>"):format(u23.learnMore),
                    size = if not u93 then InputLabelSize.Large else nil,
                    onActivated = u47,
                }
                v4 = createElement_3(if not u93 then InputLabel else Text, v3)
            end

            v2.LearnMoreWebLink = v4

            return createElement(
                v1,
                {
                    tag = "col size-full-0 auto-y gap-small padding-0",
                    ["align-x-left"] = not u20,
                    ["align-x-center"] = u20,
                    LayoutOrder = 2,
                },
                v2
            )
        end,
        v9
    )

    if u20 then
        return (React.createElement(
            InteractiveAlert,
            {
                richText = true,
                screenSize = v2,
                title = introducingConnections,
                middleContent = v10,
                buttonStackInfo = {
                    buttons = {
                        {
                            buttonType = ButtonType.Secondary,
                            props = {onActivated = v4, text = u23.gotIt},
                        },
                    },
                },
            }
        ))
    end

    return (React.createElement(
        PeekView,
        {
            hasScrim = true,
            mountAsFullView = true,
            returnToFullView = true,
            showDraggerInClosedState = false,
            thumbstickScrollEnabled = true,
            briefViewContentHeight = UDim.new(0, 0),
            viewStateChanged = v6,
        },
        {
            Contents = React.createElement(
                View,
                {tag = "col size-full-0 auto-y gap-small padding-xxlarge align-x-left"},
                {Title = v7, TextContent = v10()}
            ),
        }
    ))
end