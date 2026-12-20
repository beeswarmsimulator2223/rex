-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ContactImporter.ContactImporter.installReducer.Contacts
-- Decompile time: 0.71 ms

local Parent_2 = script.Parent.Parent
local dependencies = require(Parent_2.dependencies)
local RoduxContacts = dependencies.RoduxContacts
local llama = dependencies.llama
local u9 = RoduxContacts.installReducer()

return function(a1, a2) -- Line: 9; upvalues: llama (val), u9 (val)
    return llama.List.reduce(
        {a2},
        u9,
        a1
    )
end