-- Script path: game:GetService("CorePackages").Packages._Index.RecycledInlineLayout.RecycledInlineLayout.Leaves.SelectableText
-- Decompile time: 3.20 ms

local RecycledInlineLayout = script:FindFirstAncestor("RecycledInlineLayout")
local Parent = RecycledInlineLayout.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local Signals = require(Parent.Signals)
local Toolkit = require(RecycledInlineLayout.Toolkit)
local TextLeaf = Toolkit.TextLeaf

local function clearSelection(a1) -- Line: 16; types: a1: userdata?
    if a1 == nil then
        return
    end

    if a1:IsFocused() then
        a1:ReleaseFocus()
    end

    a1.SelectionStart = -1
    a1.CursorPosition = -1
end

local v1, v2 = Toolkit.defineLeaf({
    name = "SelectableText",
    canForceSplit = true,
    view = React.memo(function(a1)
        -- Line: 27
        -- upvalues: React (val), Toolkit (val), Signals (val), TextLeaf (val), Foundation (val)
        local u4 = React.useRef(nil)
        local u8 = Toolkit.Utils.useRecyclingAssignment()
        local v1 = {u8}

        React.useLayoutEffect(
            function() -- Line: 33; upvalues: Signals (upval), u8 (val), u4 (val)
                local u0 = nil
                return (Signals.createEffect(function(a1) -- Line: 35; upvalues: u8 (upval), u0 (ref), u4 (upval)
                    local v1 = u8(a1)
                    local key = if not v1 then nil else v1.key

                    if key == nil or u0 ~= nil and key ~= u0 then
                        local current = u4.current

                        if current ~= nil then
                            if current:IsFocused() then
                                current:ReleaseFocus()
                            end

                            current.SelectionStart = -1
                            current.CursorPosition = -1
                        end
                    end

                    u0 = key or u0
                end))
            end,
            v1
        )

        Toolkit.Utils.useTestId(
            a1.testId,
            {u4}
        )

        local v2 = TextLeaf.styleProps(a1, Foundation.Hooks.useTokens())
        v2.BackgroundTransparency = 1
        v2.BorderSizePixel = 0
        v2.Size = UDim2.fromScale(1, 1)
        v2.Text = a1.Text
        v2.TextEditable = false
        v2.ClearTextOnFocus = false
        v2.TextWrapped = false
        v2.RichText = false
        v2.ref = u4

        return React.createElement("TextBox", v2)
    end),
    props = {
        Text = {layout = "split", delivery = "binding"},
        fontStyle = {layout = "measure", delivery = "binding"},
        SplitBy = {layout = "measure", delivery = "binding"},
        textStyle = {layout = "none", delivery = "binding"},
    },
    measure = TextLeaf.measure,
    split = TextLeaf.split,
    trimStart = TextLeaf.trimStart,
    trimEnd = TextLeaf.trimEnd,
})

return {SelectableText = v1, definition = v2}