-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.TopBar.ChatTopBarBase
-- Decompile time: 17.39 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local FFlagAppChatFoundationHeaderBar = require(AppChat.Flags.FFlagAppChatFoundationHeaderBar)
local FFlagAppChatFoundationHeaderBarPageMarginInset = require(AppChat.Flags.FFlagAppChatFoundationHeaderBarPageMarginInset)
local FFlagAppChatPerfTracking = require(AppChat.Flags.FFlagAppChatPerfTracking)
local AppChatPerfTracker = require(AppChat.Telemetry.AppChatPerfTracker)
local createBackFunc = require(script.Parent.createBackFunc)
local makeRightAlignedClose = require(script.Parent.makeRightAlignedClose)
local Foundation = require(Parent.Foundation)
local useTokens = Foundation.Hooks.useTokens
local React = require(Parent.React)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local UIBlox = require(Parent.UIBlox)
local useStyle = UIBlox.Core.Style.useStyle
local AppNavBar = require(Parent.AppNavBar)
local VisibilityControl = AppNavBar.VisibilityControl
local SharedFlags = require(Parent.SharedFlags)
local FFlagAppIaScrollAway = SharedFlags.FFlagAppIaScrollAway
local FFlagAlignSideSheetWindowCloseRight = SharedFlags.FFlagAlignSideSheetWindowCloseRight
local HeaderBar = UIBlox.App.Bar.HeaderBar
local HeaderBar_2 = Foundation.HeaderBar
local AppHeaderBar = require(Parent.AppHeaderBar)
local GetTopBarStore = require(AppChat.Stores.GetTopBarStore)
local SignalsReact = require(Parent.SignalsReact)
local ThemeBackground = require(Parent.ThemeBackground)
local useSignalState = SignalsReact.useSignalState

local function noOp() -- Line: 41
    return nil
end

local function createFoundationTitle(a1, a2, a3)
    -- Line: 57
    -- upvalues: React (val), Foundation (val)
    -- types: a1: string?, a2: boolean?, a3: boolean?
    if a1 and a1 ~= "" then
        return React.createElement(
            Foundation.Text,
            {
                LayoutOrder = 1,
                Text = a1,
                tag = {
                    ["auto-xy text-no-wrap text-truncate-end content-emphasis"] = true,
                    ["text-heading-large"] = a2 == true,
                    ["text-heading-medium"] = not a2,
                    shrink = not a3,
                },
            }
        )
    end

    return nil
end

local function resolveSideRenderers(a1, a2)
    -- Line: 85
    -- upvalues: noOp (val), createBackFunc (val), makeRightAlignedClose (val)
    -- types: a1: table, a2: table
    local renderRight = if not a1.renderRight then noOp else a1.renderRight

    if a2.renderCenter then
        return nil, nil
    end

    if a1.renderLeft then
        return a1.renderLeft, renderRight
    end

    local v1 = createBackFunc(a2.backFuncParams)

    if a2.backButtonEnabled then
        return (a2.makeBackButton(v1)), renderRight
    end

    if a2.closeButtonEnabled and not a2.wideMode then
        return nil, makeRightAlignedClose(a1.renderRight, a2.makeCloseButton(v1))
    end

    if a2.closeButtonEnabled then
        return (a2.makeCloseButton(v1)), renderRight
    end

    return noOp, renderRight
end

return function(a1)
    -- Line: 113
    -- upvalues: React (val), FFlagAppChatPerfTracking (val), AppChatPerfTracker (val), GetTopBarStore (val)
    -- upvalues: useSignalState (val), FFlagAppIaScrollAway (val), FFlagAlignSideSheetWindowCloseRight (val)
    -- upvalues: AppHeaderBar (val), useLocalization (val), useStyle (val), useTokens (val), resolveSideRenderers (val)
    -- upvalues: noOp (val), createBackFunc (val), AppNavBar (val), VisibilityControl (val), ThemeBackground (val)
    -- upvalues: FFlagAppChatFoundationHeaderBar (val), createFoundationTitle (val), HeaderBar_2 (val)
    -- upvalues: FFlagAppChatFoundationHeaderBarPageMarginInset (val), Foundation (val), HeaderBar (val)
    -- types: a1: table
    local renderLeft, renderRight, v1, v2, v3, v4
    React.useEffect(
        function() -- Line: 114; upvalues: FFlagAppChatPerfTracking (upval), AppChatPerfTracker (upval)
            if FFlagAppChatPerfTracking then
                AppChatPerfTracker.finish(AppChatPerfTracker.Events.TopBarRenderInterval)
            end
        end,
        {}
    )

    local screenName = a1.screenName
    local navigation = a1.navigation
    local v5 = useSignalState((GetTopBarStore(false).getScreenTopBar(screenName)))
    local v6 = if not FFlagAppIaScrollAway then
        nil
    else
        navigation.getScreenProps("isInExperience", false)
    local u27 = navigation.getScreenProps("topBarHeight", 0)
    local v7 = navigation.getScreenProps("navigateToRootStack", nil)
    local v8 = if not FFlagAlignSideSheetWindowCloseRight then
        nil
    else
        navigation.getScreenProps("wideMode", false)
    local headerText = v5.headerText or {}
    local backButtonEnabled = v5.backButtonEnabled
    local closeButtonEnabled = v5.closeButtonEnabled
    local isRoot = v5.isRoot
    local shouldBoldHeader = v5.shouldBoldHeader
    local isTitleLeftAligned = v5.isTitleLeftAligned
    local leftPaddingOverride = v5.leftPaddingOverride
    local rightPaddingOverride = v5.rightPaddingOverride
    local closeInputBar = v5.closeInputBar
    local isSecondary = v5.isSecondary
    local makeBackButton = AppHeaderBar.makeBackButton
    local makeCloseButton = AppHeaderBar.makeCloseButton
    local v9 = useLocalization({headerText = headerText.shouldLocalize and headerText.raw or nil})
    local headerText_2 = headerText.shouldLocalize and v9.headerText or headerText.raw or ""
    local v10 = useStyle()
    local v11 = useTokens()
    local renderCenter = if not a1.renderCenter then nil else a1.renderCenter

    if not FFlagAlignSideSheetWindowCloseRight then
        renderRight = if not a1.renderRight then noOp else a1.renderRight

        if renderCenter then
            renderRight = nil
        end

        if renderCenter then
            renderLeft = nil
        elseif not a1.renderLeft then
            v1 = createBackFunc({
                navigation = navigation,
                navigateToRootStack = v7,
                isRoot = isRoot,
                closeInputBar = closeInputBar,
            })
            renderLeft = if not backButtonEnabled then
                if not closeButtonEnabled then noOp else makeCloseButton(v1)
            else
                makeBackButton(v1)
        else
            renderLeft = a1.renderLeft
        end
    else
        local v12
        v1, v12 = resolveSideRenderers(
            a1,
            {
                renderCenter = renderCenter,
                backButtonEnabled = backButtonEnabled,
                closeButtonEnabled = closeButtonEnabled,
                wideMode = v8,
                backFuncParams = {
                    navigation = navigation,
                    navigateToRootStack = v7,
                    isRoot = isRoot,
                    closeInputBar = closeInputBar,
                },
                makeBackButton = makeBackButton,
                makeCloseButton = makeCloseButton,
            }
        )
        renderLeft = v1
        renderRight = v12
    end

    v1 = not backButtonEnabled and not closeButtonEnabled and renderCenter == nil

    if shouldBoldHeader and renderLeft == noOp then
        renderLeft = nil
    end

    local Medium = v11.Padding.Medium
    local v13 = UDim.new(0, if leftPaddingOverride == nil then Medium else leftPaddingOverride)
    local v14 = UDim.new(0, if rightPaddingOverride == nil then Medium else rightPaddingOverride)
    local v15 = if not FFlagAppIaScrollAway or v6 or not AppNavBar.getScrollAwayEnabled() then
        nil
    else
        (VisibilityControl.getHeaderBinding()):map(function(a1) -- Line: 214; upvalues: u27 (val); types: a1: number
            return UDim2.new(0, 0, 0, (a1 - 1) * (u27 + 36))
        end)
    local v16 = if not renderCenter then
        if a1.renderLeft then
            renderLeft
        else
            if not v7 then not v1 and renderLeft or nil else renderLeft
    else
        nil
    local v17 = if renderCenter then nil else if not a1.hideTitle then headerText_2 else nil
    local v18 = ThemeBackground.useThemeBackground()

    if not FFlagAppChatFoundationHeaderBar then
        local createElement_7 = React.createElement
        local View_3 = Foundation.View
        v2 = {tag = "size-full-0", LayoutOrder = -1, Size = UDim2.new(1, 0, 0, u27)}
        v2.ZIndex = if not FFlagAppIaScrollAway then nil else 2
        v2.Position = if not FFlagAppIaScrollAway then nil else v15
        v3 = {
            BackgroundSlot = if not v18 then nil else React.createElement(ThemeBackground.ThemeBackgroundHeaderSlot),
        }
        local createElement_8 = React.createElement
        v4 = {
            title = v17,
            barHeight = u27,
            renderLeft = v16,
            isSecondary = isSecondary,
            renderCenter = renderCenter,
            renderRight = renderRight,
            paddingLeft = v13,
            paddingRight = v14,
            isTitleCentered = not isTitleLeftAligned,
            contentPaddingRight = UDim.new(0, 0),
        }
        v4.backgroundTransparency = if not v18 then
            if not FFlagAppIaScrollAway then
                v10.Tokens.Color.None.Transparency
            else
                if v6 then v10.Tokens.Color.None.Transparency else nil
        else
            1
        v3.headerBar = createElement_8(HeaderBar, v4)

        return createElement_7(View_3, v2, v3)
    end

    local v19 = createFoundationTitle(v17, shouldBoldHeader, isTitleLeftAligned)
    local v20 = if not v16 then nil else v16()
    v2 = if not isTitleLeftAligned then nil else v19
    v3 = if not renderCenter then if not isTitleLeftAligned then v19 else nil else renderCenter()
    local v21 = if not renderRight then nil else renderRight()
    local v22 = false

    if v18 == nil then
        v22 = FFlagAppIaScrollAway and not v6
    end

    local createElement = React.createElement
    local Root = HeaderBar_2.Root
    local v23 = {hasBackground = v22 and not FFlagAppChatFoundationHeaderBarPageMarginInset}
    local v24 = {
        Leading = if v20 then
            React.createElement(
                HeaderBar_2.Leading,
                nil,
                {leftContent = v20, title = v2}
            )
        else
            if not v2 then
                nil
            else
                React.createElement(
                    HeaderBar_2.Leading,
                    nil,
                    {leftContent = v20, title = v2}
                ),
    }
    v24.Content = if not v3 then
        nil
    else
        React.createElement(
            HeaderBar_2.Content,
            nil,
            {centerContent = v3}
        )
    v24.Trailing = if not v21 then
        nil
    else
        React.createElement(
            HeaderBar_2.Trailing,
            nil,
            {rightContent = v21}
        )
    v4 = createElement(Root, v23, v24)
    local v25 = nil

    if FFlagAppChatFoundationHeaderBarPageMarginInset then
        v23 = v13.Offset - Medium
        v24 = v14.Offset - Medium
        v25 = React.createElement(
            Foundation.View,
            {
                Position = UDim2.fromOffset(v23, 0),
                Size = UDim2.new(1, -(v23 + v24), 1, 0),
            },
            {headerBar = v4}
        )
    end

    return React.createElement(
        Foundation.View,
        {
            LayoutOrder = -1,
            tag = if not FFlagAppChatFoundationHeaderBarPageMarginInset then nil else {["bg-surface-0"] = v22},
            Size = UDim2.new(1, 0, 0, u27),
            ZIndex = if not FFlagAppIaScrollAway then nil else 2,
            Position = if not FFlagAppIaScrollAway then nil else v15,
        },
        {
            BackgroundSlot = if not v18 then nil else React.createElement(ThemeBackground.ThemeBackgroundHeaderSlot),
            headerBar = if not v25 then v4 else nil,
            headerBarInset = v25,
        }
    )
end