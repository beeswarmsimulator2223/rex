-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ShareSheet.ShareSheet.Components.UniversalShareSheet.useUniversalShareSheetViewModel
-- Decompile time: 1.72 ms

local ShareSheet = script:FindFirstAncestor("ShareSheet")
local Parent = ShareSheet.Parent
local SignalsReact = require(Parent.SignalsReact)

require(script.Parent.Parent.useShareSheetViewModel)

local GetUniversalShareSheetStore = require(ShareSheet.Stores.GetUniversalShareSheetStore)

return function() -- Line: 13; upvalues: GetUniversalShareSheetStore (val), SignalsReact (val)
    local v1 = GetUniversalShareSheetStore()
    local v2 = SignalsReact.useSignalState(v1.getRequest)

    if v2 == nil then
        return nil
    end

    return {
        isOpen = true,
        context = v2.context,
        formatSuccessSnackbarText = v2.formatSuccessSnackbarText,
        messagePlaceholder = v2.messagePlaceholder,
        onCloseWithReason = v1.hide,
        recipientSource = v2.recipientSource,
        telemetryId = v2.telemetryId,
        url = v2.url,
    }
end