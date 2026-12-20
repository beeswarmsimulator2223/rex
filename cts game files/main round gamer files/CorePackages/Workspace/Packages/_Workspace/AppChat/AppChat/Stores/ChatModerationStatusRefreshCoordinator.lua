-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Stores.ChatModerationStatusRefreshCoordinator
-- Decompile time: 5.60 ms

local Parent = script:FindFirstAncestor("AppChat").Parent
require(Parent.LuauPolyfill)

local Promise = require(Parent.Promise)
local u12 = {}
local u13 = false
local u14 = 0
local u15 = nil

local function completeRequest() -- Line: 30; upvalues: u13 (ref), u15 (ref)
    u13 = false
    u15()
end

function u15() -- Line: 40; upvalues: u13 (ref), u12 (val), u15 (ref), Promise (val)
    if u13 then
        return
    end

    local v1 = table.remove(u12, 1)

    while v1 do
        if not v1.owner.cancelled then
            break
        end

        v1.resolve(nil)

        v1 = table.remove(u12, 1)
    end

    if not v1 then
        return
    end

    local u17 = v1
    u13 = true

    Promise.try(u17.request):andThen(
        function(a1) -- Line: 58; upvalues: u17 (val), u13 (upval), u15 (upval)
            u17.resolve(a1)

            u13 = false
            u15()
        end,
        function(a1) -- Line: 63; upvalues: u17 (val), u13 (upval), u15 (upval)
            u17.reject(a1)

            u13 = false
            u15()
        end
    )
end

return {
    createOwner = function() -- Line: 77
        return {cancelled = false}
    end,
    cancelOwner = function(a1) -- Line: 82; types: a1: table
        a1.cancelled = true
    end,
    enqueue = function(a1, a2)
        -- Line: 85
        -- upvalues: u14 (ref), Promise (val), u12 (val), u15 (ref)
        -- types: a1: table, a2: function
        u14 = u14 + 1
        return {
            generation = u14,
            promise = Promise.new(function(a1_2, a2_2)
                -- Line: 89
                -- upvalues: u12 (upval), a1 (val), a2 (val), u15 (upval)
                -- types: a1_2: function, a2_2: function
                table.insert(
                    u12,
                    {owner = a1, request = a2, resolve = a1_2, reject = a2_2}
                )

                u15()
            end),
        }
    end,
    isLatestGeneration = function(a1) -- Line: 105; upvalues: u14 (ref); types: a1: number
        return a1 == u14
    end,
}