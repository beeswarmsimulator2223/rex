-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CoreScriptsPlayerFeedback.CoreScriptsPlayerFeedback.PlayerFeedbackApp
-- Decompile time: 2.97 ms

local CoreScriptsPlayerFeedback = script:FindFirstAncestor("CoreScriptsPlayerFeedback")
local Parent = CoreScriptsPlayerFeedback.Parent
local React = require(Parent.React)
local ReactRoblox = require(Parent.ReactRoblox)
local LocalizationProvider = require(Parent.Localization).LocalizationProvider
local Localization = require(Parent.InExperienceLocales).Localization
local PlayerFeedbackPrompts = require(CoreScriptsPlayerFeedback.Components.PlayerFeedbackPrompts)
local GetFFlagEnablePlayerSupportPrompt = require(CoreScriptsPlayerFeedback.Flags.GetFFlagEnablePlayerSupportPrompt)
local CoreGui = game:GetService("CoreGui")
local RobloxGui = CoreGui:FindFirstChild("RobloxGui")

if not RobloxGui then
    RobloxGui = CoreGui:WaitForChild("RobloxGui")
end

local u43 = GetFFlagEnablePlayerSupportPrompt()
local success, err = pcall(function() -- Line: 21; upvalues: RobloxGui (val)
    if RobloxGui then
        return require(RobloxGui.Modules.Common.renderWithCoreScriptsStyleProvider)
    end

    return nil
end)
local u51 = if not success then
    function(a1) -- Line: 31
        return a1.App
    end
else
    if not err then
        function(a1) -- Line: 31
            return a1.App
        end
    else
        err

return function(a1)
    -- Line: 37
    -- upvalues: u51 (ref), u43 (val), ReactRoblox (val), React (val), LocalizationProvider (val), Localization (val)
    -- upvalues: PlayerFeedbackPrompts (val)
    local ScreenGui = Instance.new("ScreenGui")
    ScreenGui.IgnoreGuiInset = not u43
    ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    ScreenGui.AutoLocalize = false
    ScreenGui.DisplayOrder = -1
    local u17 = ReactRoblox.createRoot(ScreenGui)
    local v1 = {
        App = React.createElement(
            LocalizationProvider,
            {
                localization = Localization.new((game:GetService("LocalizationService")).RobloxLocaleId),
            },
            {
                PlayerFeedbackPrompts = React.createElement(
                    PlayerFeedbackPrompts,
                    {enableInputDelayed = true}
                ),
            }
        ),
    }

    u17:render(((a1 or u51)(v1)))

    return {
        instance = ScreenGui,
        unmount = function() -- Line: 67; upvalues: u17 (val)
            u17:unmount()
        end,
    }
end