-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameMenu.Components.Pages.Dialog.LeaveGamePrompt
-- Decompile time: 3.17 ms

local RunService = game:GetService("RunService")
local CorePackages = game:GetService("CorePackages")
local RobloxGui = (game:GetService("CoreGui")):WaitForChild("RobloxGui")
local InGameMenuDependencies = require(CorePackages.Packages.InGameMenuDependencies)
local Roact = InGameMenuDependencies.Roact
local RoactRodux = InGameMenuDependencies.RoactRodux
local t = InGameMenuDependencies.t
local LeavePrompt = require(script.Parent.LeavePrompt)
local Parent = script.Parent.Parent.Parent.Parent
local withLocalization = require(Parent.Localization.withLocalization)
local Constants = require(Parent.Resources.Constants)
local CloseMenu = require(Parent.Thunks.CloseMenu)
local SendAnalytics = require(Parent.Utility.SendAnalytics)
local GetDefaultQualityLevel = require(CorePackages.Workspace.Packages.AppCommonLib).GetDefaultQualityLevel
local GetFFlagEnableVRFTUXExperience = require(RobloxGui.Modules.FTUX.Flags.GetFFlagEnableVRFTUXExperience)
local IsFTUXExperience = require(RobloxGui.Modules.FTUX.Utility.IsFTUXExperience)
local PlatformEnum = require(RobloxGui.Modules.FTUX.Enums.PlatformEnum)
local v1 = Roact.PureComponent:extend("LeaveGamePrompt")
v1.validateProps = t.strictInterface({
    closeMenu = t.callback,
    canGamepadCaptureFocus = t.optional(t.boolean),
    canKeyboardCaptureFocus = t.optional(t.boolean),
    onConfirm = t.optional(t.callback),
})

function v1.init(a1)
    -- Line: 35
    -- upvalues: SendAnalytics (val), Constants (val), RunService (val), GetDefaultQualityLevel (val)
    function a1.leaveGameConfirm()
        -- Line: 36
        -- upvalues: SendAnalytics (upval), Constants (upval), RunService (upval), GetDefaultQualityLevel (upval)
        SendAnalytics(
            Constants.AnalyticsInGameMenuName,
            Constants.AnalyticsLeaveGameName,
            {confirmed = Constants.AnalyticsConfirmedName}
        )

        RunService.Heartbeat:Wait()
        game:Shutdown()

        settings().Rendering.QualityLevel = GetDefaultQualityLevel()
    end
end

function v1.render(a1)
    -- Line: 48
    -- upvalues: withLocalization (val), GetFFlagEnableVRFTUXExperience (val), IsFTUXExperience (val)
    -- upvalues: PlatformEnum (val), Roact (val), LeavePrompt (val)
    return withLocalization({
        titleText = "CoreScripts.InGameMenu.Prompt.LeaveGameTitle",
        confirmText = "CoreScripts.InGameMenu.Prompt.LeaveGame",
        cancelText = "CoreScripts.InGameMenu.Prompt.ResumeGame",
        bodyText = if not GetFFlagEnableVRFTUXExperience() then
            "CoreScripts.InGameMenu.Prompt.LeaveGameBodyText"
        else
            if not IsFTUXExperience(PlatformEnum.QuestVR) then
                "CoreScripts.InGameMenu.Prompt.LeaveGameBodyText"
            else
                "CoreScripts.InGameMenu.Prompt.VRFTUXLeaveGameBodyText",
    })(function(a1_2) -- Line: 56; upvalues: Roact (upval), LeavePrompt (upval), a1 (val)
        local createElement = Roact.createElement
        local v1 = LeavePrompt
        local v2 = {
            titleText = a1_2.titleText,
            bodyText = a1_2.bodyText,
            confirmText = a1_2.confirmText,
            cancelText = a1_2.cancelText,
        }
        local onConfirm = a1.props.onConfirm or a1.leaveGameConfirm
        v2.onConfirm = onConfirm
        v2.onCancel = a1.props.closeMenu
        v2.canGamepadCaptureFocus = a1.props.canGamepadCaptureFocus
        v2.canKeyboardCaptureFocus = a1.props.canKeyboardCaptureFocus

        return createElement(v1, v2)
    end)
end

return RoactRodux.UNSTABLE_connect2(
    function(a1, a2) -- Line: 70; upvalues: Constants (val)
        local v1 = false

        if a1.menuPage == Constants.LeaveGamePromptPageKey then
            v1 = false

            if a1.displayOptions.inputType == Constants.InputType.Gamepad then
                v1 = not a1.respawn.dialogOpen and a1.currentZone == 1
            end
        end

        local v2 = false

        if a1.menuPage == Constants.LeaveGamePromptPageKey then
            v2 = false

            if a1.displayOptions.inputType == Constants.InputType.MouseAndKeyboard then
                v2 = not a1.respawn.dialogOpen
            end
        end

        return {canGamepadCaptureFocus = v1, canKeyboardCaptureFocus = v2}
    end,
    function(a1) -- Line: 84; upvalues: CloseMenu (val), SendAnalytics (val), Constants (val)
        return {
            closeMenu = function() -- Line: 86; upvalues: a1 (val), CloseMenu (upval), SendAnalytics (upval), Constants (upval)
                a1(CloseMenu)

                SendAnalytics(
                    Constants.AnalyticsInGameMenuName,
                    Constants.AnalyticsLeaveGameName,
                    {confirmed = Constants.AnalyticsCancelledName}
                )
            end,
        }
    end
)(v1)