-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.HelpPage.HelpPage.Components.Touch.CCLTouchHelpPage.useCCLTouchHelpPageViewModel
-- Decompile time: 10.37 ms

local HelpPage = script:FindFirstAncestor("HelpPage")
local Parent = HelpPage.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local Display = require(Parent.Display)
local SignalsReact = require(Parent.SignalsReact)
local RobloxAppHooks = require(Parent.RobloxAppHooks)
local RobloxAppEnums = require(Parent.RobloxAppEnums)
local Constants = require(HelpPage.Constants)
local BindingConfigs = require(HelpPage.Configs.BindingConfigs)

require(HelpPage.Configs.ConfigTypes)

local useKeybinds = require(HelpPage.Hooks.useKeybinds)
require(HelpPage.Components.Touch.TouchControlList)
require(script.Parent.CCLTouchHelpPageView)

local DeviceOrientationMode = RobloxAppEnums.DeviceOrientationMode

local function createMockLayout(a1, a2) -- Line: 29; types: a2: number
    local v1 = a2 / a1.Size.Size_400
    local v2 = a1.Size.Size_700 * v1
    local v3 = v2 / 1.4142135623730951
    local v4 = a2 * 20
    local v5 = Vector2.new(v4, v4 / 2.1621621621621623)
    local v6 = a1.Gap.XSmall * v1
    local v7 = v5 - Vector2.new(v6, v6)

    return {
        size = v5,
        smallButtonSize = a2,
        centerButtonSize = a2 * 1.625,
        inset = v6,
        cornerRadius = a1.Radius.Large * v1,
        centerButtonPosition = v7
            - Vector2.new(a1.Padding.XLarge * v1 + a2 / 2 + v3, a1.Padding.Medium * v1 + a2 / 2 + v3),
        slotOffsets = {
            Vector2.new(-v3, -v3),
            Vector2.new(-v3, v3),
            Vector2.new(v3, -v3),
            Vector2.new(-v2, 0),
            Vector2.new(0, -v2),
            (Vector2.new(v3, v3)),
        },
        topPadding = a1.Padding.Medium * v1,
        sidePadding = a1.Padding.XLarge * v1,
        topGap = a1.Gap.XSmall * v1,
    }
end

local function createAbilityControl(a1, a2) -- Line: 63; upvalues: Foundation (val); types: a1: string
    local v1 = true

    if a2 ~= nil then
        v1 = a2.disabled == true
    end

    return {
        id = a1,
        label = if not a2 then "InGame.HelpMenu.GenericAction" else a2.label,
        icon = Foundation.Enums.IconName.DiamondSimplified,
        assetId = if not a2 then nil else a2.actionAssetId,
        disabled = v1,
    }
end

return function()
    -- Line: 74
    -- upvalues: useKeybinds (val), Foundation (val), RobloxAppHooks (val), SignalsReact (val), Display (val)
    -- upvalues: React (val), Constants (val), BindingConfigs (val), createAbilityControl (val), createMockLayout (val)
    -- upvalues: DeviceOrientationMode (val)
    local v1, v2
    local v3 = useKeybinds()
    local v4 = Foundation.Hooks.useTokens()
    local v5 = RobloxAppHooks.useDeviceOrientation()
    local v6 = SignalsReact.useSignalState((SignalsReact.useSignalState(Display.GetDisplayStore)).getViewportSize)
    local v7, u22 = React.useState(0)
    local v8, u27 = React.useState(0)
    local v9, u32 = React.useState(0)
    local v10 = React.useCallback(
        function(a1) -- Line: 83; upvalues: u22 (val); types: a1: userdata
            u22(a1.AbsoluteSize.X)
        end,
        {}
    )
    local v11 = React.useCallback(
        function(a1) -- Line: 86; upvalues: u27 (val); types: a1: userdata
            u27(a1.AbsoluteSize.Y)
        end,
        {}
    )
    local v12 = React.useCallback(
        function(a1) -- Line: 89; upvalues: u32 (val); types: a1: userdata
            u32(a1.AbsoluteSize.Y)
        end,
        {}
    )
    local controls = v3.controls or {}
    local v13 = {}

    for i, v in ipairs({
        {id = "UseTool", icon = Constants.HELP_PAGE.TOUCH_ICONS.TAP},
        {id = "RotateCamera", icon = Constants.HELP_PAGE.TOUCH_ICONS.ROTATE},
        {id = "ZoomInOut", icon = Constants.HELP_PAGE.TOUCH_ICONS.ZOOM},
        {id = "Move", icon = Constants.HELP_PAGE.TOUCH_ICONS.ROTATE},
    }) do
        v1 = controls[v.id] or BindingConfigs.Controls[v.id]

        if v1 then
            table.insert(
                v13,
                {
                    id = v.id,
                    label = v1.label,
                    icon = v.icon,
                    disabled = v1.disabled,
                }
            )
        end
    end

    local v14 = createAbilityControl("AbilityAction1", controls.AbilityAction1)
    local v15 = {}

    for i2 = 2, 7 do
        v1 = "AbilityAction" .. i2
        table.insert(v15, (createAbilityControl(v1, controls[v1])))
    end

    local v16 = {v14}

    for i3, j in ipairs(v15) do
        table.insert(v16, j)
    end

    table.insert(
        v16,
        {
            id = "MoreActions",
            label = "InGame.HelpMenu.GenericAction",
            icon = Foundation.Enums.IconName.DiamondSimplified,
        }
    )

    local v17 = createMockLayout(v4, v4.Size.Size_500)
    v1 = false

    if v5 == DeviceOrientationMode.Portrait then
        v1 = true

        if not (v6.X < Constants.HELP_PAGE.TOUCH_OFFSETS.SMALL_SCREEN_CUTOFF_X) then
            v1 = v6.Y < Constants.HELP_PAGE.TOUCH_OFFSETS.SMALL_SCREEN_CUTOFF_Y
        end
    end

    local v18 = (if not v1 then math.max(0, v7 * 0.5 - 2 * v4.Gap.Large) else v7)
        / 2.1621621621621623
    local v19 = math.max(v18, v8, v9)
    local v20 = v18 + v4.Gap.Large
    local v21 = {
        abilitiesAvailable = v3.abilitiesAvailable == true,
        leftControls = v13,
        rightControls = v16,
        centerControl = v14,
        slots = v15,
    }
    local v22 = {
        columnScale = 1,
        leftAnchor = if not v1 then Vector2.new(1, 0) else Vector2.zero,
    }
    local v23 = if not v1 then
        UDim2.new(0.25, 0, 0, (v19 - v8) / 2)
    else
        UDim2.fromOffset(0, v20)
    v22.leftPosition = v23
    v22.rightAnchor = if not v1 then Vector2.zero else Vector2.new(1, 0)
    v23 = if not v1 then
        UDim2.new(0.75, 0, 0, (v19 - v9) / 2)
    else
        UDim2.new(1, 0, 0, v20)
    v22.rightPosition = v23
    v22.columnWidth = if not v1 then 0.25 else 0.5
    v22.diagramSize = Vector2.new(v2, v18)
    v22.diagramOffsetY = if not v1 then (v19 - v18) / 2 else 0
    v22.topPadding = UDim.new(0, v4.Padding.Small)
    v22.bottomPadding = UDim.new(0, v4.Padding.XXLarge)
    v21.layout = v22
    v21.onSizeChanged = v10
    v21.onLeftSizeChanged = v11
    v21.onRightSizeChanged = v12
    v21.mockLayout = v17

    return v21
end