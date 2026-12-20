-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.GameConfigurations.ArchiveGameDialog
-- Decompile time: 4.20 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local LocalizationStrings = require(BuildExperience.LocalizationStrings)
local Dialog = Foundation.Dialog
local DialogSize = Foundation.Enums.DialogSize
local ButtonVariant = Foundation.Enums.ButtonVariant

return function(a1)
    -- Line: 27
    -- upvalues: useLocalization (val), LocalizationStrings (val), React (val), ButtonVariant (val), Dialog (val)
    -- upvalues: DialogSize (val)
    -- types: a1: table
    local u11 = useLocalization({
        archiveGame = LocalizationStrings.ARCHIVE_GAME_ARCHIVE,
        cancel = LocalizationStrings.ARCHIVE_GAME_CANCEL,
        description = LocalizationStrings.ARCHIVE_GAME_DESCRIPTION,
        title = LocalizationStrings.ARCHIVE_GAME_TITLE,
    })
    local v1 = a1.testId or "archive-game-dialog"
    local useCallback = React.useCallback
    local v2 = {a1.onArchive}
    local u19 = useCallback(
        function() -- Line: 35; upvalues: a1 (val)
            a1.onArchive()
        end,
        v2
    )
    local useCallback_2 = React.useCallback
    local v3 = {a1.onCancel}
    local u25 = useCallback_2(
        function() -- Line: 38; upvalues: a1 (val)
            a1.onCancel()
        end,
        v3
    )
    local v4 = {u19, u25}
    v2 = React.useMemo(
        function() -- Line: 42; upvalues: u11 (val), ButtonVariant (upval), u19 (val), u25 (val)
            return {
                LayoutOrder = 3,
                actions = {
                    {
                        text = u11.archiveGame,
                        variant = ButtonVariant.Standard,
                        onActivated = u19,
                    },
                    {
                        text = u11.cancel,
                        variant = ButtonVariant.Standard,
                        onActivated = u25,
                    },
                },
            }
        end,
        v4
    )

    if a1.isOpen == false then
        return nil
    end

    local createElement = React.createElement
    local Root = Dialog.Root
    local v5 = {
        disablePortal = a1.disablePortal == true,
        hasBackdrop = if a1.hasBackdrop ~= nil then a1.hasBackdrop else true,
        size = DialogSize.Small,
        testId = v1,
    }
    local v6 = {}
    local createElement_2 = React.createElement
    local Title = Dialog.Title
    local v7 = {LayoutOrder = 1}
    local title = a1.title or u11.title
    v7.text = title
    v6.Title = createElement_2(Title, v7)
    local createElement_3 = React.createElement
    local Content = Dialog.Content
    local v8 = {}
    local createElement_4 = React.createElement
    local Text = Dialog.Text
    local v9 = {}
    local description = a1.description or u11.description
    v9.Text = description
    v8.Description = createElement_4(Text, v9)
    v6.Content = createElement_3(
        Content,
        {LayoutOrder = 2},
        v8
    )
    v6.Actions = React.createElement(Dialog.Actions, v2)

    return createElement(Root, v5, v6)
end