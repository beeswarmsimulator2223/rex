-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.createChatTopBar
-- Decompile time: 12.82 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local Roact = require(Parent.Roact)
local withLocalization = require(Parent.Localization).withLocalization
local UIBlox = require(Parent.UIBlox)
local withStyle = UIBlox.Style.withStyle
local AppNavBar = require(Parent.AppNavBar)
local VisibilityControl = AppNavBar.VisibilityControl
local HeaderBarTitleLeftAligned = require(AppChat.Components.ChatConversation.HeaderBarTitleLeftAligned)
local SharedFlags = require(Parent.SharedFlags)
local FFlagAppIaScrollAway = SharedFlags.FFlagAppIaScrollAway
local FFlagAlignSideSheetWindowCloseRight = SharedFlags.FFlagAlignSideSheetWindowCloseRight
local HeaderBar = UIBlox.App.Bar.HeaderBar
local AppHeaderBar = require(Parent.AppHeaderBar)
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local FFlagAppChatDomLocatorFoundationMigration = require(AppChat.Flags.FFlagAppChatDomLocatorFoundationMigration)
local createBackFunc = require(AppChat.Components.TopBar.createBackFunc)
local makeRightAlignedClose = require(AppChat.Components.TopBar.makeRightAlignedClose)
local ThemeBackground = require(Parent.ThemeBackground)
local FlyoutSidePanelIXP = require(Parent.SharedExperimentDefinition).FlyoutSidePanelIXP
local FlyoutLeftHeader = nil

if FlyoutSidePanelIXP.isFlyoutSidePanelEnabled() then
    FlyoutLeftHeader = require(Parent.FlyoutSidePanel).Components.FlyoutLeftHeader
end

local function noOpt() -- Line: 30
    return nil
end

return function(a1)
    -- Line: 37
    -- upvalues: ThemeBackground (val), FFlagAppIaScrollAway (val), FlyoutSidePanelIXP (val)
    -- upvalues: FFlagAlignSideSheetWindowCloseRight (val), AppHeaderBar (val), withLocalization (val)
    -- upvalues: createBackFunc (val), FFlagAppChatDomLocatorFoundationMigration (val), React (val), Foundation (val)
    -- upvalues: makeRightAlignedClose (val), noOpt (val), Roact (val), FlyoutLeftHeader (ref)
    -- upvalues: HeaderBarTitleLeftAligned (val), AppNavBar (val), VisibilityControl (val), withStyle (val)
    -- upvalues: HeaderBar (val)
    local u3 = ThemeBackground.useThemeBackground()
    local u8 = if FFlagAppIaScrollAway then
        a1.navigation.getScreenProps("isInExperience", false)
    else
        if not FlyoutSidePanelIXP.isFlyoutSidePanelEnabled() then
            nil
        else
            a1.navigation.getScreenProps("isInExperience", false)
    local u20 = a1.navigation.getScreenProps("topBarHeight", 0)
    local u25 = a1.navigation.getScreenProps("navigateToRootStack", nil)
    local u32 = if not FFlagAlignSideSheetWindowCloseRight then
        nil
    else
        a1.navigation.getScreenProps("wideMode", false)
    local shouldRenderCenter = a1.shouldRenderCenter

    if shouldRenderCenter then
        shouldRenderCenter = a1.renderCenter ~= nil
    end

    local headerText = a1.headerText

    if not headerText then
        headerText = {}
    end

    local makeBackButton = AppHeaderBar.makeBackButton
    local makeCloseButton = AppHeaderBar.makeCloseButton

    return withLocalization({headerText = headerText.shouldLocalize and headerText.raw or nil})(function(a1_2)
        -- Line: 57
        -- upvalues: headerText (val), shouldRenderCenter (val), a1 (val), createBackFunc (upval), u25 (val)
        -- upvalues: makeBackButton (val), FFlagAppChatDomLocatorFoundationMigration (upval), React (upval)
        -- upvalues: Foundation (upval), FFlagAlignSideSheetWindowCloseRight (upval), u32 (val)
        -- upvalues: makeRightAlignedClose (upval), makeCloseButton (val), noOpt (upval), FlyoutSidePanelIXP (upval)
        -- upvalues: u8 (val), Roact (upval), FlyoutLeftHeader (upval), HeaderBarTitleLeftAligned (upval)
        -- upvalues: FFlagAppIaScrollAway (upval), AppNavBar (upval), VisibilityControl (upval), u20 (val), u3 (val)
        -- upvalues: ThemeBackground (upval), withStyle (upval), HeaderBar (upval)
        local headerText_2, renderCenter, u49, u82

        if not headerText.shouldLocalize then
            headerText_2 = headerText.raw
        else
            headerText_2 = a1_2.headerText

            if not headerText_2 then
                headerText_2 = headerText.raw
            end
        end

        if not shouldRenderCenter then
            function u49() -- Line: 68; upvalues: a1 (upval)
                return a1.renderRight and not a1.rightHidden and a1.renderRight() or nil
            end

            renderCenter = nil
            local u26 = createBackFunc({
                navigation = a1.navigation,
                navigateToRootStack = u25,
                isRoot = a1.isRoot,
                closeInputBar = a1.closeInputBar,
            })

            local function v1() -- Line: 82; upvalues: u26 (val)
                u26()
            end

            if a1.backButtonEnabled then
                u82 = makeBackButton(v1)

                if FFlagAppChatDomLocatorFoundationMigration and a1.backButtonTestId then
                    local u37 = u82

                    function u82() -- Line: 90; upvalues: React (upval), Foundation (upval), a1 (upval), u37 (val)
                        return React.createElement(
                            Foundation.View,
                            {tag = "auto-xy", testId = a1.backButtonTestId},
                            {backButton = u37()}
                        )
                    end
                end
            elseif not a1.closeButtonEnabled or not FFlagAlignSideSheetWindowCloseRight or u32 then
                u82 = if not a1.closeButtonEnabled then noOpt else makeCloseButton(v1)
            else
                u49 = makeRightAlignedClose(u49, makeCloseButton(v1))
                u82 = noOpt
            end
        else
            headerText_2 = ""
            u49 = nil
            u82 = nil
            renderCenter = a1.renderCenter
        end

        local u63 = not a1.backButtonEnabled

        if u63 then
            u63 = not shouldRenderCenter
        end

        if FlyoutSidePanelIXP.isFlyoutSidePanelEnabled()
            and not u8
            and u63
            and not a1.conversationId then
            function u82()
                -- Line: 117
                -- upvalues: Roact (upval), FlyoutLeftHeader (upval), headerText_2 (ref), FlyoutSidePanelIXP (upval)
                return Roact.createElement(
                    FlyoutLeftHeader,
                    {
                        isRobloxLogoEnabled = false,
                        titleText = headerText_2,
                        isFlyoutEntrypointEnabled = FlyoutSidePanelIXP.isFlyoutSidePanelEnabled(),
                        isAlternateEntryPointEnabled = FlyoutSidePanelIXP.isAlternateEntryPointEnabled(),
                    }
                )
            end
        end

        if a1.shouldBoldHeader and u82 == noOpt then
            u82 = nil
        end

        local function u83()
            -- Line: 133
            -- upvalues: Roact (upval), HeaderBarTitleLeftAligned (upval), u82 (ref), noOpt (upval), u49 (ref)
            -- upvalues: headerText_2 (ref), a1 (upval)
            return Roact.createElement(
                HeaderBarTitleLeftAligned,
                {
                    renderLeft = if u82 ~= noOpt then u82 else nil,
                    renderRight = u49,
                    titleText = headerText_2,
                    conversationId = a1.conversationId,
                    navigateToChatDetails = a1.navigateToChatDetails,
                    ignoreRightMargin = a1.rightPaddingOverride ~= nil,
                }
            )
        end

        local u107 = UDim.new(0, 12)
        local u115 = UDim.new(0, 12)

        if a1.leftPaddingOverride ~= nil then
            u107 = UDim.new(0, a1.leftPaddingOverride)
        end

        if a1.rightPaddingOverride ~= nil then
            u115 = UDim.new(0, a1.rightPaddingOverride)
        end

        local v2 = if not FFlagAppIaScrollAway or u8 or not AppNavBar.getScrollAwayEnabled() then
            nil
        else
            (VisibilityControl.getHeaderBinding()):map(function(a1)
                -- Line: 156
                -- upvalues: u20 (upval)
                -- types: a1: number
                return UDim2.new(0, 0, 0, (a1 - 1) * (u20 + 36))
            end)
        local u140 = FlyoutSidePanelIXP.isFlyoutSidePanelEnabled()

        if u140 then
            u140 = not u8

            if u140 then
                u140 = u63
            end
        end

        if u25 then
            return (Roact.createElement(
                "Frame",
                {
                    BackgroundTransparency = 1,
                    LayoutOrder = -1,
                    Size = UDim2.new(1, 0, 0, u20),
                    ZIndex = if not FFlagAppIaScrollAway then nil else 2,
                    Position = if not FFlagAppIaScrollAway then nil else v2,
                },
                {
                    BackgroundSlot = if not u3 then
                        nil
                    else
                        Roact.createElement(ThemeBackground.ThemeBackgroundHeaderSlot),
                    headerBar = withStyle(function(a1_2)
                        -- Line: 177
                        -- upvalues: Roact (upval), HeaderBar (upval), a1 (upval), u140 (val), headerText_2 (ref)
                        -- upvalues: u20 (upval), u82 (ref), u83 (val), renderCenter (ref), u49 (ref), u107 (ref)
                        -- upvalues: u115 (ref), u3 (upval), FFlagAppIaScrollAway (upval), u8 (upval)
                        local createElement = Roact.createElement
                        local v1 = HeaderBar
                        local v2 = {
                            title = if a1.conversationId then nil else if not u140 then headerText_2 else nil,
                            barHeight = u20,
                        }
                        v2.renderLeft = if not a1.conversationId then u82 else nil
                        v2.isSecondary = a1.isSecondary
                        v2.renderCenter = if not a1.conversationId then renderCenter else u83
                        v2.renderRight = if not a1.conversationId then u49 else nil
                        v2.paddingLeft = u107
                        v2.paddingRight = u115
                        v2.isTitleCentered = not a1.isTitleLeftAligned
                        v2.contentPaddingRight = UDim.new(0, 0)
                        v2.backgroundTransparency = if not u3 then
                            if not FFlagAppIaScrollAway then
                                a1_2.Tokens.Color.None.Transparency
                            else
                                if u8 then
                                    a1_2.Tokens.Color.None.Transparency
                                else
                                    if a1.isDialog then
                                        a1_2.Tokens.Color.None.Transparency
                                    else
                                        nil
                        else
                            1

                        return createElement(v1, v2)
                    end),
                }
            ))
        end

        return (Roact.createElement(
            "Frame",
            {
                BackgroundTransparency = 1,
                LayoutOrder = -1,
                Size = UDim2.new(1, 0, 0, u20),
                ZIndex = if not FFlagAppIaScrollAway then nil else 2,
                Position = if not FFlagAppIaScrollAway then nil else v2,
            },
            {
                BackgroundSlot = if not u3 then
                    nil
                else
                    Roact.createElement(ThemeBackground.ThemeBackgroundHeaderSlot),
                headerBar = withStyle(function(a1_2)
                    -- Line: 207
                    -- upvalues: Roact (upval), HeaderBar (upval), a1 (upval), u140 (val), headerText_2 (ref)
                    -- upvalues: u20 (upval), u63 (val), u82 (ref), u83 (val), renderCenter (ref), u49 (ref), u107 (ref)
                    -- upvalues: u115 (ref), u3 (upval), FFlagAppIaScrollAway (upval), u8 (upval)
                    local createElement = Roact.createElement
                    local v1 = HeaderBar
                    local v2 = {
                        title = if a1.conversationId then nil else if not u140 then headerText_2 else nil,
                        barHeight = u20,
                    }
                    v2.renderLeft = not a1.conversationId and not u63 and u82 or nil
                    v2.isSecondary = a1.isSecondary
                    v2.renderCenter = if not a1.conversationId then renderCenter else u83
                    v2.renderRight = if not a1.conversationId then u49 else nil
                    v2.paddingLeft = u107
                    v2.paddingRight = u115
                    v2.isTitleCentered = not a1.isTitleLeftAligned
                    v2.contentPaddingRight = UDim.new(0, 0)
                    v2.backgroundTransparency = if not u3 then
                        if not FFlagAppIaScrollAway then
                            a1_2.Tokens.Color.None.Transparency
                        else
                            if u8 then
                                a1_2.Tokens.Color.None.Transparency
                            else
                                if a1.isDialog then
                                    a1_2.Tokens.Color.None.Transparency
                                else
                                    nil
                    else
                        1

                    return createElement(v1, v2)
                end),
            }
        ))
    end)
end