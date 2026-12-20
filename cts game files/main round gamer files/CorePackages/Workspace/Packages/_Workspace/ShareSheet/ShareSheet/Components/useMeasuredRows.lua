-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ShareSheet.ShareSheet.Components.useMeasuredRows
-- Decompile time: 2.92 ms

local Parent = script:FindFirstAncestor("ShareSheet").Parent
local AppComposition = require(Parent.AppComposition)
local Display = require(Parent.Display)
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local getShareSheetRowLayout = require(script.Parent.getShareSheetRowLayout)
local useTokens = Foundation.Hooks.useTokens

return function()
    -- Line: 23
    -- upvalues: useTokens (val), SignalsReact (val), Display (val), React (val), Signals (val), AppComposition (val)
    -- upvalues: getShareSheetRowLayout (val)
    local u1 = useTokens()
    local u8 = SignalsReact.useSignalState(Display.GetDisplayStore().getDisplaySize)
    local u13 = React.useMemo(
        function() -- Line: 26; upvalues: Signals (upval)
            local v1, v2 = Signals.createSignal(0)
            return {get = v1, set = v2}
        end,
        {}
    )
    local u17 = SignalsReact.useSignalState(u13.get)
    local u21 = AppComposition.useCompositionLayout(u13.get)
    local v1 = {u13}
    local u27 = React.useCallback(
        function(a1) -- Line: 32; upvalues: u13 (val); types: a1: userdata
            u13.set(a1.AbsoluteSize.X)
        end,
        v1
    )

    return React.useMemo(
        function()
            -- Line: 36
            -- upvalues: u17 (val), getShareSheetRowLayout (upval), u21 (val), u8 (val), u1 (val), u27 (val)
            return {
                isLayoutReady = u17 > 0,
                layout = getShareSheetRowLayout(u17, u21, u8, u1.Size.Size_1700),
                onAbsoluteSizeChanged = u27,
            }
        end,
        {u21, u8, u17, u27, u1}
    )
end