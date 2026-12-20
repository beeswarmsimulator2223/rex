-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.InlineRichText.InlineRichText.Linker.Behaviors.useShowErrorToast
-- Decompile time: 1.36 ms

local InlineRichText = script:FindFirstAncestor("InlineRichText")
local Parent = InlineRichText.Parent
local NotificationModalsManager = require(Parent.NotificationModalsManager)
local React = require(Parent.React)
local useLocalization = require(Parent.Localization).Hooks.useLocalization

require(InlineRichText.Types)

return function(a1)
    -- Line: 14
    -- upvalues: useLocalization (val), React (val), NotificationModalsManager (val)
    -- types: a1: table
    local v1 = useLocalization({errorToastText = "CommonUI.Messages.Response.SomethingWentWrong"})
    local errorToastTextOverride = if not a1.errorToastTextOverride then
        v1.errorToastText
    else
        if a1.errorToastTextOverride == "" then v1.errorToastText else a1.errorToastTextOverride

    return React.useCallback(
        function() -- Line: 22; upvalues: NotificationModalsManager (upval), errorToastTextOverride (val)
            NotificationModalsManager.SetUIBloxToast({
                toastTitle = errorToastTextOverride,
                sequenceNumber = DateTime.now().UnixTimestamp,
            })
        end,
        {errorToastTextOverride}
    )
end