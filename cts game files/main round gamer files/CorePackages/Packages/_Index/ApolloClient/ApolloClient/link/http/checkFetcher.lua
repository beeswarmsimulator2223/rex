-- Script path: game:GetService("CorePackages").Packages._Index.ApolloClient.ApolloClient.link.http.checkFetcher
-- Decompile time: 0.93 ms

local Parent_2 = script.Parent.Parent.Parent
local Parent = Parent_2.Parent
local Boolean = (require(Parent.LuauPolyfill)).Boolean
local v1 = {}
local InvariantError = (require(Parent_2.jsutils.invariant)).InvariantError

function v1.checkFetcher(a1) -- Line: 22; upvalues: Boolean (val), InvariantError (val); types: a1: function?
    if not Boolean.toJSBoolean(a1) and typeof(_G.fetch) == "nil" then
        error(InvariantError.new("\n\"fetch\" has not been found globally and no fetcher has been configured. To fix this, install a fetch package (like https://www.npmjs.com/package/cross-fetch), instantiate the fetcher, and pass it into your HttpLink constructor. For example:\n\nimport fetch from 'cross-fetch';\nimport { ApolloClient, HttpLink } from '@apollo/client';\nconst client = new ApolloClient({\n  link: new HttpLink({ uri: '/graphql', fetch })\n});\n    "))
    end
end

return v1