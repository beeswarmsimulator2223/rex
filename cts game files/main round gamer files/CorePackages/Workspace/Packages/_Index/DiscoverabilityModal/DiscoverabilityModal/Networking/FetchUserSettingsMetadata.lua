-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.DiscoverabilityModal.DiscoverabilityModal.Networking.FetchUserSettingsMetadata
-- Decompile time: 1.12 ms

local Parent_2 = script.Parent.Parent
local NetworkingUserSettings = require(Parent_2.dependencies).NetworkingUserSettings

return function() -- Line: 5; upvalues: NetworkingUserSettings (val)
    return function(a1) -- Line: 6; upvalues: NetworkingUserSettings (upval)
        a1:dispatch((NetworkingUserSettings.GetUserSettingsMetadata.API()))
    end
end