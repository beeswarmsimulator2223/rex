-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.Popover.Anchor.PopoverAnchor
-- Decompile time: 2.10 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local PopoverContext = require(script.Parent.Parent.PopoverContext)
local StudioUri = require(Foundation.Utility.Plugin.StudioUri)

require(Foundation.Components.Types)

local View = require(Foundation.Components.View)
local withCommonProps = require(Foundation.Utility.withCommonProps)
local React = require(Parent.React)

return React.forwardRef(function(a1, a2)
    -- Line: 22
    -- upvalues: React (val), PopoverContext (val), StudioUri (val), View (val), withCommonProps (val)
    local u5 = React.useContext(PopoverContext)
    local u9 = React.useRef(nil)

    React.useImperativeHandle(
        a2,
        function() -- Line: 27; upvalues: u9 (val)
            return u9.current
        end,
        {}
    )

    React.useLayoutEffect(function() -- Line: 32; upvalues: StudioUri (upval), a1 (val), u5 (val), u9 (val)
        if StudioUri.isStudioUri(a1.anchorRef) then
            u5.setAnchorUri(a1.anchorRef)
            return
        end

        if typeof(a1.anchorRef) == "table" and a1.anchorRef.current then
            u5.setAnchor(a1.anchorRef.current)
            return
        end

        u5.setAnchor(u9.current)
    end)

    if a1.anchorRef then
        return nil
    end

    a1.testId = ("%*--anchor"):format(u5.testId)

    return React.createElement(
        View,
        withCommonProps(
            a1,
            {tag = "auto-xy", ref = u9}
        ),
        a1.children
    )
end)