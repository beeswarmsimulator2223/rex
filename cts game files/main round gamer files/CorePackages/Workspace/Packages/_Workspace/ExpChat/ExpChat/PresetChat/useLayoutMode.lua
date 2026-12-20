-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.PresetChat.useLayoutMode
-- Decompile time: 2.86 ms

local UserInputService = game:GetService("UserInputService")
local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local SignalsReact = require(Parent.SignalsReact)
local GetPresetChatStore = require(ExpChat.Stores.GetPresetChatStore)
local Constants = require(script.Parent.Constants)
local FFlagExpChatPresetChatGamepadEnabled = require(ExpChat.Flags.FFlagExpChatPresetChatGamepadEnabled)
local FFlagLuaSupportMicroGamepadPreferredInput = (require(Parent.SharedFlags)).FFlagLuaSupportMicroGamepadPreferredInput

local function isTouchDevice() -- Line: 15; upvalues: UserInputService (val)
    return UserInputService.TouchEnabled and not UserInputService.MouseEnabled
end

return function()
    -- Line: 19
    -- upvalues: GetPresetChatStore (val), SignalsReact (val), Constants (val)
    -- upvalues: FFlagExpChatPresetChatGamepadEnabled (val), UserInputService (val)
    -- upvalues: FFlagLuaSupportMicroGamepadPreferredInput (val)
    local v1 = SignalsReact.useSignalState((GetPresetChatStore(false)).getLayoutModeOverride)

    if v1 ~= Constants.LayoutMode.Tray and v1 ~= Constants.LayoutMode.FlyOut then
        local TouchEnabled

        if not FFlagExpChatPresetChatGamepadEnabled then
            TouchEnabled = UserInputService.TouchEnabled and not UserInputService.MouseEnabled

            if TouchEnabled then
                return Constants.LayoutMode.Tray
            end

            return Constants.LayoutMode.FlyOut
        end

        if UserInputService.PreferredInput == Enum.PreferredInput.Gamepad then
            return Constants.LayoutMode.FlyOut
        end

        if FFlagLuaSupportMicroGamepadPreferredInput
            and UserInputService.PreferredInput == Enum.PreferredInput.MicroGamepad then
            return Constants.LayoutMode.FlyOut
        end

        TouchEnabled = UserInputService.TouchEnabled and not UserInputService.MouseEnabled

        if TouchEnabled then
            return Constants.LayoutMode.Tray
        end

        return Constants.LayoutMode.FlyOut
    end

    return v1
end