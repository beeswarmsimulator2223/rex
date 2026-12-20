-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.Dialog.useDialogResponsiveSize
-- Decompile time: 1.99 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)

require(Foundation.Enums.DialogSize)

local useOverlay = require(Foundation.Providers.Overlay.useOverlay)
local useTokens = require(Foundation.Providers.Style.useTokens)
local getResponsiveSize = require(script.Parent.getResponsiveSize)
local useDialog = require(script.Parent.useDialog)

return function(a1)
    -- Line: 16
    -- upvalues: useTokens (val), useOverlay (val), useDialog (val), React (val), getResponsiveSize (val)
    local u2 = useTokens()
    local u4 = useOverlay()
    local u6 = useDialog()
    local useCallback = React.useCallback
    local v1 = {u4, a1, u2, u6.size}
    local u15 = useCallback(
        function() -- Line: 22; upvalues: u4 (val), u6 (val), getResponsiveSize (upval), a1 (val), u2 (val)
            if not u4 then
                return
            end

            u6.setResponsiveSize(getResponsiveSize(u4.AbsoluteSize.X, a1, u2))
        end,
        v1
    )
    local v2 = {u4, a1, u15}

    React.useLayoutEffect(
        function() -- Line: 29; upvalues: u4 (val), u15 (val)
            if not u4 then
                return
            end

            u15()

            local u11 = (u4:GetPropertyChangedSignal("AbsoluteSize")):Connect(u15)

            return function() -- Line: 38; upvalues: u11 (val)
                u11:Disconnect()
            end
        end,
        v2
    )
end