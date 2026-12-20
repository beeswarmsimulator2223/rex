-- Script path: game:GetService("CorePackages").Packages._Index.Dash.Dash.Error
-- Decompile time: 1.75 ms

local Parent = script.Parent
require(Parent.Types)

local class = require(Parent.class)
local format = require(Parent.format)
local join = require(Parent.join)
local u17 = class(
    "Error",
    function(a1, a2, a3) -- Line: 18; types: a1: string, a2: string
        return {name = a1, message = a2 or "An error occurred", tags = a3 or {}}
    end
)

function u17.toString(a1) -- Line: 26; upvalues: format (val)
    return format("{}: {}\n{}", a1.name, format(a1.message, a1.tags), a1.stack)
end

function u17:joinTags(a2) -- Line: 36; upvalues: u17 (val), join (val)
    return u17.new(
        self.name,
        self.message,
        join(
            self.tags,
            a2 or {}
        )
    )
end

function u17.throw(a1, a2) -- Line: 49
    local v1 = a1:joinTags(a2)
    v1.stack = debug.traceback()

    error(v1)
end

return u17