-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FriendsLanding.FriendsLanding.Components.FilterByButton
-- Decompile time: 17.79 ms

local FriendsLanding = script:FindFirstAncestor("FriendsLanding")
local Parent = FriendsLanding.Parent
local dependencies = require(FriendsLanding.dependencies)
local RoactRodux = require(Parent.RoactRodux)
local RoactAppPolicy = require(Parent.UniversalAppPolicy).RoactAppPolicy
local NavigateDown = require(Parent.NavigationRodux).Thunks.NavigateDown
local AppPage = require(Parent.RobloxAppEnums).AppPage
local CoreGui = dependencies.CoreGui
local Roact = dependencies.Roact
local TextService = dependencies.TextService
local UIBlox = dependencies.UIBlox
local withLocalization = dependencies.withLocalization
local Foundation = require(Parent.Foundation)
local Chip = Foundation.Chip
local Enums = Foundation.Enums
local View = Foundation.View
local Text = Foundation.Text
local Images = UIBlox.App.ImageSet.Images
local ImpressionEvents = require(FriendsLanding.FriendsLandingAnalytics.ImpressionEvents)
local Pill = UIBlox.App.Control.Pill
local withStyle = UIBlox.Style.withStyle
local withTooltip = UIBlox.App.Dialog.TooltipV2.withTooltip
local TooltipOrientation = UIBlox.App.Dialog.Enum.TooltipOrientation
local filterStates = require(FriendsLanding.Friends.filterStates)
local PillWithAlert = require(FriendsLanding.Components.PillWithAlert)
local ChipFilterGroup = require(FriendsLanding.Components.ChipFilterGroup)
local IconSize = UIBlox.App.ImageSet.Enum.IconSize
local getIconSize = UIBlox.App.ImageSet.getIconSize
local FFlagFixScalingOnFriendsLanding = require(FriendsLanding.Flags.FFlagFixScalingOnFriendsLanding)
local FFlagConnectionManagementChips = require(Parent.SharedFlags).FFlagConnectionManagementChips
local FFlagSignalsNavP3Dispatch = require(Parent.SharedFlags).FFlagSignalsNavP3Dispatch
local NavigationCommands = if not FFlagSignalsNavP3Dispatch then
    nil
else
    require(Parent.RobloxAppNavigation).NavigationCommands
local FFlagFriendsPageUserListEnabled = require(Parent.SharedFlags).FFlagFriendsPageUserListEnabled
local v1 = Roact.PureComponent:extend("FilterByButton")
v1.defaultProps = {
    layoutOrder = 1,
    friendCount = 0,
    inactiveFriendCount = 0,
    isDisabled = false,
    showFriendPruningAlert = false,
    initialShowFriendPruningTooltip = false,
    onActivated = function() -- Line: 54
    end,
    filter = filterStates.All,
    onTooltipDismissal = function() -- Line: 61
    end,
}

function v1.init(a1) -- Line: 64; upvalues: FFlagConnectionManagementChips (val), filterStates (val), AppPage (val)
    a1.state = {
        hasDismissedFriendPruningTooltip = false,
        showFriendPruningTooltip = a1.props.initialShowFriendPruningTooltip,
    }

    if FFlagConnectionManagementChips then
        a1.state.canAccessTrustedContacts = a1.props.canAccessTrustedContacts
    end

    function a1.convertFilterToTranslation(a1, a2)
        -- Line: 74
        -- upvalues: filterStates (upval), FFlagConnectionManagementChips (upval)
        if a1 == filterStates.All then
            return a2.all
        end

        if a1 == filterStates.Online then
            return a2.online
        end

        if a1 == filterStates.InExperience then
            return a2.inExperience
        end

        if a1 == filterStates.Offline then
            return a2.offline
        end

        if a1 == filterStates.Inactive then
            return a2.inactive
        end

        if FFlagConnectionManagementChips and a1 == filterStates.Trusted then
            return a2.trusted
        end

        return nil
    end

    function a1.buildFilterText(a1_2, a2, a3) -- Line: 92; upvalues: a1 (val)
        local v1 = a1.convertFilterToTranslation(a1_2, a2)

        if a3 == 0 then
            return v1
        end

        return v1 .. " (" .. a3 .. ")"
    end

    function a1.isSelected(a1) -- Line: 101; upvalues: filterStates (upval)
        if a1 == filterStates.All then
            return false
        end

        return true
    end

    function a1.dismissFriendPruningTooltip() -- Line: 109; upvalues: a1 (val)
        a1:setState({showFriendPruningTooltip = false, hasDismissedFriendPruningTooltip = true})
        a1.props.onTooltipDismissal()
    end

    if FFlagConnectionManagementChips then
        function a1.onLearnMoreClicked() -- Line: 118; upvalues: a1 (val), AppPage (upval)
            a1.props.navigateDown({
                detail = "https://en.help.roblox.com/hc/articles/46158344285204",
                name = AppPage.GenericWebPage,
                extraProps = {title = ""},
            })
        end
    end

    if FFlagConnectionManagementChips then
        function a1.getTrustedFilterText(a1_2) -- Line: 128; upvalues: a1 (val)
            if a1.props.canAccessTrustedContacts then
                return a1_2.doMoreWithTrustedFriends
            end

            return a1_2.trustedFriendsUnavailable
        end
    end
end

function v1.didMount(a1) -- Line: 137; upvalues: ImpressionEvents (val)
    if a1.props.initialShowFriendPruningTooltip and a1.props.analytics then
        a1.props.analytics:impressionEvent(
            ImpressionEvents.FriendPruningTooltipSeen,
            {
                friendCount = tostring(a1.props.friendCount),
                inactiveFriendCount = tostring(a1.props.inactiveFriendCount),
            }
        )
    end
end

function v1.didUpdate(a1) -- Line: 148
    local v1 = {}
    local initialShowFriendPruningTooltip = a1.props.initialShowFriendPruningTooltip
        and not a1.state.hasDismissedFriendPruningTooltip
    v1.showFriendPruningTooltip = initialShowFriendPruningTooltip

    a1:setState(v1)
end

function v1.render(a1)
    -- Line: 156
    -- upvalues: withStyle (val), FFlagFixScalingOnFriendsLanding (val), Images (val)
    -- upvalues: FFlagConnectionManagementChips (val), withLocalization (val), TooltipOrientation (val), CoreGui (val)
    -- upvalues: Roact (val), withTooltip (val), getIconSize (val), IconSize (val), TextService (val)
    -- upvalues: PillWithAlert (val), Pill (val), View (val), FFlagFriendsPageUserListEnabled (val)
    -- upvalues: ChipFilterGroup (val), filterStates (val), Text (val), Chip (val), Enums (val)
    return withStyle(function(a1_2)
        -- Line: 157
        -- upvalues: FFlagFixScalingOnFriendsLanding (upval), Images (upval), FFlagConnectionManagementChips (upval)
        -- upvalues: withLocalization (upval), a1 (val), TooltipOrientation (upval), CoreGui (upval), Roact (upval)
        -- upvalues: withStyle (upval), withTooltip (upval), getIconSize (upval), IconSize (upval), TextService (upval)
        -- upvalues: PillWithAlert (upval), Pill (upval), View (upval), FFlagFriendsPageUserListEnabled (upval)
        -- upvalues: ChipFilterGroup (upval), filterStates (upval), Text (upval), Chip (upval), Enums (upval)
        local u4 = if not FFlagFixScalingOnFriendsLanding then
            Images["icons/actions/filter"]
        else
            "icons/actions/filter_small"
        local v1 = {
            all = "Feature.Friends.Label.All",
            inactive = "Feature.Friends.Label.FewestInteractions",
            inExperience = "Feature.Friends.Label.InGame",
            tooltipHeader = "Feature.Friends.Label.ManageFriendsList",
            tooltipBody = "Feature.Friends.Label.ManageFriendsListCaption",
            online = "Common.Presence.Label.Online",
            offline = "Common.Presence.Label.Offline",
        }

        if FFlagConnectionManagementChips then
            v1.trusted = "Feature.Friends.TrustedConnection.Label.Trusted"
            v1.learnMore = "Feature.Chat.Action.LearnMore"
            v1.doMoreWithTrustedFriends = "Feature.Friends.Description.DoMoreWithTrustedFriends"
            v1.trustedFriendsUnavailable = "Feature.Friends.Description.TrustedFriendsUnavailable"
        end

        return withLocalization(v1)(function(a1_2)
            -- Line: 176
            -- upvalues: a1 (upval), FFlagConnectionManagementChips (upval), TooltipOrientation (upval), CoreGui (upval)
            -- upvalues: Roact (upval), withStyle (upval), withTooltip (upval), getIconSize (upval), IconSize (upval)
            -- upvalues: TextService (upval), PillWithAlert (upval), u4 (val), Pill (upval), View (upval)
            -- upvalues: FFlagFriendsPageUserListEnabled (upval), ChipFilterGroup (upval), filterStates (upval)
            -- upvalues: Text (upval), FFlagFixScalingOnFriendsLanding (upval), Chip (upval), Enums (upval)
            local v1
            local filter = a1.props.filter
            local friendCount = a1.props.friendCount
            local isDisabled = a1.props.isDisabled
            local onActivated = a1.props.onActivated
            local u18 = a1.buildFilterText(filter, a1_2, friendCount)
            local maxWidth = nil
            local webViewSupported = nil

            if FFlagConnectionManagementChips then
                maxWidth = a1.props.maxWidth
                webViewSupported = a1.props.webViewSupported
            end

            local u28 = {headerText = a1_2.tooltipHeader, bodyText = a1_2.tooltipBody}
            local u32 = {active = true, DisplayOrder = 2}
            u32.preferredOrientation = TooltipOrientation.Bottom
            u32.guiTarget = CoreGui
            local createElement = Roact.createElement
            local v2 = {
                BackgroundTransparency = 1,
                AutomaticSize = Enum.AutomaticSize.Y,
                Size = UDim2.new(1, 0, 0, 36),
                LayoutOrder = a1.props.layoutOrder,
            }
            local v3 = {}

            if a1.state.showFriendPruningTooltip then
                v1 = withStyle(function(a1_2)
                    -- Line: 206
                    -- upvalues: withTooltip (upval), u28 (val), u32 (val), getIconSize (upval), IconSize (upval)
                    -- upvalues: TextService (upval), u18 (val), Roact (upval), a1 (upval), CoreGui (upval)
                    -- upvalues: PillWithAlert (upval), u4 (upval), isDisabled (val), filter (val), onActivated (val)
                    -- upvalues: Pill (upval)
                    return withTooltip(
                        u28,
                        u32,
                        function(a1_3)
                            -- Line: 207
                            -- upvalues: a1_2 (val), getIconSize (upval), IconSize (upval), TextService (upval)
                            -- upvalues: u18 (upval), Roact (upval), a1 (upval), CoreGui (upval), PillWithAlert (upval)
                            -- upvalues: u4 (upval), isDisabled (upval), filter (upval), onActivated (upval)
                            -- upvalues: Pill (upval)
                            local Font = a1_2.Font
                            local v1 = getIconSize(IconSize.Small)
                            local v2 = Font.CaptionHeader.RelativeSize * Font.BaseSize
                            local v3 = (TextService:GetTextSize(u18, v2, Font.CaptionHeader.Font, (Vector2.new(10000, 10000)))).X
                                + 24
                            local createElement = Roact.createElement
                            local v4 = {
                                Size = UDim2.fromOffset(v3 + 4 + v1, 28),
                                LayoutOrder = a1.props.layoutOrder,
                                BackgroundTransparency = 1,
                                [Roact.Change.AbsoluteSize] = a1_3,
                                [Roact.Change.AbsolutePosition] = a1_3,
                            }
                            local v5 = {}
                            local createElement_2 = Roact.createElement
                            local Portal = Roact.Portal
                            local v6 = {}
                            local createElement_3 = Roact.createElement
                            local v7 = {DisplayOrder = 1, ZIndexBehavior = Enum.ZIndexBehavior.Sibling}
                            local v8 = {}
                            local createElement_4 = Roact.createElement
                            local v9 = {
                                ZIndex = 0,
                                BackgroundTransparency = 1,
                                Size = UDim2.fromScale(1, 1),
                                Text = "",
                            }
                            v9[Roact.Event.Activated] = a1.dismissFriendPruningTooltip
                            v9[Roact.Event.TouchSwipe] = a1.dismissFriendPruningTooltip
                            v9[Roact.Event.MouseWheelForward] = a1.dismissFriendPruningTooltip
                            v9[Roact.Event.MouseWheelBackward] = a1.dismissFriendPruningTooltip
                            v8.DismissFriendPruningTooltipButton = createElement_4("TextButton", v9)
                            v6.ScreenGui = createElement_3("ScreenGui", v7, v8)
                            v5.PortalToCoreGui = createElement_2(
                                Portal,
                                {target = CoreGui},
                                v6
                            )
                            local v10 = if not a1.props.showFriendPruningAlert then
                                Roact.createElement(
                                    Pill,
                                    {
                                        icon = u4,
                                        text = u18,
                                        isDisabled = isDisabled,
                                        isSelected = a1.isSelected(filter),
                                        onActivated = onActivated,
                                    }
                                )
                            else
                                Roact.createElement(
                                    PillWithAlert,
                                    {
                                        icon = u4,
                                        text = u18,
                                        isDisabled = isDisabled,
                                        isSelected = a1.isSelected(filter),
                                        onActivated = onActivated,
                                    }
                                )
                            v5.FilterByButtonPillPossiblyWithAlert = v10

                            return createElement("Frame", v4, v5)
                        end
                    )
                end)
            elseif a1.props.showFriendPruningAlert then
                v1 = Roact.createElement(
                    PillWithAlert,
                    {
                        icon = u4,
                        text = u18,
                        isDisabled = isDisabled,
                        isSelected = a1.isSelected(filter),
                        onActivated = onActivated,
                    }
                )
            elseif FFlagConnectionManagementChips then
                local v4
                local createElement_3 = Roact.createElement
                local v5 = {
                    UISizeConstraint = if not maxWidth then
                        nil
                    else
                        Roact.createElement(
                            "UISizeConstraint",
                            {MaxSize = Vector2.new(maxWidth, (1 / 0))}
                        ),
                    Layout = Roact.createElement(
                        "UIListLayout",
                        {
                            FillDirection = Enum.FillDirection.Vertical,
                            SortOrder = Enum.SortOrder.LayoutOrder,
                        }
                    ),
                    FilterGroup = Roact.createElement(
                        ChipFilterGroup,
                        {LayoutOrder = 1, onActivated = onActivated, isDisabled = isDisabled}
                    ),
                }

                if filterStates.Trusted ~= filter then
                    v4 = nil
                else
                    local createElement_7 = Roact.createElement
                    local v6 = {
                        Layout = Roact.createElement(
                            "UIListLayout",
                            {
                                FillDirection = Enum.FillDirection.Vertical,
                                SortOrder = Enum.SortOrder.LayoutOrder,
                                VerticalAlignment = Enum.VerticalAlignment.Top,
                            }
                        ),
                    }
                    v6.Content = Roact.createElement(
                        Text,
                        {
                            LayoutOrder = 1,
                            tag = "auto-y size-full-0 text-caption-medium text-align-x-left text-align-y-top text-wrap",
                            Text = a1.getTrustedFilterText(a1_2),
                        }
                    )
                    v6.LearnMore = if not webViewSupported
                        or not a1.props.canAccessTrustedContacts then
                        nil
                    else
                        Roact.createElement(
                            View,
                            {LayoutOrder = 2, tag = "auto-y size-full-0 padding-top-xsmall"},
                            {
                                Text = Roact.createElement(
                                    Text,
                                    {
                                        tag = "auto-xy text-caption-medium text-align-x-left text-align-y-top",
                                        RichText = true,
                                        Text = ("<u>%*</u>"):format(a1_2.learnMore),
                                        onActivated = a1.onLearnMoreClicked,
                                    }
                                ),
                            }
                        )
                    v4 = createElement_7(
                        View,
                        {tag = "auto-y size-full-0", LayoutOrder = 2},
                        v6
                    )
                end

                v5.EducationText = v4
                v1 = createElement_3(
                    View,
                    {
                        tag = if not FFlagFriendsPageUserListEnabled then
                            "auto-y size-full-0 flex-between gap-large padding-top-large padding-bottom-large"
                        else
                            "auto-y size-full-0 flex-between gap-large padding-top-large",
                    },
                    v5
                )
            else
                v1 = if not FFlagFixScalingOnFriendsLanding then
                    Roact.createElement(
                        Pill,
                        {
                            icon = u4,
                            text = u18,
                            isDisabled = isDisabled,
                            isSelected = a1.isSelected(filter),
                            onActivated = onActivated,
                        }
                    )
                else
                    Roact.createElement(
                        Chip,
                        {
                            leading = {
                                name = u4,
                                iconName = Enums.IconName.ThreeBarsHorizontalNarrowing,
                                position = Enums.IconPosition.Left,
                            },
                            text = u18,
                            isChecked = a1.isSelected(filter),
                            onActivated = onActivated,
                            isDisabled = isDisabled,
                        }
                    )
            end

            v3.Button = v1

            return createElement("Frame", v2, v3)
        end)
    end)
end

if not FFlagConnectionManagementChips then
    return v1
end

v1 = RoactRodux.connect(
    function(a1, a2) -- Line: 351
        return {}
    end,
    function(a1) -- Line: 353; upvalues: FFlagSignalsNavP3Dispatch (val), NavigationCommands (val), NavigateDown (val)
        return {
            navigateDown = function(a1_2)
                -- Line: 355
                -- upvalues: FFlagSignalsNavP3Dispatch (upval), NavigationCommands (upval), a1 (val)
                -- upvalues: NavigateDown (upval)
                if FFlagSignalsNavP3Dispatch then
                    return NavigationCommands.down(NavigationCommands.fromLegacyPage(a1_2))
                end

                return a1(NavigateDown(a1_2))
            end,
        }
    end
)(v1)

return RoactAppPolicy.connect(function(a1) -- Line: 365
    return {webViewSupported = a1.getWebViewSupport()}
end)(v1)