-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceSideSheet.InExperienceSideSheet.Components.ShortcutButton
-- Decompile time: 14.73 ms

local InExperienceSideSheet = script:FindFirstAncestor("InExperienceSideSheet")
local Parent = InExperienceSideSheet.Parent
local React = require(Parent.React)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local Foundation = require(Parent.Foundation)
local useTokens = Foundation.Hooks.useTokens
local isBuilderIcon = Foundation.Utility.isBuilderIcon
local Icon = Foundation.Icon
local IconSize = Foundation.Enums.IconSize
local Text = Foundation.Text
local View = Foundation.View
local Enums = require(InExperienceSideSheet.Common.Enums)
local FFlagSideSheetEmphasizeLeave = require(InExperienceSideSheet.Flags).FFlagSideSheetEmphasizeLeave
local ButtonWidth = Enums.ButtonWidth
local u43 = Signals.createSignal(nil)

local function v1(a1) -- Line: 29; types: a1: number
    return a1 + (1 - a1) * 0.5
end

return React.memo(function(a1)
    -- Line: 44
    -- upvalues: useTokens (val), useLocalization (val), SignalsReact (val), u43 (val), React (val), IconSize (val)
    -- upvalues: isBuilderIcon (val), FFlagSideSheetEmphasizeLeave (val), ButtonWidth (val), View (val), Icon (val)
    -- upvalues: Text (val)
    -- types: a1: table
    local v1 = useTokens()
    local label = useLocalization({label = a1.label}).label
    local v2 = SignalsReact.useSignalState(a1.getIsEnabled)
    local v3 = SignalsReact.useSignalState(a1.getShortcutIcon or u43)
    local useCallback = React.useCallback
    local v4 = {a1.getOnActivated}
    local v5 = useCallback(
        function() -- Line: 56; upvalues: a1 (val)
            a1.getOnActivated()()
        end,
        v4
    )
    local Medium = IconSize.Medium
    local XSmall = v1.Gap.XSmall

    if isBuilderIcon(v3) then
        Medium = IconSize.XLarge
        XSmall = v1.Gap.Small
    end

    local v6 = FFlagSideSheetEmphasizeLeave and a1.isEmphasized == true
    local Background = if not v6 then
        v1.Color.ActionStandard.Background
    else
        v1.Color.ActionSoftEmphasis.Background
    local Foreground = if not v6 then
        v1.Color.ActionStandard.Foreground
    else
        v1.Color.ActionSoftEmphasis.Foreground
    local width = a1.width or ButtonWidth.Full
    local v7 = width == ButtonWidth.Full
    local createElement = React.createElement
    local v8 = {
        tag = {
            ["row align-x-center align-y-center gap-small radius-medium"] = true,
            ["bg-action-standard"] = not v6,
            ["size-full-1000"] = v7,
            ["fill size-0-1000"] = not v7,
        },
    }
    local v9 = {
        FillDirection = Enum.FillDirection.Horizontal,
        Padding = UDim.new(0, XSmall),
    }
    v8.layout = v9
    v8.isDisabled = not v2

    if not v2 then
        v9 = {Color3 = Background.Color3}
        local Transparency = Background.Transparency
        v9.Transparency = Transparency + (1 - Transparency) * 0.5
    else
        v9 = Background
    end

    v8.backgroundStyle = v9
    v8.onActivated = v5
    v8.testId = if not FFlagSideSheetEmphasizeLeave then nil else a1.testId
    v8.LayoutOrder = a1.layoutOrder

    return createElement(
        View,
        v8,
        {
            ShortcutIcon = if not v3 then
                nil
            else
                React.createElement(
                    Icon,
                    {LayoutOrder = 1, name = v3, size = Medium}
                ),
            Text = React.createElement(
                Text,
                {
                    LayoutOrder = 2,
                    tag = {["auto-x text-label-medium"] = true, ["content-action-standard"] = not v6},
                    Text = label,
                    textStyle = if not v2 then {Transparency = 0.5, Color3 = Foreground.Color3} else Foreground,
                }
            ),
        }
    )
end)