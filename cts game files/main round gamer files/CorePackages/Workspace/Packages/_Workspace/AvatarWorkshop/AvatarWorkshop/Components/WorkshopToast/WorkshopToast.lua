-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarWorkshop.AvatarWorkshop.Components.WorkshopToast.WorkshopToast
-- Decompile time: 2.28 ms

local Parent = script:FindFirstAncestor("AvatarWorkshop").Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local useTokens = Foundation.Hooks.useTokens
local Toast = Foundation.Toast

return function(a1) -- Line: 26; upvalues: useTokens (val), React (val), Toast (val); types: a1: table
    local v1 = useTokens()
    local onDismiss = a1.onDismiss
    local v2 = {onDismiss}

    React.useEffect(
        function() -- Line: 30; upvalues: onDismiss (val)
            local u3 = task.delay(5, onDismiss)
            return function() -- Line: 32; upvalues: u3 (val)
                task.cancel(u3)
            end
        end,
        v2
    )

    return React.createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            ZIndex = 10,
            AutomaticSize = Enum.AutomaticSize.Y,
            AnchorPoint = Vector2.new(0.5, 1),
            Position = UDim2.new(0.5, 0, 1, -v1.Padding.Large),
            Size = UDim2.new(1, -2 * v1.Padding.Large, 0, 0),
        },
        {
            MaxWidth = React.createElement(
                "UISizeConstraint",
                {MaxSize = Vector2.new(400, (1 / 0))}
            ),
            Toast = React.createElement(
                Toast,
                {
                    title = a1.title,
                    actions = a1.actions,
                    width = UDim.new(1, 0),
                    testId = a1.testId,
                }
            ),
        }
    )
end