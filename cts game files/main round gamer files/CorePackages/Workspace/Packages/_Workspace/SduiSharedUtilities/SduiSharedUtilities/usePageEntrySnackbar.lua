-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiSharedUtilities.SduiSharedUtilities.usePageEntrySnackbar
-- Decompile time: 2.04 ms

local SduiSharedUtilities = script:FindFirstAncestor("SduiSharedUtilities")
local Parent = SduiSharedUtilities.Parent
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)
local getSduiPageEntrySnackbarStore = require(SduiSharedUtilities.getSduiPageEntrySnackbarStore)

return function(a1)
    -- Line: 15
    -- upvalues: getSduiPageEntrySnackbarStore (val), SignalsReact (val), React (val)
    -- types: a1: string
    local u9 = SignalsReact.useSignalState((getSduiPageEntrySnackbarStore().getSignal(a1)))
    local v1 = {a1}
    local v2 = React.useCallback(
        function() -- Line: 20; upvalues: a1 (val), getSduiPageEntrySnackbarStore (upval)
            if a1 then
                getSduiPageEntrySnackbarStore().hide(a1)
            end
        end,
        v1
    )
    local v3 = {u9}

    React.useEffect(
        function() -- Line: 27; upvalues: u9 (val), a1 (val), getSduiPageEntrySnackbarStore (upval)
            if u9 == nil then
                return
            end

            local u7 = task.delay(
                u9.durationSeconds or 4,
                function() -- Line: 33; upvalues: a1 (upval), getSduiPageEntrySnackbarStore (upval)
                    if a1 then
                        getSduiPageEntrySnackbarStore().hide(a1)
                    end
                end
            )

            return function() -- Line: 39; upvalues: u7 (val)
                task.cancel(u7)
            end
        end,
        v3
    )

    return {snackbarConfig = u9, dismissSnackbar = v2, onDismiss = v2}
end