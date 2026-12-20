-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Groups.Groups.Common.refreshSduiPage
-- Decompile time: 4.08 ms

local Groups = script:FindFirstAncestor("Groups")
local Parent = Groups.Parent
local Promise = require(Parent.Promise)

require(Parent.SduiSharedUtilities)
require(Parent.Signals)
require(Groups.Common.getGroupSduiPageConfig)

local sidebarChangeCounts = require(Groups.Common.sidebarChangeCounts)
require(Groups.Common.Types)

return function(a1, a2, a3, a4, a5)
    -- Line: 20
    -- upvalues: sidebarChangeCounts (val), Promise (val)
    -- types: a2: boolean?, a4: number?
    local v1, v2

    local function read() -- Line: 27; upvalues: a3 (val), sidebarChangeCounts (upval), a1 (val), a4 (val), a5 (val)
        if a3 then
            return sidebarChangeCounts.fetchCounted(a1, a3, true, a4, a5)
        end

        return sidebarChangeCounts.fetchRefresh(a1, a5)
    end

    if not a3 then
        v1, v2 = sidebarChangeCounts.fetchRefresh(a1, a5)
    else
        v1, v2 = sidebarChangeCounts.fetchCounted(a1, a3, true, a4, a5)
    end

    local v3 = v1

    if v2 then
        local function readAgainIfOutdated()
            -- Line: 35
            -- upvalues: Promise (upval), a2 (val), sidebarChangeCounts (upval), a1 (val), a3 (val), a4 (val), a5 (val)
            return Promise.defer(function(a1_2)
                -- Line: 36
                -- upvalues: a2 (upval), sidebarChangeCounts (upval), a1 (upval), a3 (upval), a4 (upval), a5 (upval)
                a1_2(if a2 then if not a3 then sidebarChangeCounts.fetchRefresh(a1, a5) else sidebarChangeCounts.fetchCounted(a1, a3, true, a4, a5) else if not sidebarChangeCounts.isOutdated(a1.configKey) then nil else if not a3 then sidebarChangeCounts.fetchRefresh(a1, a5) else sidebarChangeCounts.fetchCounted(a1, a3, true, a4, a5))
            end)
        end

        v3 = v3:andThen(readAgainIfOutdated, readAgainIfOutdated)
    end

    return v3:catch(function() -- Line: 42
    end)
end