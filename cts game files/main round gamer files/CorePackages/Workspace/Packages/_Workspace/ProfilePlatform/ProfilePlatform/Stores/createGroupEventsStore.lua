-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Stores.createGroupEventsStore
-- Decompile time: 9.25 ms

local HttpService = game:GetService("HttpService")
local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local UrlBuilder = require(Parent.UrlBuilder).UrlBuilder
local Signals = require(Parent.Signals)
local HttpStore = require(Parent.HttpStore)
local FFlagLuaAppUseAppHttpStore = require(Parent.SharedFlags).FFlagLuaAppUseAppHttpStore
local InternalHttpStore = require(Parent.InternalHttpStore)

require(ProfilePlatform.Parent.GraphQLServer)

local u34 = UrlBuilder.fromString("apis:virtual-events/v1/virtual-events/groups/{id}")
local u37 = UrlBuilder.fromString("apis:virtual-events/v1/virtual-events/{eventId}/rsvps")
local FFlagEnableCommunityProfileLoadingSkeletons = require(ProfilePlatform.Flags.FFlagEnableCommunityProfileLoadingSkeletons)
local u42 = {}

return function(a1)
    -- Line: 22
    -- upvalues: InternalHttpStore (val), FFlagLuaAppUseAppHttpStore (val), HttpStore (val), Signals (val), u34 (val)
    -- upvalues: u42 (val), HttpService (val), FFlagEnableCommunityProfileLoadingSkeletons (val), u37 (val)
    -- types: a1: number
    local u9 = InternalHttpStore.GetHttpStore()

    if FFlagLuaAppUseAppHttpStore then
        local v1 = HttpStore.Instance.get()

        if v1 then
            u9 = v1
        end
    end

    local u13, u14 = Signals.createSignal(0)
    local u15 = {}
    local u19, u20 = Signals.createSignal(u15)

    local function v2(a1, a2) -- Line: 37; upvalues: u15 (ref), u20 (val)
        local v1 = table.clone(u15)
        v1[a1] = a2

        u20(v1)

        u15 = v1
    end

    local u27 = Signals.createComputed(function(a1_2)
        -- Line: 45
        -- upvalues: u13 (val), a1 (val), u34 (upval), u9 (ref)
        return u9.fetch(
            string.format("GetEvents_%d_%d", a1, (u13(a1_2))),
            {Method = "GET", Url = u34({id = a1})}
        )
    end)
    local u28 = u42
    local u29 = nil

    return {
        getEvents = Signals.createComputed(function(a1)
            -- Line: 59
            -- upvalues: u27 (val), u19 (val), HttpService (upval), u28 (ref)
            local v1 = u27(a1)(a1)
            local v2 = u19(a1)

            if v1.status ~= "Success" then
                if v1.status == "Failed" then
                    return {}
                end

                return u28
            end

            local v3 = {}
            local success, err = pcall(HttpService.JSONDecode, HttpService, v1.response.Body)

            if success and err ~= nil and err.data ~= nil then
                local v4

                for k, v in pairs(err.data) do
                    v.universeId = tostring(v.universeId)
                    v4 = v2[v.id]

                    if v4 ~= nil then
                        v.userRsvpStatus = v4
                    end

                    v3[k] = v
                end
            end

            u28 = v3

            return v3
        end),
        isLoading = if not FFlagEnableCommunityProfileLoadingSkeletons then
            nil
        else
            Signals.createComputed(function(a1) -- Line: 94; upvalues: u27 (val)
                return u27(a1)(a1).status == "Fetching"
            end),
        updateRsvpStatus = function(a1, a2)
            -- Line: 101
            -- upvalues: u37 (upval), HttpService (upval), u9 (ref), u15 (ref), u20 (val), u29 (ref), Signals (upval)
            local v1 = string.format("UpdateEventRsvpStatus_%s_%s", a1.id, a2)
            local v2 = {
                Method = "POST",
                Url = u37({eventId = a1.id}),
                Body = HttpService:JSONEncode({rsvpStatus = a2}),
                Headers = {["Content-Type"] = "application/json"},
            }
            local u23 = u9.fetch(v1, v2)
            local u26 = u15[a1.id]
            local id = a1.id
            local v3 = table.clone(u15)
            v3[id] = a2

            u20(v3)

            u15 = v3

            if u29 then
                u29()
            end

            u29 = Signals.createEffect(function(a1_2)
                -- Line: 118
                -- upvalues: u23 (val), a1 (val), u26 (val), u15 (upval), u20 (upval)
                if u23(a1_2).status == "Failed" then
                    local id = a1.id
                    local v1 = table.clone(u15)
                    v1[id] = u26

                    u20(v1)

                    u15 = v1
                end
            end)

            return u23
        end,
        refetch = function() -- Line: 129; upvalues: u14 (val), u20 (val)
            u14(function(a1) -- Line: 131
                return a1 + 1
            end)

            u20(function(a1) -- Line: 135
                return {}
            end)
        end,
    }
end