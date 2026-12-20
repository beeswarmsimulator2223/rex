-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.SheetShim.SheetShimRoot
-- Decompile time: 2.69 ms

local Parent = script:FindFirstAncestor("Moments").Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local ReactUtils = require(Parent.ReactUtils)

require(script.Parent.SheetShimTypes)

local getSheetStructure = require(script.Parent.getSheetStructure)
local useHiddenBackdrop = require(script.Parent.useHiddenBackdrop)
local useSheetContentInsets = require(script.Parent.useSheetContentInsets)
local useComposedRef = ReactUtils.useComposedRef

return React.forwardRef(function(a1, a2)
    -- Line: 19
    -- upvalues: React (val), getSheetStructure (val), useSheetContentInsets (val), useHiddenBackdrop (val)
    -- upvalues: useComposedRef (val), Foundation (val)
    local u5, v1 = React.useState(nil)
    local v2 = {u5}
    local v3 = React.useMemo(
        function() -- Line: 21; upvalues: u5 (val), getSheetStructure (upval)
            if u5 ~= nil then
                return (getSheetStructure(u5))
            end

            return nil
        end,
        v2
    )
    local u16 = useSheetContentInsets(v3, a1.onContentInsetChanged)

    useHiddenBackdrop(v3, a1.hideBackdrop == true)

    local onClose = a1.onClose
    local v4 = {u16, onClose}
    local v5 = React.useCallback(
        function() -- Line: 28; upvalues: u16 (val), onClose (val)
            u16()
            onClose()
        end,
        v4
    )
    local v6 = useComposedRef(v1, a2)
    v4 = table.clone(a1)
    v4.onContentInsetChanged = nil
    v4.hideBackdrop = nil
    v4.onClose = v5
    v4.ref = v6

    return React.createElement(Foundation.Sheet.Root, v4)
end)