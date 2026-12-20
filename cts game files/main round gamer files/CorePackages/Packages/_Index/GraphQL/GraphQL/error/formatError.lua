-- Script path: game:GetService("CorePackages").Packages._Index.GraphQL.GraphQL.error.formatError
-- Decompile time: 1.04 ms

local Parent_2 = script.Parent.Parent
local Parent = Parent_2.Parent

require(Parent.LuauPolyfill)

local devAssert = require(Parent_2.jsutils.devAssert).devAssert
require(Parent_2.language.location)
require(script.Parent.GraphQLError)

return {
    formatError = function(a1) -- Line: 25; upvalues: devAssert (val)
        devAssert(a1, "Received nil error.")

        local message_2 = if not a1.message then
            "An unknown error occurred."
        else
            if not (0 < (string.len(a1.message))) then
                "An unknown error occurred."
            else
                a1.message
        local locations = a1.locations
        local path = a1.path
        local extensions = a1.extensions

        return extensions
            and {message = message_2, locations = locations, path = path, extensions = extensions}
            or {message = message_2, locations = locations, path = path}
    end,
}