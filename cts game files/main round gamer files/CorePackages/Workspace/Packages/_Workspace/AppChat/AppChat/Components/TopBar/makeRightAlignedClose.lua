-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.TopBar.makeRightAlignedClose
-- Decompile time: 1.51 ms

local Parent = script:FindFirstAncestor("AppChat").Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)

return function(a1, a2) -- Line: 8; upvalues: React (val), Foundation (val); types: a1: function?, a2: function
    return function() -- Line: 9; upvalues: a1 (val), React (upval), Foundation (upval), a2 (val)
        local v1 = if not a1 then nil else a1()

        if v1 then
            return React.createElement(
                Foundation.View,
                {tag = "row align-y-center gap-xsmall auto-xy"},
                {
                    Actions = React.createElement(
                        Foundation.View,
                        {tag = "row align-y-center gap-xsmall auto-xy", LayoutOrder = 1},
                        {Content = v1}
                    ),
                    CloseButton = React.createElement(
                        Foundation.View,
                        {tag = "auto-xy", LayoutOrder = 2},
                        {Button = a2()}
                    ),
                }
            )
        end

        return a2()
    end
end