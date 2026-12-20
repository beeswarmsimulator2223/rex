-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.RoactUtils.RoactUtils.Hooks.useInputType
-- Decompile time: 5.51 ms

local UserInputService = game:GetService("UserInputService")
local Parent = script:FindFirstAncestor("RoactUtils").Parent
local React = require(Parent.React)
local useExternalEvent = require(script.Parent.useExternalEvent)
local getInputGroup = (require(Parent.InputType)).getInputGroup

return function(a1)
    -- Line: 13
    -- upvalues: UserInputService (val), getInputGroup (val), React (val), useExternalEvent (val)
    local u2 = a1

    if not u2 then
        u2 = UserInputService
    end

    local function getLastInputType() -- Line: 16; upvalues: u2 (val), getInputGroup (upval)
        return getInputGroup((u2:GetLastInputType()))
    end

    local v1, u9 = React.useState(getLastInputType)

    useExternalEvent(
        u2.LastInputTypeChanged,
        (React.useCallback(function(a1) -- Line: 23; upvalues: getInputGroup (upval), u9 (val)
            local v1 = getInputGroup(a1)

            if v1 ~= nil then
                u9(v1)
            end
        end))
    )

    React.useEffect(
        function() -- Line: 34; upvalues: u9 (val), getLastInputType (val)
            u9(getLastInputType())
        end,
        {}
    )

    return v1
end