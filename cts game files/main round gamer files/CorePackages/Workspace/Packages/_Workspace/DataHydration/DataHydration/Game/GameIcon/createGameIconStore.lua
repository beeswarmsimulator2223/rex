-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.Game.GameIcon.createGameIconStore
-- Decompile time: 7.31 ms

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local Dash = require(Parent.Dash)
local createDataCache = require(DataHydration.createDataCache)
local createDataResolver = require(DataHydration.createDataResolver)

require(DataHydration.DataHydrationTypes)

local fetchGameIcons = require(script.Parent.fetchGameIcons)
require(script.Parent.GameIconStoreTypes)

local GameIconSize = require(script.Parent.GameIconSize)
local GameIconConstants = require(script.Parent.GameIconConstants)
local sizeString = GameIconConstants.sizeString
local FIntGameIconSmallSizePx = GameIconConstants.FIntGameIconSmallSizePx
local FIntGameIconLargeSizePx = GameIconConstants.FIntGameIconLargeSizePx

local function toId(a1) -- Line: 31
    return (tostring(a1))
end

local function toIds(a1) -- Line: 35; types: a1: table
    local v1 = {}

    for i, j in a1 do
        table.insert(v1, (tostring(j)))
    end

    return v1
end

local function createResolver(a1)
    -- Line: 43
    -- upvalues: createDataCache (val), createDataResolver (val), Dash (val), fetchGameIcons (val)
    -- types: a1: string
    local v1 = createDataCache()
    return v1,
        (createDataResolver({
            queueProcessDelaySec = 0,
            requestBatchSize = 100,
            cache = v1,
            fetchFn = function(a1_2) -- Line: 49; upvalues: Dash (upval), fetchGameIcons (upval), a1 (val); types: a1_2: table
                local v1 = Dash.keys(a1_2)
                return (fetchGameIcons(v1, a1)):andThen(function(a1_2)
                    -- Line: 53
                    -- upvalues: a1 (upval)
                    -- types: a1_2: table
                    local v1
                    local v2 = {}

                    for i, j in a1_2 do
                        if type(j) == "table"
                            and type(j.targetId) == "number"
                            and j.state ~= "Pending" then
                            v1 = tostring(j.targetId)
                            v2[v1] = {
                                universeId = v1,
                                state = j.state,
                                url = j.imageUrl,
                                size = a1,
                            }
                        end
                    end

                    return v2
                end)
            end,
        }))
end

return function()
    -- Line: 80
    -- upvalues: createResolver (val), sizeString (val), FIntGameIconSmallSizePx (val), FIntGameIconLargeSizePx (val)
    -- upvalues: GameIconSize (val)
    local u4, u5 = createResolver(sizeString(FIntGameIconSmallSizePx))
    local u10, u11 = createResolver(sizeString(FIntGameIconLargeSizePx))

    local function resolverFor(a1) -- Line: 84; upvalues: GameIconSize (upval), u11 (val), u5 (val)
        if a1 == GameIconSize.Large then
            return u11
        end

        return u5
    end

    local function cacheFor(a1) -- Line: 91; upvalues: GameIconSize (upval), u10 (val), u4 (val)
        if a1 == GameIconSize.Large then
            return u10
        end

        return u4
    end

    return {
        fetchGameIcon = function(a1, a2) -- Line: 99; upvalues: GameIconSize (upval), u11 (val), u5 (val)
            return (if a2 ~= GameIconSize.Large then u5 else u11).fetchItem((tostring(a1)))
        end,
        fetchGameIcons = function(a1, a2) -- Line: 102; upvalues: GameIconSize (upval), u11 (val), u5 (val)
            local fetchItems = (if a2 ~= GameIconSize.Large then u5 else u11).fetchItems
            local v1 = {}

            for i, j in a1 do
                table.insert(v1, (tostring(j)))
            end

            return fetchItems(v1)
        end,
        getGameIcon = function(a1, a2) -- Line: 105; upvalues: GameIconSize (upval), u11 (val), u5 (val)
            return (if a2 ~= GameIconSize.Large then u5 else u11).getCachedItem((tostring(a1)))
        end,
        getGameIcons = function(a1, a2) -- Line: 108; upvalues: GameIconSize (upval), u11 (val), u5 (val)
            local getCachedItems = (if a2 ~= GameIconSize.Large then u5 else u11).getCachedItems
            local v1 = {}

            for i, j in a1 do
                table.insert(v1, (tostring(j)))
            end

            return getCachedItems(v1)
        end,
        getAndFetchGameIcon = function(a1, a2, a3) -- Line: 111; upvalues: GameIconSize (upval), u11 (val), u5 (val)
            return (if a2 ~= GameIconSize.Large then u5 else u11).getAndFetchItem(tostring(a1), a3)
        end,
        getAndFetchGameIcons = function(a1, a2, a3) -- Line: 114; upvalues: GameIconSize (upval), u11 (val), u5 (val)
            local getAndFetchItems = (if a2 ~= GameIconSize.Large then u5 else u11).getAndFetchItems
            local v1 = {}

            for i, j in a1 do
                table.insert(v1, (tostring(j)))
            end

            return getAndFetchItems(v1, a3)
        end,
        updateGameIcons = function(a1, a2) -- Line: 118; upvalues: GameIconSize (upval), u10 (val), u4 (val)
            (if a2 ~= GameIconSize.Large then u4 else u10).updateItems(a1)
        end,
        clear = function() -- Line: 122; upvalues: u5 (val), u11 (val)
            u5.clear()
            u11.clear()
        end,
        dispose = function() -- Line: 126; upvalues: u5 (val), u11 (val)
            u5.dispose()
            u11.dispose()
        end,
    }
end