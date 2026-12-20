-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Hooks.useTouchScrollEnabled
-- Decompile time: 3.29 ms

local Parent = (script:FindFirstAncestor("Moments")).Parent
local UserInputService = game:GetService("UserInputService")
local React = require(Parent.React)

return function() -- Line: 25; upvalues: React (val), UserInputService (val)
    local function isNonTouch(a1) -- Line: 26
        local v1 = true

        if a1 ~= Enum.UserInputType.MouseWheel then
            v1 = true

            if a1 ~= Enum.UserInputType.MouseButton1 then
                v1 = true

                if a1 ~= Enum.UserInputType.MouseMovement then
                    v1 = a1 == Enum.UserInputType.Keyboard
                end
            end
        end

        return v1
    end

    local v1, u5 = React.useState(function() -- Line: 33; upvalues: UserInputService (upval)
        local LastInputType = UserInputService:GetLastInputType()
        local v1 = true

        if LastInputType ~= Enum.UserInputType.MouseWheel then
            v1 = true

            if LastInputType ~= Enum.UserInputType.MouseButton1 then
                v1 = true

                if LastInputType ~= Enum.UserInputType.MouseMovement then
                    v1 = LastInputType == Enum.UserInputType.Keyboard
                end
            end
        end

        return not v1
    end)

    React.useEffect(
        function() -- Line: 37; upvalues: UserInputService (upval), u5 (val)
            local u5_2 = UserInputService.LastInputTypeChanged:Connect(function(a1) -- Line: 38; upvalues: u5 (upval)
                if a1 == Enum.UserInputType.Touch then
                    u5(true)
                    return
                end

                local v1 = true

                if a1 ~= Enum.UserInputType.MouseWheel then
                    v1 = true

                    if a1 ~= Enum.UserInputType.MouseButton1 then
                        v1 = true

                        if a1 ~= Enum.UserInputType.MouseMovement then
                            v1 = a1 == Enum.UserInputType.Keyboard
                        end
                    end
                end

                if v1 then
                    u5(false)
                end
            end)
            return function() -- Line: 45; upvalues: u5_2 (val)
                u5_2:Disconnect()
            end
        end,
        {}
    )

    return v1
end