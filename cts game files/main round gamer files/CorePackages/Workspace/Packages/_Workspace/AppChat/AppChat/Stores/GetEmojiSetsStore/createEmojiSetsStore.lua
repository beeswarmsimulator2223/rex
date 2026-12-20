-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Stores.GetEmojiSetsStore.createEmojiSetsStore
-- Decompile time: 5.50 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local DataHydration = require(Parent.DataHydration)
local HttpClient = require(Parent.HttpClient)
local Promise = require(Parent.Promise)
local Reactions = require(Parent.Reactions)

require(Parent.Signals)

local u28 = (require(AppChat.Logger)):new(script.Name)
local Constants = require(script.Parent.Constants)

require(script.Parent.decodeEmojiSets)

local emojiSetsFallback = require(script.Parent.emojiSetsFallback)
local fetchEmojiSets = require(script.Parent.Requests.fetchEmojiSets)

local function indexEmojis(a1) -- Line: 40; upvalues: Reactions (val); types: a1: table
    local v1
    local v2 = {reactionTypeByEmoteId = {}, emoteIdByReactionType = {}}

    for i, j in a1 do
        v1 = Reactions.Utils.reactionTypeFromEmojiName(j.name)

        if v1 ~= nil then
            v2.reactionTypeByEmoteId[j.id] = v1
            v2.emoteIdByReactionType[v1] = j.id
        end
    end

    return v2
end

local u53 = indexEmojis(emojiSetsFallback)

return function(a1)
    -- Line: 57
    -- upvalues: DataHydration (val), u28 (val), HttpClient (val), fetchEmojiSets (val), indexEmojis (val)
    -- upvalues: Constants (val), Promise (val), u53 (val)
    -- types: a1: table?
    local u2 = a1

    if not u2 then
        u2 = {}
    end

    local u12 = DataHydration.createDataResolver({
        supportsMultiGet = false,
        replaceItems = true,
        cache = DataHydration.createDataCache(),
        logError = function(a1) -- Line: 64; upvalues: u28 (upval)
            local v1 = if type(a1) ~= "table" then
                tostring(a1)
            else
                ("%* %*"):format(a1.responseCode, a1.errorMessage)
            u28:warning((("Error resolving emoji sets: %*"):format(v1)))
        end,
        fetchFn = function(a1)
            -- Line: 71
            -- upvalues: HttpClient (upval), fetchEmojiSets (upval), u2 (val), indexEmojis (upval), Constants (upval)
            -- upvalues: Promise (upval)
            -- types: a1: string
            return (HttpClient.asPromise((fetchEmojiSets(u2.network)))):andThen(function(a1)
                -- Line: 72
                -- upvalues: indexEmojis (upval), Constants (upval), Promise (upval)
                -- types: a1: table
                local v1 = indexEmojis(a1)

                for i, j in Constants.PICKER_REACTION_ORDER do
                    if v1.emoteIdByReactionType[j] == nil then
                        return Promise.reject((("get-emoji-sets has no emote for %* in the reaction picker list"):format(j)))
                    end
                end

                return v1
            end)
        end,
    })

    local function getEmojiSets(a1) -- Line: 88; upvalues: u12 (val), u53 (upval)
        return u12.getCachedItem("emoji-sets").data(a1) or u53
    end

    return {
        getAndFetchEmojiSets = function() -- Line: 103; upvalues: u12 (val)
            u12.getAndFetchItem("emoji-sets")
        end,
        getReactionType = function(a1, a2) -- Line: 93; upvalues: u12 (val), u53 (upval); types: a1: string
            local v1 = u12.getCachedItem("emoji-sets").data(a2) or u53
            return v1.reactionTypeByEmoteId[a1]
        end,
        getEmoteId = function(a1, a2) -- Line: 98; upvalues: u12 (val), u53 (upval)
            local v1 = u12.getCachedItem("emoji-sets").data(a2) or u53
            return v1.emoteIdByReactionType[a1]
        end,
        clear = u12.clear,
        dispose = u12.dispose,
    }
end