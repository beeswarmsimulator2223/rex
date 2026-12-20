-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ShareSheet.ShareSheet.Components.ShareSheetItemView
-- Decompile time: 10.89 ms

local ShareSheet = script:FindFirstAncestor("ShareSheet")
local Parent = ShareSheet.Parent
local Foundation = require(Parent.Foundation)
local Motion = require(Parent.Motion)
local React = require(Parent.React)
local UserTile_2 = require(Parent.UserTile)
local Icon = Foundation.Icon
local Text = Foundation.Text
local View = Foundation.View
local IconName = Foundation.Enums.IconName
local IconSize = Foundation.Enums.IconSize
local IconVariant = Foundation.Enums.IconVariant
local usePreferences = Foundation.Hooks.usePreferences
local useTokens = Foundation.Hooks.useTokens
local UserTile = UserTile_2.UserTile
local LayoutMode = UserTile_2.LayoutMode
local FFlagShareSheetDesktopReadiness = require(ShareSheet.Flags.FFlagShareSheetDesktopReadiness)

local function AnimatedIcon(a1)
    -- Line: 29
    -- upvalues: useTokens (val), usePreferences (val), React (val), Motion (val), View (val), Icon (val)
    -- upvalues: IconSize (val)
    -- types: a1: table
    local u2 = useTokens()
    local reducedMotion = usePreferences().reducedMotion
    local v1 = {reducedMotion, u2}
    local u12 = React.useMemo(
        function() -- Line: 32; upvalues: Motion (upval), reducedMotion (val), u2 (val)
            return {
                compressed = Motion.createState(
                    {scale = 0.75},
                    {default = Motion.transition({duration = 0})}
                ),
                rest = Motion.createState(
                    {scale = 1},
                    {
                        default = Motion.transition({
                            duration = if not reducedMotion then u2.Time.Time_300 else 0,
                            easingStyle = u2.Ease.ExpressiveOut,
                        }),
                    }
                ),
            }
        end,
        v1
    )
    local v2, u17 = Motion.useMotion(u12.rest)
    local useEffect = React.useEffect
    local v3 = {u17, a1.shouldAnimate, u12}

    useEffect(
        function() -- Line: 51; upvalues: a1 (val), u17 (val), u12 (val)
            if not a1.shouldAnimate then
                return
            end

            u17(
                u12.compressed,
                {
                    onAnimationComplete = function(a1) -- Line: 57; upvalues: u17 (upval), u12 (upval)
                        if a1 == true then
                            u17(u12.rest)
                        end
                    end,
                }
            )
        end,
        v3
    )

    return React.createElement(
        View,
        {tag = "auto-xy", scale = v2.scale},
        {
            Icon = React.createElement(
                Icon,
                {name = a1.icon, size = IconSize.Large}
            ),
        }
    )
end

return function(a1)
    -- Line: 89
    -- upvalues: useTokens (val), FFlagShareSheetDesktopReadiness (val), React (val), View (val), UserTile (val)
    -- upvalues: LayoutMode (val), Icon (val), IconName (val), IconSize (val), IconVariant (val), AnimatedIcon (val)
    -- upvalues: Text (val)
    -- types: a1: table
    local v1
    local v2 = useTokens()
    local v3 = if not FFlagShareSheetDesktopReadiness then
        nil
    else
        UDim2.fromOffset(a1.width, a1.width)
    local createElement = React.createElement
    local v4 = {
        testId = "share-sheet-item-view",
        tag = {
            ["col align-x-center gap-small auto-y"] = true,
            ["size-1700-0"] = not FFlagShareSheetDesktopReadiness,
        },
    }
    v4.Size = if not FFlagShareSheetDesktopReadiness then nil else UDim2.fromOffset(a1.width, 0)
    v4.LayoutOrder = a1.LayoutOrder
    local v5 = {}

    if not a1.primaryUserId then
        v1 = React.createElement(
            View,
            {
                LayoutOrder = 1,
                testId = "share-sheet-item",
                tag = {
                    ["align-x-center align-y-center radius-circle bg-shift-300"] = true,
                    ["size-full-1700"] = not FFlagShareSheetDesktopReadiness,
                },
                Size = v3,
                onActivated = a1.onActivated,
                selection = {Selectable = true},
            },
            {
                IconContent = React.createElement(
                    AnimatedIcon,
                    {icon = a1.icon, shouldAnimate = a1.shouldAnimate}
                ),
            }
        )
    else
        v1 = React.createElement(
            View,
            {
                LayoutOrder = 1,
                tag = {["size-full-1700"] = not FFlagShareSheetDesktopReadiness},
                Size = v3,
                testId = if not a1.secondUserId then "share-sheet-item-avatar" else "share-sheet-item-avatar-pile",
            },
            {
                Tile = React.createElement(
                    UserTile,
                    {
                        selectable = true,
                        userId = a1.primaryUserId,
                        facePileSecondUserId = a1.secondUserId,
                        layoutMode = LayoutMode.compact,
                        userPresenceType = a1.userPresence,
                        onActivated = a1.onActivated,
                    }
                ),
                SelectionIndicator = if not a1.isSelected then
                    nil
                else
                    React.createElement(
                        Icon,
                        {
                            ZIndex = 4,
                            testId = "share-sheet-item-selection-indicator",
                            name = IconName.CircleCheck,
                            size = IconSize.Small,
                            variant = IconVariant.Filled,
                            style = v2.Color.System.Contrast,
                            Position = UDim2.fromScale(0.8536, 0.1464),
                            AnchorPoint = Vector2.new(0.5, 0.5),
                        }
                    ),
            }
        )
    end

    v5.Content = v1
    v5.Label = React.createElement(
        Text,
        {
            tag = "size-full-0 auto-y text-body-small text-align-x-center content-default",
            LayoutOrder = 2,
            Text = a1.label,
            TextTruncate = Enum.TextTruncate.AtEnd,
        }
    )

    return createElement(View, v4, v5)
end