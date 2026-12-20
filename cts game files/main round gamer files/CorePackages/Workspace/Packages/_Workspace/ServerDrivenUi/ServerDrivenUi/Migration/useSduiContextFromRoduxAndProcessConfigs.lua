-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ServerDrivenUi.ServerDrivenUi.Migration.useSduiContextFromRoduxAndProcessConfigs
-- Decompile time: 4.29 ms

local ServerDrivenUi = script:FindFirstAncestor("ServerDrivenUi")
local Parent = ServerDrivenUi.Parent
local React = require(Parent.React)
local tutils = require(Parent.tutils)
local RoactUtils = require(Parent.RoactUtils)

require(Parent.CollectionViews)

local useSelector = RoactUtils.Hooks.RoactRodux.useSelector
local SduiConfigReducer = require(ServerDrivenUi.Rodux.SduiConfigReducer)
local useSduiContext = require(ServerDrivenUi.System.useSduiContext)
local getSduiFeedStore = require(ServerDrivenUi.DataStore.getSduiFeedStore)
local processCollectionConfig = require(ServerDrivenUi.System.processCollectionConfig)
local getItemCollectionKey = require(ServerDrivenUi.DataStore.getItemCollectionKey)

require(Parent.SduiCoreSystem)

local FFlagLuaAppLayoutParamsInContext = require(Parent.SharedFlags).FFlagLuaAppLayoutParamsInContext
local FFlagLuaAppUseEffectInSignalPreprocessing = (require(Parent.SharedFlags)).FFlagLuaAppUseEffectInSignalPreprocessing

return function(a1, a2, a3)
    -- Line: 30
    -- upvalues: useSelector (val), SduiConfigReducer (val), tutils (val), useSduiContext (val)
    -- upvalues: FFlagLuaAppLayoutParamsInContext (val), FFlagLuaAppUseEffectInSignalPreprocessing (val), React (val)
    -- upvalues: getSduiFeedStore (val), getItemCollectionKey (val), processCollectionConfig (val)
    -- types: a1: string, a3: string?
    local u3 = a3 or a1
    local u8 = useSelector(
        function(a1) -- Line: 37; upvalues: SduiConfigReducer (upval), u3 (val)
            local v1 = {}
            local v2 = a1.Personalization[SduiConfigReducer.key][u3]

            if v2 then
                v1.templates = v2.rootConfig and v2.rootConfig.templates or nil
                v1.dataUpdatedTimestamp = v2.dataUpdatedTimestamp
                v1.itemCollections = v2.itemCollections
            end

            return v1
        end,
        tutils.shallowEqual
    )
    local u19 = useSduiContext({
        appPage = a1,
        templates = u8.templates,
        dataUpdatedTimestamp = u8.dataUpdatedTimestamp,
        pageLayoutConfig = if not FFlagLuaAppLayoutParamsInContext then nil else a2,
    })
    local useEffect = if not FFlagLuaAppUseEffectInSignalPreprocessing then
        React.useLayoutEffect
    else
        React.useEffect
    local v1 = {u19, u8.itemCollections, u8.templates, u8.dataUpdatedTimestamp, u3}

    useEffect(
        function()
            -- Line: 59
            -- upvalues: getSduiFeedStore (upval), u3 (val), u8 (val), getItemCollectionKey (upval)
            -- upvalues: processCollectionConfig (upval), u19 (val)
            local v1 = getSduiFeedStore(u3)
            local v2 = {}

            if u8.itemCollections then
                local v3

                for i, j in u8.itemCollections do
                    v3 = getItemCollectionKey(j.topicId, j.sortIndex)
                    v2[v3] = {
                        sduiConfig = processCollectionConfig(j.sduiConfig, j.topicId, u19),
                        dataUpdatedTimestamp = j.dataUpdatedTimestamp,
                    }
                end

                v1.updateData({
                    templates = u8.templates,
                    itemCollections = v2,
                    dataUpdatedTimestamp = u8.dataUpdatedTimestamp,
                })
            end

            return function() -- Line: 77
            end
        end,
        v1
    )

    return u19
end