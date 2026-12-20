-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.MomentsHeader.MomentsHeaderView
-- Decompile time: 19.74 ms

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local FFlagMomentsSearchInterface = require(Moments.Flags.FFlagMomentsSearchInterface)
local BuilderIcons = require(Parent.BuilderIcons)
local Foundation = require(Parent.Foundation)
local MomentsCommon = require(Parent.MomentsCommon)
local React = require(Parent.React)
local HeaderBar = require(Parent.UIBlox).App.Bar.HeaderBar
local Chip = Foundation.Chip
local Coachmark = Foundation.Coachmark
local IconButton = Foundation.IconButton
local Text = Foundation.Text
local View = Foundation.View
local ButtonVariant = Foundation.Enums.ButtonVariant
local ChipSize = Foundation.Enums.ChipSize
local ChipVariant = Foundation.Enums.ChipVariant
local InputSize = Foundation.Enums.InputSize
local PlusLarge = BuilderIcons.Icon.PlusLarge
local ChevronLargeLeft = BuilderIcons.Icon.ChevronLargeLeft
local CirclePerson = BuilderIcons.Icon.CirclePerson
local GradientBackdrop = MomentsCommon.Components.GradientBackdrop
local FlyoutLeftHeader = require(Parent.FlyoutSidePanel).Components.FlyoutLeftHeader
local FlyoutSidePanelIXP = require(Parent.SharedExperimentDefinition).FlyoutSidePanelIXP
local CreationMenuContainer = require(Moments.Components.CreationMenuContainer)
local NavigationMenu = require(Moments.Components.NavigationMenu)
local Constants = require(Moments.Constants)
local FFlagMomentsCreateAvatarPosts = require(Parent.SharedFlags).FFlagMomentsCreateAvatarPosts
local FFlagMomentsFixFeedForDeviceSafeInsets = require(Moments.Flags.FFlagMomentsFixFeedForDeviceSafeInsets)
local shouldUseDeviceSafeInsets = (require(Parent.Display)).shouldUseDeviceSafeInsets

local function renderFeedTypeChips(a1)
    -- Line: 87
    -- upvalues: React (val), Chip (val), ChipSize (val), ChipVariant (val), View (val)
    -- types: a1: table
    local v1
    local v2 = {}

    for i, j in a1 do
        v1 = ("Chip_%*"):format(j.id)
        v2[v1] = (React.createElement(
            Chip,
            {
                LayoutOrder = i,
                text = j.text,
                isChecked = j.isChecked,
                onActivated = j.onActivated,
                size = ChipSize.Medium,
                variant = ChipVariant.Standard,
                testId = ("--moments-header--feed-chip--%*"):format(j.id),
            }
        ))
    end

    return React.createElement(
        View,
        {
            LayoutOrder = 2,
            tag = "row align-y-center gap-small auto-xy",
            testId = "--moments-header--feed-chips",
        },
        v2
    )
end

local function renderAction(a1, a2, a3, a4)
    -- Line: 107
    -- upvalues: React (val), IconButton (val), ButtonVariant (val), InputSize (val)
    -- types: a1: string, a3: function, a4: number?
    return React.createElement(
        IconButton,
        {
            isCircular = true,
            Selectable = true,
            LayoutOrder = a4,
            icon = a2,
            onActivated = a3,
            variant = ButtonVariant.Utility,
            size = InputSize.Medium,
            testId = ("--moments-header--actions--%*"):format(a1),
        }
    )
end

local function renderCreateAction(a1, a2)
    -- Line: 120
    -- upvalues: React (val), CreationMenuContainer (val), ButtonVariant (val), renderAction (val), PlusLarge (val)
    -- types: a1: table, a2: number
    if a1.onCreateAvatarMomentPressed ~= nil then
        return React.createElement(
            CreationMenuContainer,
            {
                testId = "--moments-menu-creation",
                buttonTestId = "--moments-header--actions--create",
                layoutOrder = a2,
                buttonVariant = ButtonVariant.Utility,
                onCreateFromCaptures = a1.onCreateMomentButtonPressed,
                onCreateFromAvatar = a1.onCreateAvatarMomentPressed,
                onTriggerActivated = if not a1.showFtuxTooltip then nil else a1.onFtuxTooltipClosed,
            }
        )
    end

    return renderAction("create", PlusLarge, a1.onCreateMomentButtonPressed, a2)
end

return function(a1)
    -- Line: 135
    -- upvalues: renderAction (val), ChevronLargeLeft (val), FFlagMomentsCreateAvatarPosts (val)
    -- upvalues: renderCreateAction (val), PlusLarge (val), React (val), IconButton (val), ButtonVariant (val)
    -- upvalues: InputSize (val), NavigationMenu (val), View (val), renderFeedTypeChips (val), FlyoutSidePanelIXP (val)
    -- upvalues: FlyoutLeftHeader (val), Text (val), FFlagMomentsSearchInterface (val), BuilderIcons (val)
    -- upvalues: Foundation (val), Coachmark (val), CirclePerson (val), HeaderBar (val), GradientBackdrop (val)
    -- upvalues: FFlagMomentsFixFeedForDeviceSafeInsets (val), shouldUseDeviceSafeInsets (val), Constants (val)
    -- types: a1: table
    local v1
    local v2 = nil
    local v3 = nil
    local v4 = nil

    if a1.variant == "back" then
        function v2() -- Line: 141; upvalues: renderAction (upval), ChevronLargeLeft (upval), a1 (val)
            return renderAction("back", ChevronLargeLeft, a1.onBack, 1)
        end

        if not a1.showInteractiveButtons then
            if a1.showInteractiveButtons and a1.showCreateButton then
                function v3()
                    -- Line: 167
                    -- upvalues: FFlagMomentsCreateAvatarPosts (upval), renderCreateAction (upval), a1 (val)
                    -- upvalues: PlusLarge (upval), React (upval), IconButton (upval), ButtonVariant (upval)
                    -- upvalues: InputSize (upval)
                    if FFlagMomentsCreateAvatarPosts then
                        return (renderCreateAction(a1, 1))
                    end

                    return (React.createElement(
                        IconButton,
                        {
                            LayoutOrder = 1,
                            isCircular = true,
                            Selectable = true,
                            testId = "--moments-header--actions--create",
                            icon = PlusLarge,
                            onActivated = a1.onCreateMomentButtonPressed,
                            variant = ButtonVariant.Utility,
                            size = InputSize.Medium,
                        }
                    ))
                end
            end
        elseif a1.showNavigationMenu then
            local u8 = {}

            if a1.showCreateButton then
                local v5

                if not FFlagMomentsCreateAvatarPosts then
                    local v6 = PlusLarge
                    local onCreateMomentButtonPressed = a1.onCreateMomentButtonPressed
                    v5 = React.createElement(
                        IconButton,
                        {
                            LayoutOrder = 1,
                            isCircular = true,
                            Selectable = true,
                            testId = "--moments-header--actions--create",
                            icon = v6,
                            onActivated = onCreateMomentButtonPressed,
                            variant = ButtonVariant.Utility,
                            size = InputSize.Medium,
                        }
                    )
                else
                    v5 = renderCreateAction(a1, 1)
                end

                u8.CreateMomentButton = v5
            end

            u8.NavigationMenu = React.createElement(
                NavigationMenu,
                {
                    layoutOrder = 2,
                    buttonTestId = "--moments-header--actions--more",
                    buttonVariant = ButtonVariant.Utility,
                    onNavigateToTrending = a1.onNavigateToTrending,
                    onNavigateToMyMoments = a1.onNavigateToMyMoments,
                }
            )

            function v3() -- Line: 161; upvalues: React (upval), View (upval), u8 (val)
                return React.createElement(
                    View,
                    {tag = "row align-y-center gap-xsmall auto-xy"},
                    u8
                )
            end
        elseif a1.showInteractiveButtons and a1.showCreateButton then
            function v3()
                -- Line: 167
                -- upvalues: FFlagMomentsCreateAvatarPosts (upval), renderCreateAction (upval), a1 (val)
                -- upvalues: PlusLarge (upval), React (upval), IconButton (upval), ButtonVariant (upval)
                -- upvalues: InputSize (upval)
                if FFlagMomentsCreateAvatarPosts then
                    return (renderCreateAction(a1, 1))
                end

                return (React.createElement(
                    IconButton,
                    {
                        LayoutOrder = 1,
                        isCircular = true,
                        Selectable = true,
                        testId = "--moments-header--actions--create",
                        icon = PlusLarge,
                        onActivated = a1.onCreateMomentButtonPressed,
                        variant = ButtonVariant.Utility,
                        size = InputSize.Medium,
                    }
                ))
            end
        end
    elseif a1.variant == "base" then
        local u79

        if a1.feedTypeChips ~= nil then
            v4 = renderFeedTypeChips(a1.feedTypeChips)
        end

        local u54 = FlyoutSidePanelIXP.isFlyoutSidePanelEnabled()
        local showInteractiveButtons = a1.showInteractiveButtons

        if showInteractiveButtons then
            showInteractiveButtons = a1.showHamburger

            if showInteractiveButtons then
                showInteractiveButtons = u54
            end
        end

        function v2()
            -- Line: 182
            -- upvalues: showInteractiveButtons (val), React (upval), FlyoutLeftHeader (upval), a1 (val), u54 (val)
            -- upvalues: FlyoutSidePanelIXP (upval), View (upval), Text (upval)
            if showInteractiveButtons then
                return React.createElement(
                    FlyoutLeftHeader,
                    {
                        isRobloxLogoEnabled = false,
                        titleText = a1.title,
                        isFlyoutEntrypointEnabled = u54,
                        isAlternateEntryPointEnabled = FlyoutSidePanelIXP.isAlternateEntryPointEnabled(),
                    }
                )
            end

            return React.createElement(
                View,
                {tag = "row align-x-left align-y-center auto-xy"},
                {
                    Title = React.createElement(
                        Text,
                        {
                            tag = "auto-xy text-heading-large",
                            Text = a1.title,
                            textStyle = a1.titleTextStyle,
                        }
                    ),
                }
            )
        end

        if not FFlagMomentsSearchInterface or a1.onSearch == nil then
            u79 = nil
        else
            local MagnifyingGlass = BuilderIcons.Icon.MagnifyingGlass
            local onSearch = a1.onSearch
            u79 = React.createElement(
                IconButton,
                {
                    LayoutOrder = 0,
                    isCircular = true,
                    Selectable = true,
                    testId = "--moments-header--actions--search",
                    icon = MagnifyingGlass,
                    onActivated = onSearch,
                    variant = ButtonVariant.Utility,
                    size = InputSize.Medium,
                }
            )
        end

        if a1.showInteractiveButtons then
            local u112 = nil

            if a1.showCreateButton then
                local v7

                if not FFlagMomentsCreateAvatarPosts then
                    v7 = PlusLarge
                    local onCreateMomentButtonPressed_2 = a1.onCreateMomentButtonPressed
                    v1 = React.createElement(
                        IconButton,
                        {
                            LayoutOrder = 1,
                            isCircular = true,
                            Selectable = true,
                            testId = "--moments-header--actions--create",
                            icon = v7,
                            onActivated = onCreateMomentButtonPressed_2,
                            variant = ButtonVariant.Utility,
                            size = InputSize.Medium,
                        }
                    )
                else
                    v1 = renderCreateAction(a1, 1)
                end

                if FFlagMomentsCreateAvatarPosts then
                    v7 = {
                        LayoutOrder = 1,
                        isOpen = a1.showFtuxTooltip,
                        onClose = a1.onFtuxTooltipClosed,
                        side = Foundation.Enums.PopoverSide.Bottom,
                        title = a1.ftuxTooltipTitle,
                        text = a1.ftuxTooltipText,
                        align = Foundation.Enums.PopoverAlign.End,
                    }
                    u112 = React.createElement(Coachmark, v7, v1)
                elseif not a1.showFtuxTooltip then
                    u112 = React.createElement(
                        View,
                        {LayoutOrder = 1, tag = "auto-xy"},
                        {Action = v1}
                    )
                else
                    v7 = {
                        LayoutOrder = 1,
                        isOpen = a1.showFtuxTooltip,
                        onClose = a1.onFtuxTooltipClosed,
                        side = Foundation.Enums.PopoverSide.Bottom,
                        title = a1.ftuxTooltipTitle,
                        text = a1.ftuxTooltipText,
                        align = Foundation.Enums.PopoverAlign.End,
                    }
                    u112 = React.createElement(Coachmark, v7, v1)
                end
            end

            function v3()
                -- Line: 241
                -- upvalues: React (upval), View (upval), u79 (val), u112 (ref), a1 (val), CirclePerson (upval)
                -- upvalues: IconButton (upval), ButtonVariant (upval), InputSize (upval), NavigationMenu (upval)
                local v1
                local createElement = React.createElement
                local v2 = View
                local v3 = {SearchButton = u79, CreateMomentButton = u112}

                if not a1.showMyMomentsButton then
                    v1 = nil
                else
                    local v4 = CirclePerson
                    local onNavigateToMyMoments = a1.onNavigateToMyMoments
                    v1 = React.createElement(
                        IconButton,
                        {
                            LayoutOrder = 2,
                            isCircular = true,
                            Selectable = true,
                            testId = "--moments-header--actions--my-moments",
                            icon = v4,
                            onActivated = onNavigateToMyMoments,
                            variant = ButtonVariant.Utility,
                            size = InputSize.Medium,
                        }
                    )
                end

                v3.MyMomentsButton = v1
                v3.NavigationMenu = if not a1.showMyMomentsButton then
                    React.createElement(
                        NavigationMenu,
                        {
                            layoutOrder = 2,
                            buttonTestId = "--moments-header--actions--more",
                            buttonVariant = ButtonVariant.Utility,
                            onNavigateToTrending = a1.onNavigateToTrending,
                            onNavigateToMyMoments = a1.onNavigateToMyMoments,
                        }
                    )
                else
                    nil

                return createElement(
                    v2,
                    {tag = "row align-y-center gap-xsmall auto-xy"},
                    v3
                )
            end
        elseif u79 ~= nil then
            function v3() -- Line: 263; upvalues: u79 (val)
                return u79
            end
        end
    elseif a1.variant == "close" then
        function v3() -- Line: 268; upvalues: renderAction (upval), a1 (val)
            return renderAction("close", "icons/navigation/close_small", a1.onClose, 1)
        end
    end

    local v8 = {}
    local createElement_6 = React.createElement
    v1 = {}
    local createElement_7 = React.createElement
    local v9 = {
        testId = "--moments-header-safe-area",
        padding = a1.headerPadding,
        tag = {["size-full-0 auto-y"] = true, col = v4 ~= nil},
    }
    local v10 = {
        FeedTypeChips = v4,
        HeaderBarContainer = React.createElement(
            View,
            {
                LayoutOrder = 1,
                tag = "size-full-0 auto-y",
                testId = "--moments-header",
                Size = UDim2.new(1, 0, 0, a1.headerHeight),
            },
            {
                HeaderBar = React.createElement(
                    HeaderBar,
                    {
                        isTitleCentered = false,
                        isOnMedia = false,
                        backgroundTransparency = 1,
                        zIndex = 2,
                        barHeight = a1.headerHeight,
                        paddingLeft = UDim.new(0, 0),
                        paddingRight = UDim.new(0, 0),
                        renderLeft = v2,
                        renderRight = v3,
                    }
                ),
            }
        ),
    }
    v1.SafeAreaContent = createElement_7(View, v9, v10)
    v8.HeaderContent = createElement_6(
        View,
        {tag = "size-full-0 auto-y", testId = "--moments-header-content", ZIndex = 2},
        v1
    )

    if a1.showTopScrim then
        local createElement_10 = React.createElement
        local v11 = {
            startingTransparency = 0.4,
            endingTransparency = 1,
            rotation = 90,
            zIndex = 1,
            color3 = Color3.new(0, 0, 0),
        }
        v1 = if not FFlagMomentsFixFeedForDeviceSafeInsets then
            UDim2.fromScale(0, 0)
        else
            if not shouldUseDeviceSafeInsets then
                UDim2.fromScale(0, 0)
            else
                UDim2.fromOffset(0, a1.scrimTopOffset or 0)
        v11.position = v1
        v11.size = UDim2.new(1, 0, 0, a1.scrimHeight)
        v8.GradientScrim = createElement_10(GradientBackdrop, v11)
    end

    return React.createElement(
        View,
        {
            tag = "size-full-0",
            testId = "--moments-header-root",
            LayoutOrder = a1.layoutOrder,
            ZIndex = Constants.DisplayOrder.FeedTopBar,
        },
        v8
    )
end