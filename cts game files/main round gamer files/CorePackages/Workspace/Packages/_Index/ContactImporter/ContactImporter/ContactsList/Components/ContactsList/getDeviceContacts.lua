-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ContactImporter.ContactImporter.ContactsList.Components.ContactsList.getDeviceContacts
-- Decompile time: 3.64 ms

local ContactImporter = script:FindFirstAncestor("ContactImporter")
local Dash = require(ContactImporter.dependencies).Dash

require(ContactImporter.Common.LocalTypes)

local u13 = {}

local function u14(a1) -- Line: 8; upvalues: u13 (val)
    return a1.byDeviceContactId or u13
end

local function v1(a1) -- Line: 12; upvalues: u13 (val), Dash (val)
    return function(a1_2) -- Line: 13; upvalues: a1 (val), u13 (upval), Dash (upval)
        local hasSentRequest = a1.hasSentRequest

        if not hasSentRequest then
            hasSentRequest = u13
        end

        return Dash.map(
            a1_2,
            function(a1) -- Line: 16; upvalues: Dash (upval), hasSentRequest (val)
                return Dash.join(
                    a1,
                    {hasSentRequest = hasSentRequest[a1.id]}
                )
            end
        )
    end
end

local function u16(a1) -- Line: 24; upvalues: Dash (val)
    return Dash.map(
        a1,
        function(a1) -- Line: 25; upvalues: Dash (upval)
            return Dash.join(
                a1,
                {
                    phoneNumber = tostring(a1.phoneNumbers[1]),
                    phoneNumbers = Dash.None,
                }
            )
        end
    )
end

local function v2(a1) -- Line: 33; upvalues: Dash (val)
    return function(a1_2) -- Line: 34; upvalues: Dash (upval), a1 (val)
        local u1 = {}
        Dash.forEach(
            a1_2,
            function(a1_2) -- Line: 37; upvalues: a1 (upval), u1 (val), Dash (upval)
                if not a1.deviceContactToRobloxContact
                    or not a1.deviceContactToRobloxContact[a1_2.id] then
                    u1[a1_2.id] = (Dash.join(
                        a1_2,
                        {
                            isMatchedContact = false,
                            deviceContactId = a1_2.id,
                            id = Dash.None,
                        }
                    ))
                end
            end
        )

        return u1
    end
end

local function u18(a1) -- Line: 53; upvalues: Dash (val)
    return Dash.values(a1)
end

local function stripLeadingWhitespace(a1) -- Line: 57
    return string.gsub(a1, "^%s*(.*)$", "%1")
end

local function u20(a1) -- Line: 61; types: a1: table
    table.sort(
        a1,
        function(a1, a2) -- Line: 62
            if a1.contactName and a2.contactName then
                local v1 = string.gsub(string.upper(a1.contactName), "^%s*(.*)$", "%1")
                local v2 = string.gsub(string.upper(a2.contactName), "^%s*(.*)$", "%1")

                if v1 and v2 and v1 ~= v2 then
                    return v1 < v2
                end
            end

            return a1.deviceContactId < a2.deviceContactId
        end
    )
    return a1
end

return function(a1) -- Line: 75; upvalues: u13 (val), Dash (val), u14 (val), u16 (val), u18 (val), u20 (val)
    local u2 = a1

    if not u2 then
        u2 = u13
    end

    return Dash.pipe(
        u14,
        function(a1) -- Line: 13; upvalues: u2 (val), u13 (upval), Dash (upval)
            local hasSentRequest = u2.hasSentRequest

            if not hasSentRequest then
                hasSentRequest = u13
            end

            return Dash.map(
                a1,
                function(a1) -- Line: 16; upvalues: Dash (upval), hasSentRequest (val)
                    return Dash.join(
                        a1,
                        {hasSentRequest = hasSentRequest[a1.id]}
                    )
                end
            )
        end,
        u16,
        function(a1) -- Line: 34; upvalues: Dash (upval), u2 (val)
            local u1 = {}
            Dash.forEach(
                a1,
                function(a1) -- Line: 37; upvalues: u2 (upval), u1 (val), Dash (upval)
                    if not u2.deviceContactToRobloxContact
                        or not u2.deviceContactToRobloxContact[a1.id] then
                        u1[a1.id] = (Dash.join(
                            a1,
                            {
                                isMatchedContact = false,
                                deviceContactId = a1.id,
                                id = Dash.None,
                            }
                        ))
                    end
                end
            )

            return u1
        end,
        u18,
        u20
    )(
        u2 or {}
    )
end