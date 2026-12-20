-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.RoactUtils.RoactUtils.Hooks.useIsGamepad
-- Decompile time: 4.19 ms

local UserInputService = game:GetService("UserInputService")
local Parent = (script:FindFirstAncestor("RoactUtils")).Parent
local React = require(Parent.React)
local useExternalEvent = require(script.Parent.useExternalEvent)
local isGamepadInput = require(script.Parent.Parent.isGamepadInput)

return function(a1)
    -- Line: 13
    -- upvalues: UserInputService (val), isGamepadInput (val), React (val), useExternalEvent (val)
    local u2 = a1

    if not u2 then
        u2 = UserInputService
    end

    local function wasLastInputGamepad() -- Line: 16; upvalues: u2 (val), isGamepadInput (upval)
        return isGamepadInput((u2:GetLastInputType()))
    end

    local v1, u9 = React.useState(wasLastInputGamepad)

    useExternalEvent(
        u2.LastInputTypeChanged,
        (React.useCallback(function(a1) -- Line: 23; upvalues: isGamepadInput (upval), u9 (val)
            local v1 = isGamepadInput(a1)

            if v1 ~= nil then
                u9(v1)
            end
        end))
    )

    React.useEffect(
        function() -- Line: 34; upvalues: u9 (val), wasLastInputGamepad (val)
            u9(wasLastInputGamepad())
        end,
        {}
    )

    return v1
end