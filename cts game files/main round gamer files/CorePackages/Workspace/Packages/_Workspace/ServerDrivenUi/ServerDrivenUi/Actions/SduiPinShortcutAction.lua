-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ServerDrivenUi.ServerDrivenUi.Actions.SduiPinShortcutAction
-- Decompile time: 16.60 ms

local IXPService = game:GetService("IXPService")
local Parent = script:FindFirstAncestor("ServerDrivenUi").Parent
local SduiCoreSystem = require(Parent.SduiCoreSystem)
local SduiActionType = SduiCoreSystem.SduiActionType
local SduiErrorType = SduiCoreSystem.SduiErrors.SduiErrorType
local FFlagPinShortcutEnableOnCompleteCallback = require(Parent.SharedFlags).FFlagPinShortcutEnableOnCompleteCallback
local FFlagEdpPinnedShortcutsLogExposure = require(Parent.SharedFlags).FFlagEdpPinnedShortcutsLogExposure
local FStringEdpPinnedShortcutsIxpLayer = require(Parent.SharedFlags).FStringEdpPinnedShortcutsIxpLayer
local pinExperienceAndNotify = (require(Parent.PinShortcut)).pinExperienceAndNotify
local PinExperienceShortcut = SduiActionType.PinExperienceShortcut

local function isPinShortcutServiceEnabled() -- Line: 23
    return game:GetEngineFeature("PinShortcutServiceEnabled")
end

return function(a1, a2, a3, a4)
    -- Line: 27
    -- upvalues: SduiErrorType (val), PinExperienceShortcut (val), FFlagEdpPinnedShortcutsLogExposure (val)
    -- upvalues: IXPService (val), FStringEdpPinnedShortcutsIxpLayer (val)
    -- upvalues: FFlagPinShortcutEnableOnCompleteCallback (val), pinExperienceAndNotify (val)
    -- types: a4: userdata?
    local actionParams

    if (if not a1 then nil else a1.actionParams) == nil then
        a3.dependencies.logger.reportError(
            SduiErrorType.InvalidActionParams,
            {message = "Missing actionParams", name = PinExperienceShortcut},
            a3.appPage
        )
        return
    end

    local u19 = tonumber(actionParams.placeId)

    if u19 == nil then
        a3.dependencies.logger.reportError(
            SduiErrorType.InvalidActionParams,
            {message = "Missing placeId", propName = "placeId", name = PinExperienceShortcut},
            a3.appPage
        )
        return
    end

    local u32 = tonumber(actionParams.universeId) or 0
    local u34 = actionParams.gameName or ""

    if not game:GetEngineFeature("PinShortcutServiceEnabled") then
        return
    end

    if FFlagEdpPinnedShortcutsLogExposure and game:GetEngineFeature("EnableLogFlagLinkedUserLayerExposure") then
        pcall(function() -- Line: 60; upvalues: IXPService (upval), FStringEdpPinnedShortcutsIxpLayer (upval)
            IXPService:LogFlagLinkedUserLayerExposure(FStringEdpPinnedShortcutsIxpLayer)
        end)
    end

    task.spawn(function()
        -- Line: 70
        -- upvalues: FFlagPinShortcutEnableOnCompleteCallback (upval), pinExperienceAndNotify (upval), u19 (val)
        -- upvalues: u32 (val), u34 (val), a3 (val), SduiErrorType (upval), PinExperienceShortcut (upval)
        if FFlagPinShortcutEnableOnCompleteCallback then
            local success, err_2 = pcall(function()
                -- Line: 72
                -- upvalues: pinExperienceAndNotify (upval), u19 (upval), u32 (upval), u34 (upval), a3 (upval)
                pinExperienceAndNotify(u19, u32, u34, a3.dependencies.dispatch)
            end)

            if success then
                return
            end

            a3.dependencies.logger.reportError(
                SduiErrorType.FailedToExecuteAction,
                {name = PinExperienceShortcut, message = tostring(err_2)},
                a3.appPage
            )

            return
        end

        local success_2, err = pcall(game.GetService, game, "PinShortcutService")

        if success_2 and err ~= nil then
            local success_3, err_3 = pcall(function()
                -- Line: 90
                -- upvalues: err (val), u19 (upval), u32 (upval), u34 (upval)
                err:PinExperience(u19, u32, u34)
            end)

            if not success_3 then
                a3.dependencies.logger.reportError(
                    SduiErrorType.FailedToExecuteAction,
                    {name = PinExperienceShortcut, message = tostring(err_3)},
                    a3.appPage
                )
            end

            return
        end

        a3.dependencies.logger.reportError(
            SduiErrorType.FailedToExecuteAction,
            {message = "PinShortcutService unavailable", name = PinExperienceShortcut},
            a3.appPage
        )
    end)
end