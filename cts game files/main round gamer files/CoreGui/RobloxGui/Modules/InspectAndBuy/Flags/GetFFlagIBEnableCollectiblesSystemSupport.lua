-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InspectAndBuy.Flags.GetFFlagIBEnableCollectiblesSystemSupport
-- Decompile time: 0.35 ms

game:DefineFastFlag("IBEnableCollectiblesSystemSupport", false)
return function() -- Line: 3
    return game:GetFastFlag("IBEnableCollectiblesSystemSupport")
end