-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ContactImporter.ContactImporter.installReducer.installReducer
-- Decompile time: 1.21 ms

local Parent_2 = script.Parent.Parent
local dependencies = require(Parent_2.dependencies)
local Rodux = dependencies.Rodux
local RoduxNetworking = dependencies.RoduxNetworking
local Contacts = require(script.Parent.Contacts)
local ShowContactImporterParams = require(script.Parent.ShowContactImporterParams)
local RoduxUserPermissions = dependencies.RoduxUserPermissions

return function()
    -- Line: 11
    -- upvalues: Rodux (val), Contacts (val), RoduxUserPermissions (val), RoduxNetworking (val)
    -- upvalues: ShowContactImporterParams (val)
    return Rodux.combineReducers({
        Contacts = Contacts,
        UserPermissions = RoduxUserPermissions.installReducer(),
        NetworkStatus = RoduxNetworking.installReducer(),
        ShowContactImporterParams = ShowContactImporterParams,
    })
end