-- Script path: game:GetService("CoreGui").RobloxGui.Modules.DevConsole.Reducers.LogData
-- Decompile time: 2.12 ms

local CorePackages = game:GetService("CorePackages")
local Rodux = require(CorePackages.Packages.Rodux)
local Immutable = require(script.Parent.Parent.Immutable)

return function(a1, a2) -- Line: 5; upvalues: Rodux (val), Immutable (val)
    return Rodux.createReducer(
        {clientSearchTerm = "", serverSearchTerm = "", clientTypeFilters = {}, serverTypeFilters = {}},
        {
            ClientLogAppendMessage = function(a1, a2) -- Line: 13; upvalues: Immutable (upval)
                return Immutable.JoinDictionaries(
                    a1,
                    {clientData = Immutable.Append(a1.clientData, a2.newMessage)}
                )
            end,
            ServerLogAppendMessage = function(a1, a2) -- Line: 19; upvalues: Immutable (upval)
                return Immutable.JoinDictionaries(
                    a1,
                    {serverData = Immutable.Append(a1.serverData, a2.newMessage)}
                )
            end,
            ClientLogAppendFilteredMessage = function(a1, a2) -- Line: 25; upvalues: Immutable (upval)
                return Immutable.JoinDictionaries(
                    a1,
                    {
                        clientData = Immutable.Append(a1.clientData, a2.newMessage),
                        clientDataFiltered = Immutable.Append(a1.clientDataFiltered, a2.newMessage),
                    }
                )
            end,
            ServerLogAppendFilteredMessage = function(a1, a2) -- Line: 32; upvalues: Immutable (upval)
                return Immutable.JoinDictionaries(
                    a1,
                    {
                        serverData = Immutable.Append(a1.serverData, a2.newMessage),
                        serverDataFiltered = Immutable.Append(a1.serverDataFiltered, a2.newMessage),
                    }
                )
            end,
            ClientLogSetData = function(a1, a2) -- Line: 39; upvalues: Immutable (upval)
                return Immutable.JoinDictionaries(
                    a1,
                    {clientData = a2.newData, clientDataFiltered = a2.newDataFiltered}
                )
            end,
            ServerLogSetData = function(a1, a2) -- Line: 46; upvalues: Immutable (upval)
                return Immutable.JoinDictionaries(
                    a1,
                    {serverData = a2.newData, serverDataFiltered = a2.newDataFiltered}
                )
            end,
            ClientLogUpdateSearchFilter = function(a1, a2) -- Line: 53; upvalues: Immutable (upval)
                return Immutable.JoinDictionaries(
                    a1,
                    {
                        clientSearchTerm = a2.searchTerm,
                        clientTypeFilters = Immutable.JoinDictionaries(a1.clientTypeFilters, a2.filterTypes),
                    }
                )
            end,
            ServerLogUpdateSearchFilter = function(a1, a2) -- Line: 60; upvalues: Immutable (upval)
                return Immutable.JoinDictionaries(
                    a1,
                    {
                        serverSearchTerm = a2.searchTerm,
                        serverTypeFilters = Immutable.JoinDictionaries(a1.serverTypeFilters, a2.filterTypes),
                    }
                )
            end,
        }
    )(a1, a2)
end