-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Stores.GetShareLinkV2Store.createShareLinkV2Store
-- Decompile time: 3.13 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local DataHydration = require(Parent.DataHydration)
local HttpClient = require(Parent.HttpClient)
local classifyShareLinkV2 = require(AppChat.Components.ChatConversation.Utils.RobloxUrlUtils.classifyShareLinkV2)
local FFlagAppChatGenericShareLinkCard = require(AppChat.Flags.FFlagAppChatGenericShareLinkCard)
local u30 = (require(AppChat.Logger)):new(script.Name)
local fetchResolvedShareLink = require(script.Parent.Requests.fetchResolvedShareLink)

return function(a1)
    -- Line: 32
    -- upvalues: DataHydration (val), u30 (val), HttpClient (val), fetchResolvedShareLink (val)
    -- upvalues: classifyShareLinkV2 (val), FFlagAppChatGenericShareLinkCard (val)
    -- types: a1: table?
    local u2 = a1

    if not u2 then
        u2 = {}
    end

    local u14 = DataHydration.createDataResolver({
        supportsMultiGet = false,
        replaceItems = true,
        cache = DataHydration.createDataCache(u2.ttlSeconds, u2.failedTtlSeconds),
        logError = function(a1) -- Line: 40; upvalues: u30 (upval)
            u30:warning((("Error resolving share link v2: %*"):format((tostring(a1)))))
        end,
        fetchFn = function(a1)
            -- Line: 43
            -- upvalues: HttpClient (upval), fetchResolvedShareLink (upval), u2 (val), classifyShareLinkV2 (upval)
            -- types: a1: string
            return (HttpClient.asPromise((fetchResolvedShareLink(a1, u2.network)))):andThen(classifyShareLinkV2)
        end,
    })
    local u15 = {}

    return {
        getCachedClassification = u14.getCachedItem,
        fetchClassification = u14.fetchItem,
        getAndFetchClassification = u14.getAndFetchItem,
        claimFirstRenderLog = function(a1) -- Line: 55; upvalues: u15 (val); types: a1: string
            if u15[a1] then
                return false
            end

            u15[a1] = true

            return true
        end,
        clear = if not FFlagAppChatGenericShareLinkCard then
            u14.clear
        else
            function() -- Line: 63; upvalues: u15 (val), u14 (val)
                table.clear(u15)
                u14.clear()
            end,
        dispose = u14.dispose,
    }
end