-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.App.Hooks.usePreventExperienceControls
-- Decompile time: 2.33 ms

local ContextActionService = game:GetService("ContextActionService")
local Parent = (script:FindFirstAncestor("AppChat")).Parent
local useEffect = (require(Parent.React)).useEffect
local u15 = {
    Enum.PlayerActions.CharacterForward,
    Enum.PlayerActions.CharacterBackward,
    Enum.PlayerActions.CharacterLeft,
    Enum.PlayerActions.CharacterRight,
    Enum.PlayerActions.CharacterJump,
    Enum.KeyCode.LeftShift,
    Enum.KeyCode.RightShift,
    Enum.KeyCode.Tab,
    Enum.UserInputType.Gamepad1,
    Enum.UserInputType.Gamepad2,
    Enum.UserInputType.Gamepad3,
    Enum.UserInputType.Gamepad4,
    Enum.UserInputType.Touch,
    Enum.UserInputType.Keyboard,
    Enum.UserInputType.MouseButton1,
    Enum.UserInputType.MouseButton2,
}

return function(a1)
    -- Line: 31
    -- upvalues: useEffect (val), ContextActionService (val), u15 (val)
    -- types: a1: boolean
    local v1 = {a1}
    useEffect(
        function() -- Line: 32; upvalues: a1 (val), ContextActionService (upval), u15 (upval)
            if a1 then
                local v1 = ContextActionService
                local Value = Enum.ContextActionPriority.Low.Value
                local v2 = u15
                local v3 = unpack(v2)

                v1:BindCoreActionAtPriority(
                    "AppChatDisableGameControls",
                    function(a1, a2, a3) -- Line: 34; types: a3: userdata
                        if a3.KeyCode == Enum.KeyCode.Escape then
                            return Enum.ContextActionResult.Pass
                        end

                        return Enum.ContextActionResult.Sink
                    end,
                    false,
                    Value,
                    v3
                )
            end

            return function() -- Line: 43; upvalues: a1 (upval), ContextActionService (upval)
                if a1 then
                    ContextActionService:UnbindCoreAction("AppChatDisableGameControls")
                end
            end
        end,
        v1
    )
end