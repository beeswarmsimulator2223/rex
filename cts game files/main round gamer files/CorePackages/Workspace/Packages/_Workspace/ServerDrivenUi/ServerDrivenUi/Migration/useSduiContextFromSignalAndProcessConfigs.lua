-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ServerDrivenUi.ServerDrivenUi.Migration.useSduiContextFromSignalAndProcessConfigs
-- Decompile time: 5.55 ms

local ServerDrivenUi = script:FindFirstAncestor("ServerDrivenUi")
local Parent = ServerDrivenUi.Parent
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)
local useSduiContext = require(ServerDrivenUi.System.useSduiContext)
local getSduiFeedStore = require(ServerDrivenUi.DataStore.getSduiFeedStore)
local processCollectionConfig = require(ServerDrivenUi.System.processCollectionConfig)
local getItemCollectionKey = require(ServerDrivenUi.DataStore.getItemCollectionKey)

require(Parent.SduiCoreSystem)

return function(a1, a2, a3)
    -- Line: 21
    -- upvalues: React (val), getSduiFeedStore (val), SignalsReact (val), useSduiContext (val)
    -- upvalues: getItemCollectionKey (val), processCollectionConfig (val)
    -- types: a1: string, a2: string, a3: boolean?
    local v1 = {a1, a3}
    local u13 = SignalsReact.useSignalState(
        (React.useMemo(
            function() -- Line: 26; upvalues: a3 (val), getSduiFeedStore (upval), a1 (val)
                return function(a1_2) -- Line: 27; upvalues: a3 (upval), getSduiFeedStore (upval), a1 (upval)
                    local v1

                    if not a3 then
                        return {}
                    end

                    local v2 = getSduiFeedStore(a1)
                    local v3 = v2.getTemplates(a1_2)
                    local v4 = v2.getDataUpdatedTimestamp(a1_2)
                    local v5 = if not v2.getItemCollectionKeys then
                        {}
                    else
                        v2.getItemCollectionKeys(a1_2)
                    local v6 = {}

                    for i, j in v5 do
                        v1 = v2.getItemCollection(j)

                        if v1 then
                            v6[j] = (v1(a1_2))
                        end
                    end

                    return {templates = v3, dataUpdatedTimestamp = v4, unprocessedItemCollections = v6}
                end
            end,
            v1
        ))
    )
    local u18 = useSduiContext({
        appPage = a2,
        templates = u13.templates,
        dataUpdatedTimestamp = u13.dataUpdatedTimestamp,
    })
    local useEffect = React.useEffect
    local v2 = {
        u18,
        u13.unprocessedItemCollections,
        u13.templates,
        u13.dataUpdatedTimestamp,
        a2,
        a3,
    }

    useEffect(
        function()
            -- Line: 63
            -- upvalues: a3 (val), getSduiFeedStore (upval), a2 (val), u13 (val), getItemCollectionKey (upval)
            -- upvalues: processCollectionConfig (upval), u18 (val)
            if not a3 then
                return
            end

            local v1 = getSduiFeedStore(a2)
            local v2 = {}

            if u13.unprocessedItemCollections then
                local v3

                for i, j in u13.unprocessedItemCollections do
                    v3 = getItemCollectionKey(j.topicId, j.sortIndex)
                    v2[v3] = {
                        sduiConfig = processCollectionConfig(j.componentConfig, j.topicId, u18),
                        dataUpdatedTimestamp = u13.dataUpdatedTimestamp,
                    }
                end

                v1.updateData({
                    templates = u13.templates,
                    itemCollections = v2,
                    dataUpdatedTimestamp = u13.dataUpdatedTimestamp,
                })
            end
        end,
        v2
    )

    return u18
end