-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.AvatarBackground.createAvatarBackgroundStore
-- Decompile time: 5.78 ms

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local Signals = require(Parent.Signals)
local Promise = require(Parent.Promise)

require(Parent.HttpClient)

local createSingleEntityResolver = require(DataHydration.createSingleEntityResolver)
local DataStatus = (require(DataHydration.DataHydrationTypes)).DataStatus
local fetchAvatarBackground = require(script.Parent.fetchAvatarBackground)
local getAvatarBackgroundImageUrl = require(script.Parent.getAvatarBackgroundImageUrl)

require(script.Parent.AvatarBackgroundStoreTypes)

return function(a1)
    -- Line: 27
    -- upvalues: createSingleEntityResolver (val), fetchAvatarBackground (val), getAvatarBackgroundImageUrl (val)
    -- upvalues: Promise (val), Signals (val), DataStatus (val)
    -- types: a1: table?
    local v1 = a1 or {}
    local u3 = {network = v1.network, baseUrl = v1.baseUrl}
    local u7 = {}
    local v2 = {
        cache = {ttlSeconds = v1.ttlSeconds},
        resolver = {
            replaceItems = true,
            onClear = function() -- Line: 32; upvalues: u7 (ref)
                local v1 = u7
                u7 = {}

                for i, j in v1 do
                    j("avatar background store was cleared")
                end
            end,
        },
    }
    local u15 = createSingleEntityResolver(
        function(a1) -- Line: 41; upvalues: fetchAvatarBackground (upval), u3 (val); types: a1: number
            return fetchAvatarBackground(a1, u3)
        end,
        v2
    )

    return {
        getAndFetchAvatarBackground = function(a1) -- Line: 48; upvalues: u15 (val)
            return (u15.getAndFetch((tonumber(a1))))
        end,
        getAndFetchAvatarBackgroundImageUrl = function(a1, a2) -- Line: 52; upvalues: u15 (val), getAvatarBackgroundImageUrl (upval)
            local v1 = u15.getAndFetch((tonumber(a1))).data(a2)
            local assetId = v1 and v1.assetId

            if assetId then
                return (getAvatarBackgroundImageUrl(assetId))
            end

            return nil
        end,
        awaitAvatarBackground = function(a1) -- Line: 58; upvalues: u15 (val), Promise (upval), u7 (ref), Signals (upval), DataStatus (upval)
            local u6 = u15.getAndFetch((tonumber(a1)))
            return Promise.new(function(a1, a2, a3)
                -- Line: 60
                -- upvalues: u7 (upval), Signals (upval), u6 (val), DataStatus (upval)
                local u3 = false
                local u4 = nil
                local u5 = {}

                local function settle() -- Line: 64; upvalues: u3 (ref), u7 (upval), u5 (val), u4 (ref)
                    u3 = true
                    u7[u5] = nil

                    if u4 then
                        u4()
                    end
                end

                u7[u5] = function(a1) -- Line: 71; upvalues: u3 (ref), a2 (val), settle (val)
                    if u3 then
                        return
                    end

                    u3 = true
                    a2(a1)
                    task.defer(settle)
                end

                u4 = Signals.createEffect(function(a1_2)
                    -- Line: 79
                    -- upvalues: u6 (upval), u3 (ref), DataStatus (upval), a1 (val), a2 (val), u7 (upval), u5 (val)
                    -- upvalues: u4 (ref)
                    local v1 = u6.status(a1_2)

                    if not u3 and v1 ~= DataStatus.NotReady then
                        if v1 ~= DataStatus.Ready then
                            a2("Avatar background lookup failed")
                        else
                            a1(
                                u6.data(false) or {}
                            )
                        end

                        u3 = true
                        u7[u5] = nil

                        if u4 then
                            u4()
                        end
                    end
                end)

                if u3 then
                    u3 = true
                    u7[u5] = nil

                    if u4 then
                        u4()
                    end
                end

                a3(settle)
            end)
        end,
        clear = u15.clear,
        dispose = function() -- Line: 103; upvalues: u7 (ref), u15 (val)
            local v1 = u7
            u7 = {}

            for i, j in v1 do
                j("avatar background store was cleared")
            end

            u15.dispose()
        end,
    }
end