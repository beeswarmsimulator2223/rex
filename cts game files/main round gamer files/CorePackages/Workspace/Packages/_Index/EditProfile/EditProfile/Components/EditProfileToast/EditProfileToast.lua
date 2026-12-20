-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.EditProfile.EditProfile.Components.EditProfileToast.EditProfileToast
-- Decompile time: 1.56 ms

local Parent = script:FindFirstAncestor("EditProfile").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local Snackbar_DEPRECATED = Foundation.Snackbar_DEPRECATED
local Enums = Foundation.Enums

return function(a1) -- Line: 12; upvalues: React (val), Snackbar_DEPRECATED (val), Enums (val); types: a1: table
    local v1, u5 = React.useState(true)
    local u9 = React.useRef(nil)

    React.useEffect(
        function() -- Line: 18; upvalues: u9 (val), u5 (val)
            if u9.current then
                task.cancel(u9.current)
            end

            u9.current = task.delay(
                5,
                function() -- Line: 25; upvalues: u5 (upval)
                    u5(false)
                end
            )

            return function() -- Line: 30; upvalues: u9 (upval)
                if u9.current then
                    task.cancel(u9.current)

                    u9.current = nil
                end
            end
        end,
        {}
    )

    if v1 then
        return React.createElement(
            Snackbar_DEPRECATED,
            {
                title = a1.text,
                icon = {
                    name = Enums.IconName.CircleCheck,
                    variant = Enums.IconVariant.Filled,
                },
                Position = UDim2.new(0.5, 0, 0, 50),
                AnchorPoint = Vector2.new(0.5, 0),
            }
        )
    end

    return nil
end