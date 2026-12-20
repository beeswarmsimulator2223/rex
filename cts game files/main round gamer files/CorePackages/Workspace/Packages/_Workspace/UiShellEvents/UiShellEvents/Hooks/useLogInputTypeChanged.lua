-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.UiShellEvents.UiShellEvents.Hooks.useLogInputTypeChanged
-- Decompile time: 6.55 ms

local UiShellEvents = script:FindFirstAncestor("UiShellEvents")
local UserInputService = game:GetService("UserInputService")
local Parent = UiShellEvents.Parent
local React = require(Parent.React)
local logInputTypeChanged = require(UiShellEvents.Analytics.logInputTypeChanged)
local useInputType = require(Parent.RoactUtils).Hooks.useInputType
local useIsTvRemoteDevice = require(Parent.RoactUtils).Hooks.useIsTvRemoteDevice
local u33 = game:DefineFastFlag("LogInputTypeChangedTvRemote1", false)

local function getConnectedGamepadTypes(a1) -- Line: 11; upvalues: UserInputService (val)
    local Return

    if a1 == nil then
        return nil
    end

    local v1 = {}

    for i, j in a1 do
        Return = Enum.KeyCode.Return

        if UserInputService:GamepadSupports(j, Return) then
            table.insert(v1, "tv_remote")
        else
            table.insert(v1, "full_gamepad")
        end
    end

    return v1
end

local function anyFullGamepadConnected(a1) -- Line: 27; upvalues: UserInputService (val)
    local Return

    if a1 == nil then
        return nil
    end

    for i, j in a1 do
        Return = Enum.KeyCode.Return

        if not UserInputService:GamepadSupports(j, Return) then
            return true
        end
    end

    return false
end

return function(a1, a2)
    -- Line: 40
    -- upvalues: useInputType (val), u33 (val), useIsTvRemoteDevice (val), UserInputService (val)
    -- upvalues: anyFullGamepadConnected (val), getConnectedGamepadTypes (val), React (val), logInputTypeChanged (val)
    -- types: a2: string?
    local u3 = useInputType()
    local u7 = if not u33 then nil else useIsTvRemoteDevice()
    local ConnectedGamepads = if not u33 then nil else UserInputService:GetConnectedGamepads()
    local u19 = if not u33 then nil else anyFullGamepadConnected(ConnectedGamepads)
    local v1 = if not u33 then nil else getConnectedGamepadTypes(ConnectedGamepads)
    local u31 = if not v1 then nil else table.concat(v1, ",")
    local v2 = {u3, u31}

    React.useEffect(
        function()
            -- Line: 57
            -- upvalues: UserInputService (upval), logInputTypeChanged (upval), a1 (val), u3 (val), u19 (val), u31 (val)
            -- upvalues: u7 (val), a2 (val)
            local GamepadConnected = UserInputService:GetGamepadConnected(Enum.UserInputType.Gamepad1)
            logInputTypeChanged(
                a1,
                "inputTypeChanged",
                {
                    inputType = u3,
                    gamepadConnected = GamepadConnected,
                    anyFullGamepadConnected = u19,
                    connectedGamepads = u31,
                    isTvRemote = u7,
                    playSessionId = a2,
                }
            )
        end,
        v2
    )
end