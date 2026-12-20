-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameMenu.Components.Pages.Dialog.LeaveToAppPrompt
-- Decompile time: 3.00 ms

local RunService = game:GetService("RunService")
local CorePackages = game:GetService("CorePackages")
local LinkingProtocol_2 = require(CorePackages.Workspace.Packages.LinkingProtocol)
local DeepLinkSource = LinkingProtocol_2.Enums.DeepLinkSource
local LinkingProtocol = LinkingProtocol_2.LinkingProtocol
local InGameMenuDependencies = require(CorePackages.Packages.InGameMenuDependencies)
local Roact = InGameMenuDependencies.Roact
local RoactRodux = InGameMenuDependencies.RoactRodux
local t = InGameMenuDependencies.t
local LeavePrompt = require(script.Parent.LeavePrompt)
local Parent = script.Parent.Parent.Parent.Parent
local withLocalization = require(Parent.Localization.withLocalization)
local CloseMenu = require(Parent.Thunks.CloseMenu)
local SendAnalytics = require(Parent.Utility.SendAnalytics)
local Constants = require(Parent.Resources.Constants)
local v1 = Roact.PureComponent:extend("LeaveToAppPrompt")
v1.validateProps = t.strictInterface({
    closeMenu = t.callback,
    canGamepadCaptureFocus = t.optional(t.boolean),
    canKeyboardCaptureFocus = t.optional(t.boolean),
    onConfirm = t.optional(t.callback),
    linkingProtocol = t.table,
})
v1.defaultProps = {linkingProtocol = LinkingProtocol.default}

function v1.init(a1)
    -- Line: 37
    -- upvalues: SendAnalytics (val), Constants (val), DeepLinkSource (val), RunService (val)
    function a1.goToHomePage()
        -- Line: 38
        -- upvalues: SendAnalytics (upval), Constants (upval), a1 (val), DeepLinkSource (upval), RunService (upval)
        SendAnalytics(
            Constants.AnalyticsLeaveToHomeName,
            Constants.AnalyticsLeaveToHomeName,
            {confirmed = Constants.AnalyticsLeaveToHomeName}
        )

        if not a1.props.linkingProtocol:isInternalDlicEnabled() then
            RunService.Heartbeat:Wait()
            a1.props.linkingProtocol:detectURL("roblox://navigation/home")
        else
            local v1 = a1.props.linkingProtocol:createInternalDlic("roblox://navigation/home", DeepLinkSource.LuaInternal)
            RunService.Heartbeat:Wait()
            a1.props.linkingProtocol:detectDeeplinkIntent(v1)
        end

        game:Shutdown()
    end
end

function v1.render(a1) -- Line: 67; upvalues: withLocalization (val), Roact (val), LeavePrompt (val)
    return withLocalization({
        titleText = "CoreScripts.InGameMenu.Prompt.LeaveGameTitle",
        bodyText = "CoreScripts.InGameMenu.Prompt.LeaveGameBodyText",
        confirmText = "CoreScripts.InGameMenu.Prompt.BackToHome",
        cancelText = "CoreScripts.InGameMenu.Prompt.ResumeGame",
    })(function(a1_2) -- Line: 73; upvalues: Roact (upval), LeavePrompt (upval), a1 (val)
        local createElement = Roact.createElement
        local v1 = LeavePrompt
        local v2 = {
            titleText = a1_2.titleText,
            bodyText = a1_2.bodyText,
            confirmText = a1_2.confirmText,
            cancelText = a1_2.cancelText,
        }
        local onConfirm = a1.props.onConfirm or a1.goToHomePage
        v2.onConfirm = onConfirm
        v2.onCancel = a1.props.closeMenu
        v2.canGamepadCaptureFocus = a1.props.canGamepadCaptureFocus
        v2.canKeyboardCaptureFocus = a1.props.canKeyboardCaptureFocus

        return createElement(v1, v2)
    end)
end

return RoactRodux.UNSTABLE_connect2(
    function(a1, a2) -- Line: 87; upvalues: Constants (val)
        local v1 = false

        if a1.menuPage == Constants.LeaveToAppPromptPageKey then
            v1 = false

            if a1.displayOptions.inputType == Constants.InputType.Gamepad then
                v1 = not a1.respawn.dialogOpen and a1.currentZone == 1
            end
        end

        local v2 = false

        if a1.menuPage == Constants.LeaveToAppPromptPageKey then
            v2 = false

            if a1.displayOptions.inputType == Constants.InputType.MouseAndKeyboard then
                v2 = not a1.respawn.dialogOpen
            end
        end

        return {canGamepadCaptureFocus = v1, canKeyboardCaptureFocus = v2}
    end,
    function(a1) -- Line: 101; upvalues: CloseMenu (val)
        return {
            closeMenu = function() -- Line: 103; upvalues: a1 (val), CloseMenu (upval)
                a1(CloseMenu)
            end,
        }
    end
)(v1)