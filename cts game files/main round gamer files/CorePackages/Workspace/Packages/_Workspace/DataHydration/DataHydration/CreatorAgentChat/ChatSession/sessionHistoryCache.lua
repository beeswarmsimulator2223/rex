-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.CreatorAgentChat.ChatSession.sessionHistoryCache
-- Decompile time: 3.84 ms

require(script.Parent.Parent.types)

local historyPageUtils = require(script.Parent.historyPageUtils)
local constants = require(script.Parent.constants)

return {
    createSessionHistoryCache = function(a1) -- Line: 24; upvalues: constants (val), historyPageUtils (val); types: a1: number?
        local u4 = a1

        if not u4 then
            u4 = constants.getMaxCachedSessionHistories()
        end

        local u5 = {}
        local u6 = {}

        local function removeFromOrder(a1) -- Line: 29; upvalues: u6 (val); types: a1: string
            for i, j in u6 do
                if j == a1 then
                    table.remove(u6, i)
                    return
                end
            end
        end

        local function touch(a1) -- Line: 38; upvalues: removeFromOrder (val), u6 (val); types: a1: string
            removeFromOrder(a1)
            table.insert(u6, a1)
        end

        local function evictOldest() -- Line: 43; upvalues: u6 (val), u5 (val)
            local v1 = u6[1]

            if v1 == nil then
                return
            end

            table.remove(u6, 1)

            u5[v1] = nil
        end

        return {
            save = function(a1, a2)
                -- Line: 52
                -- upvalues: u5 (val), historyPageUtils (upval), removeFromOrder (val), u6 (val), u4 (val)
                -- types: a1: string, a2: table
                local v1
                u5[a1] = {
                    loadedBySequenceId = historyPageUtils.cloneHistoryBySequenceId(a2.loadedBySequenceId),
                    overlayBySequenceId = historyPageUtils.cloneHistoryBySequenceId(a2.overlayBySequenceId),
                    hasLoadedHistory = a2.hasLoadedHistory,
                    nextHistoryPageToken = a2.nextHistoryPageToken,
                    latestObservedHistorySequenceId = a2.latestObservedHistorySequenceId,
                    pendingUserMessage = a2.pendingUserMessage,
                }

                removeFromOrder(a1)
                table.insert(u6, a1)

                while true do
                    if not (u4 < #u6) then
                        break
                    end

                    v1 = u6[1]

                    if v1 ~= nil then
                        table.remove(u6, 1)

                        u5[v1] = nil
                    end
                end
            end,
            restore = function(a1)
                -- Line: 67
                -- upvalues: u5 (val), removeFromOrder (val), u6 (val), historyPageUtils (upval)
                -- types: a1: string
                local v1 = u5[a1]

                if v1 == nil then
                    return nil
                end

                removeFromOrder(a1)
                table.insert(u6, a1)

                return {
                    loadedBySequenceId = historyPageUtils.cloneHistoryBySequenceId(v1.loadedBySequenceId),
                    overlayBySequenceId = historyPageUtils.cloneHistoryBySequenceId(v1.overlayBySequenceId),
                    hasLoadedHistory = v1.hasLoadedHistory,
                    nextHistoryPageToken = v1.nextHistoryPageToken,
                    latestObservedHistorySequenceId = v1.latestObservedHistorySequenceId,
                    pendingUserMessage = v1.pendingUserMessage,
                }
            end,
        }
    end,
}