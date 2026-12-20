-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatUIPrimitives.ChatUIPrimitives.universal.Autocomplete.useAutocompleteKeyboardNavigation
-- Decompile time: 1.73 ms

local ContextActionService = game:GetService("ContextActionService")
local UserInputService = game:GetService("UserInputService")
local Parent = (script:FindFirstAncestor("ChatUIPrimitives")).Parent
local React = require(Parent.React)

return function(a1, a2, a3)
    -- Line: 11
    -- upvalues: React (val), UserInputService (val), ContextActionService (val)
    -- types: a1: boolean, a2: function?
    local u11 = "AutocompleteSourcesSink_" .. tostring(
        (React.useRef({}))
    )
    local InputBegan = if a3 == nil then UserInputService.InputBegan else a3.InputBegan
    local v1 = {a2, InputBegan}

    React.useEffect(
        function() -- Line: 20; upvalues: a2 (val), InputBegan (val)
            if a2 == nil then
                return
            end

            local u5 = InputBegan:Connect(function(a1) -- Line: 24; upvalues: a2 (upval); types: a1: userdata
                a2(a1.KeyCode)
            end)

            return function() -- Line: 27; upvalues: u5 (val)
                u5:Disconnect()
            end
        end,
        v1
    )

    v1 = {a1, u11}
    React.useEffect(
        function() -- Line: 32; upvalues: a1 (val), ContextActionService (upval), u11 (val)
            if not a1 then
                return
            end

            local v1 = ContextActionService
            local v2 = u11
            local Up = Enum.KeyCode.Up
            local Down = Enum.KeyCode.Down
            local Escape = Enum.KeyCode.Escape

            v1:BindCoreAction(
                v2,
                function() -- Line: 36
                    return Enum.ContextActionResult.Sink
                end,
                false,
                Up,
                Down,
                Escape
            )

            return function() -- Line: 39; upvalues: ContextActionService (upval), u11 (upval)
                ContextActionService:UnbindCoreAction(u11)
            end
        end,
        v1
    )
end