-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ContactsRodux.ContactsRodux.Reducers.Contacts.deviceContactToRobloxContact
-- Decompile time: 1.92 ms

local Parent_2 = script.Parent.Parent.Parent
local Parent = Parent_2.Parent
local Types = Parent_2.Types
local Rodux = require(Parent.Rodux)
local Dash = require(Parent.Dash)

require(Types.ActionTypes)
require(Types.ReducerTypes)

local getDeepValue = ((require(Parent.LuaSocialLibrariesDeps)).SocialLibraries.config({})).Dictionary.getDeepValue
local u27 = {}

return function(a1) -- Line: 12; upvalues: Rodux (val), u27 (val), getDeepValue (val), Dash (val)
    local networkingContacts = a1.networkingContacts
    local createReducer = Rodux.createReducer
    local v1 = {}

    v1[networkingContacts.UploadContactsByUser.Succeeded.name] = function(a1, a2)
        -- Line: 16
        -- upvalues: getDeepValue (upval), Dash (upval)
        if not getDeepValue(a2, "responseBody.matchedContactFields") then
            return {}
        end

        local u7 = {}
        Dash.forEach(
            a2.responseBody.matchedContactFields,
            function(a1) -- Line: 27; upvalues: u7 (val)
                if not u7[a1.idAssignedByFE] then
                    u7[a1.idAssignedByFE] = {}
                end

                local v1 = u7[a1.idAssignedByFE]
                v1[a1.userContactId] = true
            end
        )

        return u7
    end

    return createReducer(u27, v1)
end