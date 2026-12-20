-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ContactImporter.ContactImporter.ContactsList.Components.ContactsList.decorateMatchedContact
-- Decompile time: 0.70 ms

local ContactImporter = script:FindFirstAncestor("ContactImporter")
local dependencies = require(ContactImporter.dependencies)
local Dash = dependencies.Dash

require(ContactImporter.Common.LocalTypes)

local getDeepValue = dependencies.SocialLibraries.Dictionary.getDeepValue

return function(a1, a2) -- Line: 8; upvalues: getDeepValue (val), Dash (val)
    local u9 = getDeepValue(
        a2 or {},
        "hasSentRequest"
    )

    if not u9 then
        u9 = {}
    end

    return Dash.map(
        a1 or {},
        function(a1) -- Line: 11; upvalues: Dash (upval), u9 (val)
            return Dash.join(
                a1,
                {isMatchedContact = true, hasSentRequest = u9[a1.contactId]}
            )
        end
    )
end