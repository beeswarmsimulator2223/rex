-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Chrome.ChromeShared.Utility.FocusSelectExpChat
-- Decompile time: 1.12 ms

local CorePackages = game:GetService("CorePackages")
local RobloxGui = game:GetService("CoreGui"):WaitForChild("RobloxGui")
local UserInputService = game:GetService("UserInputService")
local FocusUtils = (require(CorePackages.Workspace.Packages.Chrome)).FocusUtils
local InputType = require(CorePackages.Workspace.Packages.InputType)
local getInputGroup = InputType.getInputGroup
local u39 = require(CorePackages.Workspace.Packages.ExpChat).Stores.GetFocusNavigationStore(false)
local ChatSelector = require(RobloxGui.Modules.ChatSelector)

local function isUsingGamepad() -- Line: 18; upvalues: getInputGroup (val), UserInputService (val), InputType (val)
    return (getInputGroup(UserInputService:GetLastInputType()))
        == InputType.InputTypeConstants.Gamepad
end

return function(a1)
    -- Line: 23
    -- upvalues: ChatSelector (val), getInputGroup (val), UserInputService (val), InputType (val), FocusUtils (val)
    -- upvalues: u39 (val)
    if ChatSelector:GetVisibility()
        and (getInputGroup(UserInputService:GetLastInputType())) == InputType.InputTypeConstants.Gamepad then
        FocusUtils.FocusOffChrome(function() -- Line: 25; upvalues: u39 (upval)
            u39.focusChatInputBar()
        end)
    end
end