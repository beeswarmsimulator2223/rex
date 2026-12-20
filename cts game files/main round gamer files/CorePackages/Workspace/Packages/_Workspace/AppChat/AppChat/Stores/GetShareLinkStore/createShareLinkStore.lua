-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Stores.GetShareLinkStore.createShareLinkStore
-- Decompile time: 2.51 ms

local HttpService = game:GetService("HttpService")
local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local Signals = require(Parent.Signals)
local NetworkingShareLinks = require(AppChat.Http.NetworkingShareLinks)
local u25 = (require(AppChat.Logger)):new(script.Name)

return function() -- Line: 23; upvalues: Signals (val), NetworkingShareLinks (val), HttpService (val), u25 (val)
    local u3, u4 = Signals.createSignal({})
    local u6 = {}

    return {
        getShareLinkMetadataTable = function(a1) -- Line: 27; upvalues: u3 (val)
            return u3(a1)
        end,
        getShareLinkMetadataComputed = function(a1) -- Line: 32; upvalues: u6 (val), Signals (upval), u3 (val); types: a1: string
            if not u6[a1] then
                u6[a1] = (Signals.createComputed(function(a1_2) -- Line: 34; upvalues: u3 (upval), a1 (val)
                    return (u3(a1_2))[a1]
                end))
            end

            return u6[a1]
        end,
        fetchShareLinkMetadata = function(a1, a2, a3)
            -- Line: 41
            -- upvalues: NetworkingShareLinks (upval), HttpService (upval), u25 (upval), u4 (val)
            -- types: a2: string, a3: string
            ((a1(
                (NetworkingShareLinks.GetMetadata.API({linkId = a2, linkType = a3}))
            )):andThen(function(a1) -- Line: 43; upvalues: HttpService (upval), u25 (upval), u4 (upval), a2 (val)
                local responseBody = a1.responseBody

                if responseBody.data then
                    local u7 = HttpService:JSONDecode(responseBody.data)

                    if not u7.universeId then
                        u25:warning("Invalid share link metadata: ", u7)
                    end

                    u4(function(a1) -- Line: 50; upvalues: a2 (upval), u7 (val)
                        local v1 = table.clone(a1)
                        v1[a2] = u7

                        return v1
                    end)
                end
            end)):catch(function(a1) -- Line: 57; upvalues: u25 (upval)
                u25:warning("Error fetching share link metadata: ", a1)
            end)
        end,
    }
end