-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameWhatsNew.createInGameScopeActions
-- Decompile time: 0.94 ms

local CorePackages = game:GetService("CorePackages")
local WhatsNew = require(CorePackages.Workspace.Packages.WhatsNew)
local InExperienceSideSheet = require(CorePackages.Workspace.Packages.InExperienceSideSheet)

return function() -- Line: 17; upvalues: InExperienceSideSheet (val), WhatsNew (val)
    local toggleSideSheet = InExperienceSideSheet.toggleSideSheet
    local v1 = WhatsNew.scopeActions.createScopeActions()

    v1:register(
        "OpenTiltMenu",
        function() -- Line: 21; upvalues: toggleSideSheet (val)
            toggleSideSheet(true)
        end
    )

    v1:register(
        "CloseTiltMenu",
        function() -- Line: 24; upvalues: toggleSideSheet (val)
            toggleSideSheet(false)
        end
    )

    v1:bindOpenState({
        openActionKey = "OpenTiltMenu",
        closeActionKey = "CloseTiltMenu",
        getIsOpen = InExperienceSideSheet.getSideSheetVisibility,
    })

    return v1
end