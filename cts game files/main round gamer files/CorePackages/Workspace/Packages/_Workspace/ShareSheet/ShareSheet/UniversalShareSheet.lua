-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ShareSheet.ShareSheet.UniversalShareSheet
-- Decompile time: 0.95 ms

require(script.Parent.Stores.createUniversalShareSheetStore)

local GetUniversalShareSheetStore = require(script.Parent.Stores.GetUniversalShareSheetStore)

return {
    RecipientSource = (require(script.Parent.Recipients.RecipientSource)).RecipientSource,
    show = function(a1) -- Line: 12; upvalues: GetUniversalShareSheetStore (val)
        GetUniversalShareSheetStore().show(a1)
    end,
    hide = function() -- Line: 16; upvalues: GetUniversalShareSheetStore (val)
        GetUniversalShareSheetStore().hide()
    end,
}