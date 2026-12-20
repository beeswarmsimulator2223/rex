-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiSharedUtilities.SduiSharedUtilities.useCreateClientBindingSduiContext
-- Decompile time: 4.46 ms

local Parent = script:FindFirstAncestor("SduiSharedUtilities").Parent
local React = require(Parent.React)
local Signals = require(Parent.Signals)
local SduiCoreSystem = require(Parent.SduiCoreSystem)
local SduiLogger = SduiCoreSystem.SduiLogger
local SduiErrors = SduiCoreSystem.SduiErrors
local useCollectionLayoutConfig = require(Parent.CollectionViews).useCollectionLayoutConfig
local getSduiServiceDependenciesStore = SduiCoreSystem.getSduiServiceDependenciesStore
local CollectionItemSize = (require(Parent.CollectionViews)).CollectionViewTypes.CollectionItemSize
local FFlagLuaAppCompositionAlways = require(Parent.SharedFlags).FFlagLuaAppCompositionAlways
local u31 = {
    numColumns = 3,
    fractionalItemAmount = 0,
    columnGap = 24,
    sideMargin = 24,
    verticalPadding = 16,
}

return function(a1, a2, a3, a4, a5, a6, a7, a8, a9)
    -- Line: 46
    -- upvalues: FFlagLuaAppCompositionAlways (val), useCollectionLayoutConfig (val), React (val), Signals (val)
    -- upvalues: u31 (val), CollectionItemSize (val), SduiLogger (val), SduiErrors (val)
    -- upvalues: getSduiServiceDependenciesStore (val)
    -- types: a1: string, a2: userdata?, a3: number?, a4: number?, a5: string?, a6: boolean?, a7: string?
    local u9 = a7 or a1
    local u26 = nil

    if not FFlagLuaAppCompositionAlways then
        local u17 = useCollectionLayoutConfig(a2, a3)
        local v1 = {u17, a1, a6}
        u26 = React.useCallback(
            function(a1_2)
                -- Line: 65
                -- upvalues: Signals (upval), a6 (val), u31 (upval), u17 (ref), CollectionItemSize (upval)
                -- upvalues: SduiLogger (upval), SduiErrors (upval), a1 (val)
                return Signals.createComputed(function(a1_3)
                    -- Line: 66
                    -- upvalues: a6 (upval), u31 (upval), u17 (upval), a1_2 (val), CollectionItemSize (upval)
                    -- upvalues: SduiLogger (upval), SduiErrors (upval), a1 (upval)
                    if a6 ~= false then
                        return u31
                    end

                    if u17 then
                        return (u17[a1_2] or u17[CollectionItemSize.Small])(a1_3)
                    end

                    SduiLogger.reportError(
                        SduiErrors.SduiErrorType.NoPageLayoutConfig,
                        {
                            message = ("No page layout config available for %*, returning default config"):format(a1),
                        },
                        a1
                    )

                    return u31
                end)
            end,
            v1
        )
    end

    return (React.useMemo(
        function()
            -- Line: 93
            -- upvalues: getSduiServiceDependenciesStore (upval), a1 (val), u9 (val), u26 (ref), a6 (val), a4 (val)
            -- upvalues: a5 (val), a8 (val), a9 (val)
            return {
                dependencies = getSduiServiceDependenciesStore().getDependencies(a1),
                appPage = a1,
                routeName = u9,
                getPageLayoutConfig = u26,
                appCompositionEnabled = if a6 == nil then true else a6,
                dataUpdatedTimestamp = a4,
                configKey = a5,
                scrollAway = a8,
                videoPlaybackContext = a9,
            }
        end,
        {a1, u9, u26, a4, a5, a6, a8, a9}
    ))
end