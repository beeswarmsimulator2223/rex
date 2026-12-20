-- Script path: game:GetService("CorePackages").Packages._Index.ApolloClient.ApolloClient.link.http.HttpLink
-- Decompile time: 0.91 ms

local v1 = {}
local ApolloLink = require(script.Parent.Parent.core).ApolloLink

require(script.Parent.selectHttpOptionsAndBody)

local createHttpLink = require(script.Parent.createHttpLink).createHttpLink
local v2 = {__index = ApolloLink}
local u22 = setmetatable(
    {},
    v2
)
u22.__index = u22

function u22.new(a1) -- Line: 23; upvalues: ApolloLink (val), createHttpLink (val), u22 (val)
    if a1 == nil then
        a1 = {}
    end

    local v1 = ApolloLink.new(createHttpLink(a1).request)
    local v2 = setmetatable(v1, u22)
    v2.options = a1

    return v2
end

v1.HttpLink = u22

return v1