-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AppShortcutBar.AppShortcutBar.Components.AppShortcut.AppShortcut
-- Decompile time: 12.16 ms

local AppShortcutBar = script:FindFirstAncestor("AppShortcutBar")
local Parent = AppShortcutBar.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local UIBlox = require(Parent.UIBlox)
local ReactFocusNavigation = require(Parent.ReactFocusNavigation)
local GetTextSize = require(Parent.Style).GetTextSize
local useStyle = UIBlox.Core.Style.useStyle
local useTokens = Foundation.Hooks.useTokens
local Icon = Foundation.Icon
local Image = Foundation.Image
local KeyLabel = UIBlox.App.Menu.KeyLabel
local KeyLabelUtilities = UIBlox.App.Menu.KeyLabelUtilities
local StateLayer = UIBlox.Core.Control.StateLayer
local Shortcut = UIBlox.App.Navigation.Shortcut
local IconWithHoldAnimation = require(script.Parent.IconWithHoldAnimation)
local FFlagShortcutBarPlatformGamepadIcons = require(AppShortcutBar.Flags).FFlagShortcutBarPlatformGamepadIcons
local u55 = game:DefineFastFlag("ShortcutUseDispatchSyntheticEvent", false)

local function getKeyLabelsWidth(a1, a2) -- Line: 26; upvalues: KeyLabelUtilities (val)
    local v1 = 0

    for i, j in a1 do
        v1 = v1 + KeyLabelUtilities.getKeyLabelWidth(j, a2)
    end

    return v1
end

local function useOnShortcutActivated(a1) -- Line: 34; upvalues: u55 (val), React (val), ReactFocusNavigation (val)
    if not u55 then
        local u24 = React.useContext(ReactFocusNavigation.FocusNavigationContext)
        return (React.useMemo(
            function() -- Line: 60; upvalues: u24 (val), a1 (val)
                return function() -- Line: 61; upvalues: u24 (upval), a1 (upval)
                    local v1 = u24._engineInterface.getSelection()

                    if not v1 then
                        return
                    end

                    local v2 = (u24.activeEventMap:getValue())[a1.inputKeyCode]

                    if v2 ~= a1.eventName then
                        return
                    end

                    u24._eventPropagationService:propagateEvent(
                        v1,
                        v2,
                        {
                            KeyCode = a1.inputKeyCode,
                            UserInputState = Enum.UserInputState.Begin,
                        },
                        false
                    )

                    task.wait(0.1)

                    u24._eventPropagationService:propagateEvent(
                        v1,
                        v2,
                        {
                            KeyCode = a1.inputKeyCode,
                            UserInputState = Enum.UserInputState.End,
                        },
                        false
                    )
                end
            end,
            {u24, a1.inputKeyCode, a1.eventName}
        ))
    end

    local u6 = React.useContext(ReactFocusNavigation.FocusNavigationContext)
    local u9 = ReactFocusNavigation.useDispatchSyntheticEvent()

    return (React.useCallback(
        function() -- Line: 39; upvalues: a1 (val), u9 (val), u6 (val)
            if a1.hasProgress then
                u9(
                    a1.eventName,
                    u6.focusedGuiObject:getValue(),
                    {
                        immediateDispatch = true,
                        UserInputState = Enum.UserInputState.Begin,
                        KeyCode = a1.inputKeyCode,
                        UserInputType = Enum.UserInputType.None,
                    }
                )
                return
            end

            u9(
                a1.eventName,
                u6.focusedGuiObject:getValue(),
                {
                    immediateDispatch = true,
                    UserInputState = Enum.UserInputState.End,
                    KeyCode = a1.inputKeyCode,
                    UserInputType = Enum.UserInputType.None,
                }
            )
        end,
        {a1.hasProgress, a1.eventName, a1.inputKeyCode, u6, u9}
    ))
end

function AppShortcut(a1)
    -- Line: 84
    -- upvalues: useStyle (val), useTokens (val), KeyLabelUtilities (val), React (val), GetTextSize (val)
    -- upvalues: KeyLabel (val), IconWithHoldAnimation (val), FFlagShortcutBarPlatformGamepadIcons (val), Image (val)
    -- upvalues: Icon (val), useOnShortcutActivated (val), Shortcut (val), StateLayer (val)
    local Size_600, Size_900, v1
    local layoutOrder = a1.layoutOrder
    local item = a1.item
    local v2 = useStyle()
    local u6 = useTokens()
    local u11 = typeof(item.icon) == "table"

    if item.hasProgress then
        Size_600 = u6.Size.Size_1300 / 2
        Size_900 = u6.Size.Size_1300 / 2
    elseif not u11 then
        Size_600 = u6.Size.Size_600
        Size_900 = u6.Size.Size_600
    else
        v1 = 0

        for i, j in item.icon do
            v1 = v1 + KeyLabelUtilities.getKeyLabelWidth(j, v2.Font)
        end

        Size_600 = v1
        Size_900 = u6.Size.Size_900
    end

    local useMemo = React.useMemo
    v1 = {u6, Size_600, item.text}
    local u65 = useMemo(
        function() -- Line: 106; upvalues: u6 (val), GetTextSize (upval), item (val), Size_600 (ref)
            local XSmall = u6.Gap.XSmall
            local LabelMedium = u6.Typography.LabelMedium

            return UDim2.new(
                0,
                Size_600 + XSmall
                    + (GetTextSize(
                        item.text,
                        math.floor(LabelMedium.FontSize),
                        LabelMedium.Font,
                        Vector2.new((1 / 0), (1 / 0)),
                        {addTemporaryPadding = false}
                    )).X,
                1,
                0
            )
        end,
        v1
    )
    local v3 = {u65, u6}
    local v4 = React.useMemo(
        function() -- Line: 118; upvalues: u65 (val), u6 (val)
            return u65 + UDim2.fromOffset(u6.Size.Size_100 * 2, 0)
        end,
        v3
    )
    local useMemo_3 = React.useMemo
    local v5 = {u11, item.icon, u6}
    local u82 = useMemo_3(
        function() -- Line: 122; upvalues: u11 (val), React (upval), item (val), KeyLabel (upval)
            local v1

            if not u11 then
                return nil
            end

            local v2 = {
                ListLayout = React.createElement(
                    "UIListLayout",
                    {
                        SortOrder = Enum.SortOrder.LayoutOrder,
                        FillDirection = Enum.FillDirection.Horizontal,
                        VerticalAlignment = Enum.VerticalAlignment.Center,
                    }
                ),
            }

            for i, j in item.icon do
                v1 = "KeyLabel_" .. tostring(i)
                v2[v1] = (React.createElement(
                    KeyLabel,
                    {iconThemeKey = "IconEmphasis", LayoutOrder = i, keyCode = j}
                ))
            end

            return v2
        end,
        v5
    )

    return (React.createElement(
        "Frame",
        {BackgroundTransparency = 1, LayoutOrder = layoutOrder, Size = u65},
        {
            ShortcutFrame = React.createElement(
                "Frame",
                {BackgroundTransparency = 1, ZIndex = 2, Size = UDim2.fromScale(1, 1)},
                {
                    Shortcut = React.createElement(
                        Shortcut,
                        {
                            size = UDim2.fromScale(1, 1),
                            automaticSize = Enum.AutomaticSize.None,
                            iconLabelGap = u6.Gap.XSmall,
                            publicProps = item,
                            labelTextSize = u6.Typography.LabelMedium.FontSize,
                            labelColorStyle = u6.Color.Label,
                            labelFontStyle = u6.Typography.LabelMedium,
                            renderIcon = React.useCallback(
                                function(a1)
                                    -- Line: 144
                                    -- upvalues: item (val), React (upval), IconWithHoldAnimation (upval)
                                    -- upvalues: Size_600 (ref), Size_900 (ref), u6 (val), u11 (val), u82 (val)
                                    -- upvalues: FFlagShortcutBarPlatformGamepadIcons (upval), Image (upval)
                                    -- upvalues: Icon (upval)
                                    if item.hasProgress then
                                        return React.createElement(
                                            IconWithHoldAnimation,
                                            {
                                                layoutOrder = a1.layoutOrder,
                                                size = UDim2.fromOffset(Size_600, Size_900),
                                                progress = item.progress,
                                                icon = item.icon,
                                                iconSize = u6.Size.Size_900 / 2,
                                            }
                                        )
                                    end

                                    return React.createElement(
                                        "Frame",
                                        {
                                            BackgroundTransparency = 1,
                                            LayoutOrder = a1.layoutOrder,
                                            Size = UDim2.fromOffset(Size_600, Size_900),
                                        },
                                        if u11 then
                                            u82
                                        else
                                            if not FFlagShortcutBarPlatformGamepadIcons
                                                or not item.isPlatformIcon then
                                                {Icon = React.createElement(
                                                    Icon,
                                                    {name = item.icon, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5)}
                                                )}
                                            else
                                                {Icon = React.createElement(
                                                    Image,
                                                    {tag = "size-full", Image = item.icon, imageStyle = u6.Color.Content.Default}
                                                )}
                                    )
                                end,
                                {
                                    item.hasProgress,
                                    item.progress,
                                    item.icon,
                                    if not FFlagShortcutBarPlatformGamepadIcons then
                                        nil
                                    else
                                        item.isPlatformIcon,
                                    if not FFlagShortcutBarPlatformGamepadIcons then nil else u6,
                                    Size_600,
                                    Size_900,
                                    u11,
                                    u82,
                                    u6.Size.Size_900,
                                }
                            ),
                        }
                    ),
                }
            ),
            StateLayer = React.createElement(
                StateLayer,
                {
                    selectable = false,
                    zIndex = 1,
                    cornerRadius = UDim.new(0, u6.Radius.Medium),
                    size = v4,
                    onActivated = useOnShortcutActivated(item),
                }
            ),
        }
    ))
end

return React.memo(AppShortcut)