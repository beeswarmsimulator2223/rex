-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.DiscoverabilityModal.DiscoverabilityModal.Analytics.DiagEvents
-- Decompile time: 0.88 ms

local EventNames = require(script.Parent.Enums.EventNames)
local v1 = {}
v1[EventNames.DiscoverabilityModalLoad] = {name = game:DefineFastString("DiscoverabilityModalLoadCounter", "DiscoverabilityModalLoad")}
v1[EventNames.DiscoverabilityModalContinue] = {
    name = game:DefineFastString("DiscoverabilityModalContinueCounter", "DiscoverabilityModalContinue"),
}
v1[EventNames.DiscoverabilityModalClose] = {name = game:DefineFastString("DiscoverabilityModalCloseCounter", "DiscoverabilityModalClose")}
v1[EventNames.DiscoverabilityModalRadioButtonClick] = {
    name = game:DefineFastString("DiscoverabilityModalRadioButtonClickCounter", "DiscoverabilityModalRadioButtonClick"),
}

return v1