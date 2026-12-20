-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.UserList.UserList.Deprecated.Components.UserListPeekViewTopBar
-- Decompile time: 1.63 ms

local Parent = script:FindFirstAncestor("UserList").Parent
local React = require(Parent.React)
local RoactUtils = require(Parent.RoactUtils)
local Foundation = require(Parent.Foundation)
local useTopBarHeight = (require(Parent.RobloxAppHooks)).useTopBarHeight
local useSelector = RoactUtils.Hooks.RoactRodux.useSelector
local View = Foundation.View
local IconButton = Foundation.IconButton

return function(a1)
    -- Line: 20
    -- upvalues: useSelector (val), useTopBarHeight (val), React (val), View (val), IconButton (val)
    return React.createElement(
        View,
        {
            tag = "bg-surface-100",
            Active = true,
            BorderSizePixel = 0,
            Position = UDim2.new(0, 0, 0, 0),
            Size = UDim2.new(0, 0, 0, (useTopBarHeight())),
        },
        {
            LeftNavigationButton = React.createElement(
                IconButton,
                {
                    BackgroundTransparency = 1,
                    icon = "icons/navigation/close",
                    Position = UDim2.new(
                        0,
                        15,
                        0,
                        (useSelector(function(a1) -- Line: 21
                            return a1.TopBar.statusBarHeight
                        end))
                    ),
                    onActivated = React.useCallback(
                        function() -- Line: 26; upvalues: a1 (val)
                            a1.navigateBack()
                        end,
                        {a1.navigateBack}
                    ),
                }
            ),
        }
    )
end