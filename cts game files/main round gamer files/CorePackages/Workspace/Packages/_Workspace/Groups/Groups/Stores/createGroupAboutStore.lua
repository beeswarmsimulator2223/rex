-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Groups.Groups.Stores.createGroupAboutStore
-- Decompile time: 2.85 ms

local Parent = script:FindFirstAncestor("Groups").Parent
local DataHydration = require(Parent.DataHydration)
local HttpClient = require(Parent.HttpClient)
local UrlBuilder = require(Parent.UrlBuilder).UrlBuilder

return function(a1)
    -- Line: 36
    -- upvalues: UrlBuilder (val), DataHydration (val), HttpClient (val)
    -- types: a1: table?
    local network = if not a1 then nil else a1.network
    local u6 = UrlBuilder.fromString("apis:profile-platform-api/v1/profiles/get")
    local u15 = DataHydration.createDataResolver({
        supportsMultiGet = false,
        replaceItems = true,
        cache = DataHydration.createDataCache(),
        fetchFn = function(a1, a2) -- Line: 45; upvalues: HttpClient (upval), u6 (val), network (val); types: a1: string
            return HttpClient.asPromise(
                HttpClient.fetch({
                    method = "POST",
                    analyticsKey = "profilePlatform.getCommunityAbout",
                    url = u6(),
                    body = {
                        profileType = "Community",
                        profileId = tonumber(a1),
                        components = {{component = "About"}},
                    },
                    network = network,
                    decode = function(a1) -- Line: 56; types: a1: table?
                        if type(a1) ~= "table" then
                            error("Profile Platform's About response isn't a JSON object")
                        end

                        local components = a1.components

                        if components and components.About then
                            return components.About
                        end

                        return {}
                    end,
                })
            )
        end,
    })

    return {
        getAbout = function(a1) -- Line: 68; upvalues: u15 (val); types: a1: string
            return (u15.getCachedItem(a1))
        end,
        fetchAbout = function(a1, a2) -- Line: 71; upvalues: u15 (val); types: a1: string, a2: boolean?
            if a2 then
                return (u15.refetchItem(a1))
            end

            return (u15.getAndFetchItem(a1))
        end,
        isFetching = u15.isRequestInQueueOrInFlight,
        clear = u15.clear,
        dispose = u15.dispose,
    }
end