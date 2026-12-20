-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.VersionHistory.RestoreVersionDialog
-- Decompile time: 9.11 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local SharedFlags = require(Parent.SharedFlags)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local LocalizationStrings = require(BuildExperience.LocalizationStrings)
local FFlagBuildExperienceUpdateVerbiage = require(BuildExperience.Flags.FFlagBuildExperienceUpdateVerbiage)
local Dialog = Foundation.Dialog
local DialogSize = Foundation.Enums.DialogSize
local ButtonVariant = Foundation.Enums.ButtonVariant
local FFlagEnableTeamTestLua = SharedFlags.FFlagEnableTeamTestLua

return function(a1)
    -- Line: 28
    -- upvalues: useLocalization (val), LocalizationStrings (val), React (val), FFlagBuildExperienceUpdateVerbiage (val)
    -- upvalues: FFlagEnableTeamTestLua (val), ButtonVariant (val), Dialog (val), DialogSize (val)
    -- types: a1: table
    local v1 = useLocalization({
        cancel = LocalizationStrings.VERSION_HISTORY_CANCEL,
        continue = LocalizationStrings.VERSION_HISTORY_CONTINUE,
        revert = LocalizationStrings.CHAT_REVERT_CONFIRMATION_ACTION,
        restore = LocalizationStrings.VERSION_HISTORY_RESTORE,
    })
    local cancel = v1.cancel
    local u13 = v1.continue
    local revert = v1.revert
    local restore = v1.restore
    local useCallback = React.useCallback
    local v2 = {a1.isLoading, a1.onRestore}
    local u22 = useCallback(
        function() -- Line: 39; upvalues: a1 (val)
            if a1.isLoading then
                return
            end

            a1.onRestore()
        end,
        v2
    )
    local useCallback_2 = React.useCallback
    local v3 = {a1.isLoading, a1.onCancel}
    local u29 = useCallback_2(
        function() -- Line: 45; upvalues: a1 (val)
            if a1.isLoading then
                return
            end

            a1.onCancel()
        end,
        v3
    )
    local useMemo = React.useMemo
    local v4 = {cancel, u22, u29, a1.isLoading, u13, restore, revert}
    v2 = useMemo(
        function()
            -- Line: 52
            -- upvalues: FFlagBuildExperienceUpdateVerbiage (upval), u13 (val), FFlagEnableTeamTestLua (upval)
            -- upvalues: revert (val), restore (val), ButtonVariant (upval), a1 (val), u22 (val), cancel (val)
            -- upvalues: u29 (val)
            return {
                LayoutOrder = 3,
                actions = {
                    {
                        text = if not FFlagBuildExperienceUpdateVerbiage then
                            if not FFlagEnableTeamTestLua then restore else revert
                        else
                            u13,
                        variant = ButtonVariant.Emphasis,
                        isDisabled = a1.isLoading,
                        isLoading = a1.isLoading,
                        onActivated = u22,
                    },
                    {
                        text = cancel,
                        variant = ButtonVariant.Standard,
                        isDisabled = a1.isLoading,
                        onActivated = u29,
                    },
                },
            }
        end,
        v4
    )

    if a1.isOpen == false then
        return nil
    end

    return React.createElement(
        Dialog.Root,
        {
            disablePortal = false,
            hasBackdrop = true,
            testId = "restore-version-dialog",
            size = DialogSize.Small,
        },
        {
            Title = React.createElement(
                Dialog.Title,
                {LayoutOrder = 1, text = a1.title}
            ),
            Content = React.createElement(
                Dialog.Content,
                {LayoutOrder = 2},
                {
                    Description = React.createElement(
                        Dialog.Text,
                        {Text = a1.description}
                    ),
                }
            ),
            Actions = React.createElement(Dialog.Actions, v2),
        }
    )
end