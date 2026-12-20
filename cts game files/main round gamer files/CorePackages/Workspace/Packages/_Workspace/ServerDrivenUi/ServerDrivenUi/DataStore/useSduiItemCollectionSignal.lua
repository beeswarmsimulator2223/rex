-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ServerDrivenUi.ServerDrivenUi.DataStore.useSduiItemCollectionSignal
-- Decompile time: 1.70 ms

local ServerDrivenUi = script:FindFirstAncestor("ServerDrivenUi")
local Parent = ServerDrivenUi.Parent

require(Parent.RobloxAppEnums)
require(Parent.Signals)

local SignalsReact = require(Parent.SignalsReact)
local React = require(Parent.React)
local getSduiFeedStore = require(ServerDrivenUi.DataStore.getSduiFeedStore)
local getItemCollectionKey = require(ServerDrivenUi.DataStore.getItemCollectionKey)

require(ServerDrivenUi.DataStore.SduiFeedStoreTypes)

local FFlagLuaAppFixInlineSignalsReactPattern = (require(Parent.SharedFlags)).FFlagLuaAppFixInlineSignalsReactPattern

return function(a1, a2, a3, a4)
    -- Line: 19
    -- upvalues: getItemCollectionKey (val), FFlagLuaAppFixInlineSignalsReactPattern (val), React (val)
    -- upvalues: getSduiFeedStore (val), SignalsReact (val)
    -- types: a3: number, a4: string?
    local u7 = getItemCollectionKey(a2, a3)
    local u8 = a4 or a1

    if FFlagLuaAppFixInlineSignalsReactPattern then
        return (SignalsReact.useSignalState(
            (React.useCallback(
                function(a1) -- Line: 31; upvalues: getSduiFeedStore (upval), u8 (val), u7 (val)
                    return getSduiFeedStore(u8).getItemCollection(u7, true)(a1)
                end,
                {u7, u8}
            ))
        ))
    end

    return (SignalsReact.useSignalState(function(a1)
        -- Line: 44
        -- upvalues: getSduiFeedStore (upval), u8 (val), u7 (val)
        return getSduiFeedStore(u8).getItemCollection(u7, true)(a1)
    end))
end