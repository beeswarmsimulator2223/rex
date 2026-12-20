-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GamePlayButton.GamePlayButton.PlayButtonGroupView
-- Decompile time: 5.89 ms

local Parent = script:FindFirstAncestor("GamePlayButton").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local FillBehavior = Foundation.Enums.FillBehavior
local InputSize = Foundation.Enums.InputSize
local SharedFlags = require(Parent.SharedFlags)
local FFlagLuaAppUseTokenHeightForPlayButton = SharedFlags.FFlagLuaAppUseTokenHeightForPlayButton
local FFlagLuaAppMediaGalleryGamepadSupport = SharedFlags.FFlagLuaAppMediaGalleryGamepadSupport
local FFlagEnableGameJoinEarlyAccess = SharedFlags.FFlagEnableGameJoinEarlyAccess
local ButtonHeightSizeKeyByInputSize = require(script.Parent.ButtonHeightSizeKeyByInputSize)
local PlayButtonView = require(script.Parent.PlayButtonView)

local function u32() -- Line: 21
end

local function makePlayButtonProps(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10)
    -- Line: 29
    -- upvalues: FFlagEnableGameJoinEarlyAccess (val)
    -- types: a2: string, a3: function, a7: number, a8: string?, a9: string?, a10: boolean?
    return {
        tag = a9,
        showEarlyAccessTooltip = if not FFlagEnableGameJoinEarlyAccess then nil else a10,
        playButtonState = a2,
        gameProductInfo = a1.gameProductInfo,
        localized = a1.localized,
        tokens = a1.tokens,
        hasJoinTextPlayableButtonIxp = a1.hasJoinTextPlayableButtonIxp,
        hasIconPlayButtonIxp = a1.hasIconPlayButtonIxp,
        hasPlayButtonLoadingSkeletonIxp = a1.hasPlayButtonLoadingSkeletonIxp,
        onPlayButtonActivated = a3,
        onPlaySquadButtonActivated = a1.onPlaySquadButtonActivated,
        playButtonCaptureRef = a4,
        loadingCaptureRef = a5,
        shouldLaunchWhenLoading = a1.shouldLaunchWhenLoading,
        shouldLaunchOnReleaseAfterUnmount = a1.shouldLaunchOnReleaseAfterUnmount,
        squadButtonMenuDirection = a1.squadButtonMenuDirection,
        playableText = a1.playableText,
        fiatText = a1.fiatText,
        earlyAccessCaption = if not FFlagEnableGameJoinEarlyAccess then nil else a1.earlyAccessCaption,
        earlyAccessPending = if not FFlagEnableGameJoinEarlyAccess then nil else a1.earlyAccessPending,
        hidePlayableIcon = a1.hidePlayableIcon,
        hideOptionalText = a1.hideOptionalText,
        buttonSize = a1.buttonSize,
        fillBehavior = a6,
        useUIBloxButton = a1.useUIBloxButton,
        hideIfUnplayable = a1.hideIfUnplayable,
        hideIfLoading = a1.hideIfLoading,
        LayoutOrder = a7,
        testId = a8,
    }
end

return React.memo(function(a1)
    -- Line: 74
    -- upvalues: InputSize (val), FFlagLuaAppUseTokenHeightForPlayButton (val), ButtonHeightSizeKeyByInputSize (val)
    -- upvalues: FillBehavior (val), React (val), FFlagLuaAppMediaGalleryGamepadSupport (val), PlayButtonView (val)
    -- upvalues: makePlayButtonProps (val), FFlagEnableGameJoinEarlyAccess (val), SharedFlags (val), u32 (val)
    local tokens = a1.tokens
    local buttonSize = a1.buttonSize or InputSize.Medium
    local v1 = 0

    if FFlagLuaAppUseTokenHeightForPlayButton then
        local v2 = ButtonHeightSizeKeyByInputSize[buttonSize] or "Size_1000"
        v1 = if not tokens then
            40
        else
            if not tokens.Size[v2] then 40 else tokens.Size[v2]
    end

    local Small = if not tokens then 8 else tokens.Gap.Small
    local width = a1.width

    if a1.expandWidthForSecondaryPlayButton and a1.secondaryPlayButtonState ~= nil and width ~= nil then
        width = UDim.new(width.Scale * 2, width.Offset * 2 + Small)
    end

    local Fill = if not width then a1.fillBehavior else FillBehavior.Fill
    local Fill_2 = if a1.secondaryPlayButtonState ~= nil then
        if Fill ~= "Fill" then FillBehavior.Fit else FillBehavior.Fill
    else
        if width == nil then
            Fill
        else
            if Fill ~= "Fill" then FillBehavior.Fit else FillBehavior.Fill
    local v3 = if not a1.testId then nil else ("%*--secondary"):format(a1.testId)
    local createElement = React.createElement
    local v4 = {LayoutOrder = a1.LayoutOrder, Position = a1.Position}
    v4.Size = if not FFlagLuaAppUseTokenHeightForPlayButton then
        if not width then
            if Fill ~= "Fill" then nil else UDim2.new(1, 0, 1, 0)
        else
            UDim2.new(width, UDim.new(0, 0))
    else
        UDim2.new(if not width then if Fill ~= "Fill" then UDim.new(0, 0) else UDim.new(1, 0) else width, UDim.new(0, v1))
    v4.AutomaticSize = if not FFlagLuaAppUseTokenHeightForPlayButton then
        if Fill ~= "Fill" then Enum.AutomaticSize.XY else Enum.AutomaticSize.Y
    else
        if Fill ~= "Fill" then Enum.AutomaticSize.X else nil
    v4.BackgroundTransparency = 1
    v4.BorderSizePixel = 0
    local Tag = React.Tag
    v4[Tag] = if not FFlagLuaAppMediaGalleryGamepadSupport then a1.tag else nil
    local v5 = {
        Layout = React.createElement(
            "UIListLayout",
            {
                FillDirection = Enum.FillDirection.Horizontal,
                HorizontalFlex = if Fill ~= "Fill" then
                    Enum.UIFlexAlignment.None
                else
                    Enum.UIFlexAlignment.Fill,
                Padding = UDim.new(0, Small),
                SortOrder = Enum.SortOrder.LayoutOrder,
            }
        ),
        PlayButton = React.createElement(PlayButtonView, (makePlayButtonProps(a1, a1.playButtonState, a1.onPlayButtonActivated, a1.playButtonCaptureRef, a1.loadingCaptureRef, Fill_2, 1, a1.testId, if not FFlagLuaAppMediaGalleryGamepadSupport then nil else a1.tag, if not FFlagEnableGameJoinEarlyAccess then nil else a1.showEarlyAccessTooltip))),
    }
    v5.PopForcePicker = if not SharedFlags.FFlagDebugEnablePopForcePicker then
        nil
    else
        React.createElement(
            require(script.Parent.PopForcePicker),
            {LayoutOrder = 3}
        )
    v5.SecondaryPlayButton = if not a1.secondaryPlayButtonState then
        nil
    else
        React.createElement(PlayButtonView, (makePlayButtonProps(a1, a1.secondaryPlayButtonState, a1.onSecondaryPlayButtonActivated or u32, nil, nil, Fill_2, 2, v3)))

    return createElement("Frame", v4, v5)
end)