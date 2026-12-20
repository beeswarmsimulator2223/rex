-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ContactImporter.ContactImporter.Utils.useFetchContactImporterInfoOnce
-- Decompile time: 1.45 ms

local Parent = script.Parent.Parent
local dependencies = require(Parent.dependencies)
local AppStorageService = dependencies.AppStorageService
local useDispatch = dependencies.useDispatch
local useSelector = dependencies.useSelector
local useEffectOnce = dependencies.useEffectOnce
local FetchContactImporterParams = require(Parent.Networking.FetchContactImporterParams)
local PermissionsProtocol = dependencies.PermissionsProtocol
local useContactImporterConfiguration = require(script.Parent.useContactImporterConfiguration)

return function(a1)
    -- Line: 12
    -- upvalues: useSelector (val), useDispatch (val), FetchContactImporterParams (val), PermissionsProtocol (val)
    -- upvalues: AppStorageService (val), useContactImporterConfiguration (val), useEffectOnce (val)
    -- types: a1: table
    local u3 = useSelector(function(a1) -- Line: 13
        return a1.LocalUserId
    end)
    local u5 = useDispatch()
    local shouldFetchContactImporterData = useContactImporterConfiguration(a1).shouldFetchContactImporterData

    if shouldFetchContactImporterData then
        shouldFetchContactImporterData = u3

        if shouldFetchContactImporterData then
            shouldFetchContactImporterData = false

            if u3 ~= "" then
                shouldFetchContactImporterData = u3 ~= "0"
            end
        end
    end

    useEffectOnce(
        function()
            -- Line: 19
            -- upvalues: u5 (val), FetchContactImporterParams (upval), u3 (val), PermissionsProtocol (upval)
            -- upvalues: AppStorageService (upval)
            u5(FetchContactImporterParams(u3, PermissionsProtocol.default, AppStorageService))
        end,
        shouldFetchContactImporterData
    )
end