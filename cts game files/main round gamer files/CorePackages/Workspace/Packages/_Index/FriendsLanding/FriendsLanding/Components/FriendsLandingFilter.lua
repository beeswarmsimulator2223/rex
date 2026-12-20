-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FriendsLanding.FriendsLanding.Components.FriendsLandingFilter
-- Decompile time: 6.27 ms

local FriendsLanding = script:FindFirstAncestor("FriendsLanding")
local dependencies = require(FriendsLanding.dependencies)
local UIBlox = dependencies.UIBlox
local Roact = dependencies.Roact
local memoize = dependencies.memoize
local TextService = dependencies.TextService
local withLocalization = dependencies.withLocalization
local PartialPageModal = UIBlox.App.Dialog.Modal.PartialPageModal
local SmallRadioButtonGroup = UIBlox.App.Cell.Small.SelectionGroup.SmallRadioButtonGroup
local ButtonType = UIBlox.App.Button.Enum.ButtonType
local withStyle = UIBlox.Style.withStyle
local compose = dependencies.SocialLibraries.RoduxTools.compose
local FriendsLandingAnalytics = require(FriendsLanding.FriendsLandingAnalytics)
local ButtonClickEvents = require(FriendsLanding.FriendsLandingAnalytics.ButtonClickEvents)
local FriendsLandingContext = require(FriendsLanding.FriendsLandingContext)
local makeFilterButtons = require(FriendsLanding.Friends.makeFilterButtons)
local filterStates = require(FriendsLanding.Friends.filterStates)
local navigationParamKeys = require(script.navigationParamKeys)
local InputHandlers = dependencies.InputHandlers
local FocusNavigationUtils = dependencies.FocusNavigationUtils
local FocusNavigableSurfaceWrapper = FocusNavigationUtils.FocusNavigableSurfaceWrapper
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum
local FocusNavigationEventNameEnum = FocusNavigationUtils.FocusNavigationEventNameEnum
local v1 = Roact.PureComponent:extend("FriendsLandingFilter")
v1.defaultProps = {}

function v1.init(a1)
    -- Line: 46
    -- upvalues: FocusNavigationEventNameEnum (val), InputHandlers (val), memoize (val), ButtonClickEvents (val)
    -- upvalues: filterStates (val), TextService (val), navigationParamKeys (val)
    a1.state = {selectedValue = a1.props.filter}

    function a1.onClose() -- Line: 52; upvalues: a1 (val)
        a1.props.navigation.goBack()
    end

    local v1 = {}
    v1[FocusNavigationEventNameEnum.NavigateBack] = {
        handler = InputHandlers.onRelease(function(a1_2) -- Line: 58; upvalues: a1 (val)
            a1.onClose()
            a1_2:cancel()
        end),
    }
    a1.focusEventHandlers = v1
    a1.onApply = memoize(function(a1_2)
        -- Line: 65
        -- upvalues: a1 (val), ButtonClickEvents (upval), filterStates (upval)
        return function()
            -- Line: 66
            -- upvalues: a1 (upval), ButtonClickEvents (upval), a1_2 (val), filterStates (upval)
            a1.props.analytics:buttonClick(
                ButtonClickEvents.FriendFilterApply,
                {filter = a1.state.selectedValue}
            )

            a1_2(a1.state.selectedValue)
            a1.onClose()

            if a1.state.selectedValue == filterStates.Inactive then
                a1.onFewestInteractionsSelection()()
            end
        end
    end)

    function a1.setSelectedValue(a1_2) -- Line: 78; upvalues: a1 (val)
        a1:setState({selectedValue = a1_2})
    end

    function a1.onCurrentSelected(a1_2) -- Line: 84; upvalues: a1 (val)
        return a1_2 == a1.state.selectedValue
    end

    function a1.getAlertPlacement(a1, a2, a3, a4) -- Line: 88; upvalues: TextService (upval); types: a3: number
        local v1 = 0
        local text = ""

        for i, v in ipairs(a2) do
            if v.id == a1 then
                v1 = i
                text = v.text
                break
            end
        end

        assert(v1 ~= 0, "getAlertPlacement expects alertFilterId to have an entry in filterButtons")

        return UDim2.fromOffset(24 + TextService:GetTextSize(text, a4.Header2.RelativeSize * a4.BaseSize, a4.Header2.Font, (Vector2.new(10000, 10000))).X + 12, (v1 - 1) * 57 + math.floor(28 - a3 / 2))
    end

    function a1.showInactiveFilterOption() -- Line: 119; upvalues: a1 (val), navigationParamKeys (upval)
        if a1.props.navigation.getParam then
            return (a1.props.navigation.getParam(navigationParamKeys.ShowInactiveFilterOption))
        end

        return nil
    end

    function a1.onFewestInteractionsSelection() -- Line: 125; upvalues: a1 (val), navigationParamKeys (upval)
        if a1.props.navigation.getParam then
            return (a1.props.navigation.getParam(navigationParamKeys.OnFewestInteractionsSelection))
        end

        return nil
    end
end

function v1.render(a1)
    -- Line: 132
    -- upvalues: withStyle (val), withLocalization (val), makeFilterButtons (val), Roact (val), PartialPageModal (val)
    -- upvalues: ButtonType (val), SmallRadioButtonGroup (val), FocusNavigableSurfaceWrapper (val)
    -- upvalues: FocusNavigableSurfaceIdentifierEnum (val)
    return withStyle(function(a1_2)
        -- Line: 133
        -- upvalues: withLocalization (upval), makeFilterButtons (upval), a1 (val), Roact (upval)
        -- upvalues: PartialPageModal (upval), ButtonType (upval), SmallRadioButtonGroup (upval)
        -- upvalues: FocusNavigableSurfaceWrapper (upval), FocusNavigableSurfaceIdentifierEnum (upval)
        return withLocalization({
            apply = "CommonUI.Messages.Action.Apply",
            all = "Feature.Friends.Label.All",
            inactive = "Feature.Friends.Label.FewestInteractions",
            inExperience = "Feature.Friends.Label.InGame",
            online = "Common.Presence.Label.Online",
            offline = "Common.Presence.Label.Offline",
            filterBy = "Feature.Friends.Heading.FilterBy",
            upsellNew = "Feature.Catalog.Label.New",
        })(function(a1_2)
            -- Line: 143
            -- upvalues: makeFilterButtons (upval), a1 (upval), Roact (upval), PartialPageModal (upval)
            -- upvalues: ButtonType (upval), SmallRadioButtonGroup (upval), FocusNavigableSurfaceWrapper (upval)
            -- upvalues: FocusNavigableSurfaceIdentifierEnum (upval)
            local v1 = makeFilterButtons(a1_2, a1.showInactiveFilterOption())
            return (Roact.createElement(
                FocusNavigableSurfaceWrapper,
                {
                    isIsolated = true,
                    surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.PopUp,
                    customEventHandlers = a1.focusEventHandlers,
                },
                {
                    Modal = Roact.createElement(
                        PartialPageModal,
                        {
                            marginSize = 0,
                            title = a1_2.filterBy,
                            screenSize = a1.props.screenSize,
                            onCloseClicked = a1.onClose,
                            buttonStackProps = {
                                buttons = {
                                    {
                                        buttonType = ButtonType.PrimarySystem,
                                        props = {
                                            isDisabled = a1.onCurrentSelected(a1.props.filter),
                                            onActivated = a1.onApply(a1.props.setFilterKeys),
                                            text = a1_2.apply,
                                        },
                                    },
                                },
                            },
                        },
                        {
                            ButtonContainer = Roact.createElement(
                                "Frame",
                                {
                                    BackgroundTransparency = 1,
                                    Size = UDim2.new(1, 0, 0, #v1 * 58 + 20),
                                },
                                {
                                    RadioButtons = Roact.createElement(
                                        SmallRadioButtonGroup,
                                        {
                                            onActivated = a1.setSelectedValue,
                                            selectedValue = a1.state.selectedValue,
                                            items = v1,
                                        }
                                    ),
                                }
                            ),
                        }
                    ),
                }
            ))
        end)
    end)
end

return compose(
    FriendsLandingAnalytics.connect(function(a1) -- Line: 187
        return {analytics = a1}
    end),
    FriendsLandingContext.connect(function(a1, a2) -- Line: 192
        return {
            filter = a1.filter,
            screenSize = a1.screenSize,
            setFilterKeys = a1.setFilterKeys,
        }
    end)
)(v1)