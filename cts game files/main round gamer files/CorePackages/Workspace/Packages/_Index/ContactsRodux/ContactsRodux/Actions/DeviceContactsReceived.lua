-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ContactsRodux.ContactsRodux.Actions.DeviceContactsReceived
-- Decompile time: 0.46 ms

local Parent_2 = script.Parent.Parent
local Parent = Parent_2.Parent
local Rodux = require(Parent.Rodux)

require(Parent_2.Types.ContactTypes)

return Rodux.makeActionCreator(
    (require(script.Parent.ActionDomain)) .. script.Name,
    function(a1) -- Line: 7; types: a1: table
        return {payload = a1}
    end
)