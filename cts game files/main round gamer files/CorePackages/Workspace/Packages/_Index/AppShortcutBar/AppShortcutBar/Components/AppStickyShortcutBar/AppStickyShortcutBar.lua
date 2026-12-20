-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AppShortcutBar.AppShortcutBar.Components.AppStickyShortcutBar.AppStickyShortcutBar
-- Decompile time: 10.22 ms

local AppShortcutBar = script:FindFirstAncestor("AppShortcutBar")
local Parent = AppShortcutBar.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local FocusNavigationUtils = require(Parent.FocusNavigationUtils)
local Responsive = require(Parent.Responsive)
local Display = require(Parent.Display)
local useTokens = Foundation.Hooks.useTokens
local FocusNavigationEventNameEnum = FocusNavigationUtils.FocusNavigationEventNameEnum
local useFocusedTextBox = FocusNavigationUtils.useFocusedTextBox
local useSelector = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector
local useSignalState = require(Parent.SignalsReact).useSignalState
local LoginStatus = require(Parent.RobloxAppEnums).LoginStatus
local u44 = game:DefineFastFlag("DisallowStickyShortcutBarOnNotLoggedIn", false)
local SharedFlags = require(Parent.SharedFlags)
local FFlagUseSignalsForAuthenticationStatus = SharedFlags.FFlagUseSignalsForAuthenticationStatus
local FFlagEnableStickyShortcutBarOnAllPlatforms = SharedFlags.FFlagEnableStickyShortcutBarOnAllPlatforms
local FFlagUnifyShortcutBarUnifiedIXPExposure = SharedFlags.FFlagUnifyShortcutBarUnifiedIXPExposure
local FFlagEnableStickyShortcutBarOnAllPlatformsIxpEnabled = require(AppShortcutBar.Flags).FFlagEnableStickyShortcutBarOnAllPlatformsIxpEnabled
local GetAuthenticationStatusStore = if not FFlagUseSignalsForAuthenticationStatus then
    nil
else
    require(Parent.AuthenticationStatus).GetAuthenticationStatusStore

local function selectUserLoggedIn(a1) -- Line: 29; upvalues: LoginStatus (val)
    return a1.AuthenticationStatus
        and a1.AuthenticationStatus.status == LoginStatus.LOGGED_IN
end

local useAppShortcutBarHeight = require(AppShortcutBar.Hooks).useAppShortcutBarHeight
local useIsStickyShortcutBarEnabled = require(AppShortcutBar.Hooks).useIsStickyShortcutBarEnabled
local GetShortcutBarStatusStore = require(AppShortcutBar.Stores.GetShortcutBarStatusStore)
local AppShortcut = require(AppShortcutBar.Components.AppShortcut).AppShortcut
local useStickyShortcutBarExposureLogging = require(AppShortcutBar.Hooks.useStickyShortcutBarExposureLogging)

function AppStickyShortcutBar(a1)
    -- Line: 41
    -- upvalues: GetShortcutBarStatusStore (val), useTokens (val), useAppShortcutBarHeight (val), Responsive (val)
    -- upvalues: useFocusedTextBox (val), FFlagEnableStickyShortcutBarOnAllPlatforms (val)
    -- upvalues: useIsStickyShortcutBarEnabled (val), useSignalState (val), Display (val), u44 (val)
    -- upvalues: FFlagUseSignalsForAuthenticationStatus (val), GetAuthenticationStatusStore (val), LoginStatus (val)
    -- upvalues: useSelector (val), selectUserLoggedIn (val), FocusNavigationEventNameEnum (val), React (val)
    -- upvalues: FFlagEnableStickyShortcutBarOnAllPlatformsIxpEnabled (val)
    -- upvalues: FFlagUnifyShortcutBarUnifiedIXPExposure (val), useStickyShortcutBarExposureLogging (val)
    -- upvalues: AppShortcut (val)
    local v1, v2, v3
    local u3 = GetShortcutBarStatusStore(false)
    local v4 = useTokens()
    local v5 = useAppShortcutBarHeight()
    local v6 = Responsive.usePreferredInput() == Responsive.Input.Directional
    local v7 = useFocusedTextBox()
    local v8 = if not FFlagEnableStickyShortcutBarOnAllPlatforms then
        nil
    else
        useIsStickyShortcutBarEnabled(a1.currentPage)
    local v9 = if not FFlagEnableStickyShortcutBarOnAllPlatforms then
        nil
    else
        useSignalState(Display.GetDisplayStore().getDeviceSafePadding)

    if FFlagEnableStickyShortcutBarOnAllPlatforms then
        v9 = {
            left = math.ceil(v9.left),
            top = math.ceil(v9.top),
            right = math.ceil(v9.right),
            bottom = math.ceil(v9.bottom),
        }
    end

    local v10 = nil

    if u44 then
        v10 = if not FFlagUseSignalsForAuthenticationStatus then
            useSelector(selectUserLoggedIn)
        else
            (useSignalState(GetAuthenticationStatusStore(false).getStatus)) == LoginStatus.LOGGED_IN
    end

    local u94 = not a1.items

    if not u94 then
        u94 = true

        if #a1.items ~= 0 then
            if #a1.items ~= 1 then
                u94 = v7

                if not u94 then
                    u94 = u44

                    if u94 then
                        u94 = not v10
                    end
                end
            else
                u94 = true

                if a1.items[1].eventName ~= FocusNavigationEventNameEnum.NavigateBack then
                    u94 = v7

                    if not u94 then
                        u94 = u44

                        if u94 then
                            u94 = not v10
                        end
                    end
                end
            end
        end
    end

    if FFlagEnableStickyShortcutBarOnAllPlatforms then
        u94 = not v8
    end

    local v11 = {u94}
    React.useEffect(
        function() -- Line: 82; upvalues: u3 (val), u94 (ref)
            u3.setShortcutBarVisible(not u94)
        end,
        v11
    )

    if FFlagEnableStickyShortcutBarOnAllPlatformsIxpEnabled and not FFlagUnifyShortcutBarUnifiedIXPExposure then
        useStickyShortcutBarExposureLogging(not u94)
    end

    if FFlagEnableStickyShortcutBarOnAllPlatforms then
        local u148 = math.max(v5 - v9.bottom, 0)
        local useEffect_2 = React.useEffect
        v1 = {u94, u148, u3.setShortcutBarReservedHeight}

        useEffect_2(
            function() -- Line: 95; upvalues: u3 (val), u94 (ref), u148 (val)
                u3.setShortcutBarReservedHeight(if not u94 then u148 else 0)
            end,
            v1
        )

        local useEffect_3 = React.useEffect
        v1 = {u3.setShortcutBarReservedHeight}

        useEffect_3(
            function() -- Line: 99; upvalues: u3 (val)
                return function() -- Line: 100; upvalues: u3 (upval)
                    u3.setShortcutBarReservedHeight(0)
                end
            end,
            v1
        )
    end

    if u94 then
        return nil
    end

    local v12 = nil
    local v13 = {
        UIListLayout = React.createElement(
            "UIListLayout",
            {
                SortOrder = Enum.SortOrder.LayoutOrder,
                FillDirection = Enum.FillDirection.Horizontal,
                VerticalAlignment = Enum.VerticalAlignment.Center,
                Padding = UDim.new(0, v4.Gap.Large),
            }
        ),
    }
    local items = if not FFlagEnableStickyShortcutBarOnAllPlatforms then
        a1.items
    else
        a1.items or {}
    v1 = if not v6 then #items else math.min(#items, 4)
    local v14 = 0
    local v15 = nil
    local v16 = nil

    for i, j in items, v15, v16 do
        if v14 < v1 and j.eventName ~= FocusNavigationEventNameEnum.NavigateBack then
            v14 = v14 + 1
            v3 = "Item_" .. tostring(if not v6 then v14 else v1 - v14 + 1)
            v13[v3] = (React.createElement(
                AppShortcut,
                {layoutOrder = v2, item = j}
            ))
        end

        if j.eventName == FocusNavigationEventNameEnum.NavigateBack then
            v12 = React.createElement(
                AppShortcut,
                {item = j}
            )
        end
    end

    local v17 = FFlagEnableStickyShortcutBarOnAllPlatforms and not a1.isLeftNavVisible

    return (React.createElement(
        "ImageButton",
        {
            BorderSizePixel = 0,
            Selectable = false,
            AutoButtonColor = false,
            BackgroundColor3 = v4.Color.Surface.Surface_0.Color3,
            BackgroundTransparency = v4.Color.Surface.Surface_0.Transparency,
            Size = if not FFlagEnableStickyShortcutBarOnAllPlatforms then
                UDim2.new(1, 0, 0, v5)
            else
                UDim2.new(1, v9.right + (if not v17 then 0 else v9.left), 0, v5),
            AnchorPoint = Vector2.new(0, 1),
            Position = if not FFlagEnableStickyShortcutBarOnAllPlatforms then
                UDim2.fromScale(0, 1)
            else
                UDim2.new(0, if not v17 then 0 else -v9.left, 1, v9.bottom),
        },
        {
            Divider = React.createElement(
                "Frame",
                {
                    BorderSizePixel = 0,
                    BackgroundColor3 = v4.Color.Stroke.Default.Color3,
                    BackgroundTransparency = v4.Color.Stroke.Default.Transparency,
                    Size = UDim2.new(1, 0, 0, 1),
                }
            ),
            ShortcutsFrame = React.createElement(
                "Frame",
                {
                    BackgroundTransparency = 1,
                    Size = UDim2.fromScale(1, 1),
                    AnchorPoint = Vector2.new(0.5, 0),
                    Position = UDim2.fromScale(0.5, 0),
                },
                {
                    UISizeConstraint = React.createElement(
                        "UISizeConstraint",
                        {MaxSize = Vector2.new(v4.Size.Size_3000 * 16, v5)}
                    ),
                    Padding = React.createElement(
                        "UIPadding",
                        {
                            PaddingLeft = UDim.new(0, v4.Size.Size_800),
                            PaddingTop = UDim.new(0, v4.Padding.XSmall),
                            PaddingRight = UDim.new(0, v4.Size.Size_800),
                            PaddingBottom = UDim.new(0, v4.Padding.XSmall),
                        }
                    ),
                    BackShortcutFrame = React.createElement(
                        "Frame",
                        {
                            BackgroundTransparency = 1,
                            Size = UDim2.fromScale(0, 1),
                            AnchorPoint = Vector2.new(0, 0.5),
                            Position = UDim2.fromScale(0, 0.5),
                            AutomaticSize = Enum.AutomaticSize.XY,
                        },
                        {BackShortcut = v12}
                    ),
                    RightShortcutsFrame = React.createElement(
                        "Frame",
                        {
                            BackgroundTransparency = 1,
                            Size = UDim2.fromScale(0, 1),
                            AnchorPoint = Vector2.new(1, 0.5),
                            Position = UDim2.fromScale(1, 0.5),
                            AutomaticSize = Enum.AutomaticSize.X,
                        },
                        v13
                    ),
                }
            ),
        }
    ))
end

return AppStickyShortcutBar