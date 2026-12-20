-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ContactImporter.ContactImporter.Utils.useAutoSyncContacts
-- Decompile time: 1.41 ms

local Parent_2 = script.Parent.Parent
local Parent = Parent_2.Parent
local dependencies = require(Parent_2.dependencies)
local ContactsProtocol = require(Parent.ContactsProtocol).ContactsProtocol
local AppStorageService = game:GetService("AppStorageService")
local useSelector = dependencies.useSelector
local useDispatch = dependencies.useDispatch
local useEffectOnce = dependencies.useEffectOnce
local AutoSyncContacts = require(Parent_2.Networking.AutoSyncContacts)

return function(a1, a2)
    -- Line: 20
    -- upvalues: useDispatch (val), useSelector (val), AutoSyncContacts (val), ContactsProtocol (val)
    -- upvalues: AppStorageService (val), useEffectOnce (val)
    -- types: a1: boolean?
    local u3 = useDispatch()
    local u6 = useSelector(function(a1) -- Line: 22
        return a1.LocalUserId
    end)

    useEffectOnce(
        if not a2 then
            function()
                -- Line: 27
                -- upvalues: u3 (val), AutoSyncContacts (upval), u6 (val), ContactsProtocol (upval)
                -- upvalues: AppStorageService (upval)
                u3(AutoSyncContacts(u6, ContactsProtocol.default, AppStorageService))
            end
        else
            a2,
        a1
    )
end