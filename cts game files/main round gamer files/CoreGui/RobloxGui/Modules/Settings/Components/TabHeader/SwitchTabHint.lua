-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Settings.Components.TabHeader.SwitchTabHint
-- Decompile time: 5.39 ms

local CorePackages = game:GetService("CorePackages")
local UserInputService = game:GetService("UserInputService")
local React = require(CorePackages.Packages.React)
local ReactUtils = require(CorePackages.Packages.ReactUtils)
local Foundation = require(CorePackages.Packages.Foundation)
local HelpPage = require(CorePackages.Workspace.Packages.HelpPage)
local useEventConnection = ReactUtils.useEventConnection
local Icon = Foundation.Icon
local useTokens = Foundation.Hooks.useTokens
local HELP_PAGE = HelpPage.Constants.HELP_PAGE
local SharedFlags = require(CorePackages.Workspace.Packages.SharedFlags)
local FFlagGamepadIconSupportCheck = SharedFlags.FFlagGamepadIconSupportCheck
local FFlagLuaSupportMicroGamepadPreferredInput = SharedFlags.FFlagLuaSupportMicroGamepadPreferredInput

local function getSupportsButton(a1) -- Line: 23; upvalues: FFlagGamepadIconSupportCheck (val), UserInputService (val)
    if not FFlagGamepadIconSupportCheck then
        return true
    end

    return UserInputService:GamepadSupports(UserInputService:GetLastInputType(), a1)
end

local function isPreferredInputTypeGamepad()
    -- Line: 30
    -- upvalues: UserInputService (val), FFlagLuaSupportMicroGamepadPreferredInput (val)
    local v1 = true

    if UserInputService.PreferredInput ~= Enum.PreferredInput.Gamepad then
        v1 = FFlagLuaSupportMicroGamepadPreferredInput
            and UserInputService.PreferredInput == Enum.PreferredInput.MicroGamepad
    end

    return v1
end

local function isPlayStationGamepad() -- Line: 38; upvalues: UserInputService (val)
    return UserInputService:GetStringForKeyCode(Enum.KeyCode.ButtonA) == "ButtonCross"
end

return React.memo(
    React.forwardRef(function(a1, a2)
        -- Line: 43
        -- upvalues: useTokens (val), React (val), getSupportsButton (val), UserInputService (val)
        -- upvalues: FFlagLuaSupportMicroGamepadPreferredInput (val), useEventConnection (val)
        -- upvalues: FFlagGamepadIconSupportCheck (val), HELP_PAGE (val), Icon (val)
        -- types: a1: table
        local v1 = useTokens()
        local v2, u10 = React.useState(getSupportsButton(a1.keycode))
        local u22, u23 = React.useState(UserInputService:GetStringForKeyCode(Enum.KeyCode.ButtonA) == "ButtonCross")
        local useBinding = React.useBinding
        local v3 = true

        if UserInputService.PreferredInput ~= Enum.PreferredInput.Gamepad then
            v3 = FFlagLuaSupportMicroGamepadPreferredInput
                and UserInputService.PreferredInput == Enum.PreferredInput.MicroGamepad
        end

        local v4, u39 = useBinding(v3)
        useEventConnection(
            UserInputService:GetPropertyChangedSignal("PreferredInput"),
            function()
                -- Line: 48
                -- upvalues: u39 (val), UserInputService (upval), FFlagLuaSupportMicroGamepadPreferredInput (upval)
                -- upvalues: u23 (val)
                local v1 = true

                if UserInputService.PreferredInput ~= Enum.PreferredInput.Gamepad then
                    v1 = FFlagLuaSupportMicroGamepadPreferredInput
                        and UserInputService.PreferredInput == Enum.PreferredInput.MicroGamepad
                end

                u39(v1)
                u23(UserInputService:GetStringForKeyCode(Enum.KeyCode.ButtonA) == "ButtonCross")
            end,
            {}
        )

        if FFlagGamepadIconSupportCheck then
            useEventConnection(
                UserInputService.LastInputTypeChanged,
                function() -- Line: 53; upvalues: u10 (val), getSupportsButton (upval), a1 (val)
                    u10(getSupportsButton(a1.keycode))
                end,
                {}
            )
        end

        local useMemo = React.useMemo
        local v5 = {a1.keycode, u22}
        local v6 = useMemo(
            function() -- Line: 58; upvalues: u22 (val), HELP_PAGE (upval), a1 (val)
                if u22 then
                    return HELP_PAGE.GAMEPAD_ICON_MAP_PLAYSTATION[a1.keycode]
                end

                return HELP_PAGE.GAMEPAD_ICON_MAP_XBOX[a1.keycode]
            end,
            v5
        )

        if v2 then
            return (React.createElement(
                Icon,
                {name = v6, size = v1.Size.Size_800, Visible = v4, ref = a2}
            ))
        end

        return nil
    end)
)