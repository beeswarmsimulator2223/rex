-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.VrCommon.VrCommon.webtask.openWebTask
-- Decompile time: 9.75 ms

local RunService = game:GetService("RunService")
local Parent = script:FindFirstAncestor("VrCommon").Parent
local Parent_2 = script.Parent
local LinkingProtocol = require(Parent.LinkingProtocol).LinkingProtocol

require(Parent.LuauPolyfill)

local Promise = require(Parent.Promise)
local WebTaskCounters = require(Parent_2.WebTaskCounters)
local WebTaskPage = require(Parent_2.WebTaskPage)
local buildLoginRedirectUrl = require(Parent_2.buildLoginRedirectUrl)
local buildWebTaskUri = require(Parent_2.buildWebTaskUri)
local fetchAuthTicket = require(Parent_2.fetchAuthTicket)
local getLocalUserId = require(Parent_2.getLocalUserId)
local isAvailable = require(Parent_2.isAvailable)
local u44 = {VRSettings = true}
local u45 = nil

local function isStudio() -- Line: 58; upvalues: RunService (val)
    return RunService:IsStudio()
end

local u47 = {}

local function isTimeout(a1) -- Line: 64; upvalues: u47 (val)
    return a1 == u47
end

local function withTimeout(a1, a2, a3)
    -- Line: 69
    -- upvalues: Promise (val), u47 (val)
    -- types: a2: number, a3: function
    local race = Promise.race
    local v1 = {}
    local v2 = a3(a2)
    v1[1] = a1
    v1[2] = v2:andThen(function() -- Line: 72; upvalues: Promise (upval), u47 (upval)
        return Promise.reject(u47)
    end)

    return race(v1)
end

return function(a1, a2, a3)
    -- Line: 80
    -- upvalues: u45 (ref), Promise (val), WebTaskCounters (val), getLocalUserId (val), u44 (val), WebTaskPage (val)
    -- upvalues: isAvailable (val), isStudio (val), LinkingProtocol (val), fetchAuthTicket (val), withTimeout (val)
    -- upvalues: buildWebTaskUri (val), buildLoginRedirectUrl (val), u47 (val)
    -- types: a2: table, a3: table?
    local counters, delay, getUserId, linking

    if u45 ~= nil then
        return Promise.resolve("Ignored")
    end

    if not a3 then
        counters = WebTaskCounters.default
    else
        counters = a3.counters

        if not counters then
            counters = WebTaskCounters.default
        end
    end

    if not a3 then
        getUserId = getLocalUserId
    else
        getUserId = a3.getUserId

        if not getUserId then
            getUserId = getLocalUserId
        end
    end

    local source = if not a2 then
        "Unknown"
    else
        if not u44[a2.source] then "Unknown" else a2.source
    local u33 = WebTaskPage.getReturnPath(a1)
    local u35 = if not u33 then "Unknown" else a1

    counters.track("Requested", source, u35)

    local function fail(a1) -- Line: 93; upvalues: counters (val), source (val), u35 (val)
        counters.track("Failed", source, u35, a1)
        return "Failed"
    end

    if u33 == nil then
        local resolve = Promise.resolve
        counters.track("Failed", source, u35, "UnknownPage")

        return resolve("Failed")
    end

    if not (a3 and a3.isAvailable or isAvailable)() then
        local resolve_2 = Promise.resolve
        counters.track("Failed", source, u35, "Unavailable")

        return resolve_2("Failed")
    end

    if (a3 and a3.isStudio or isStudio)() then
        local resolve_3 = Promise.resolve
        counters.track("Failed", source, u35, "Studio")

        return resolve_3("Failed")
    end

    local u118 = getUserId()

    if u118 == nil then
        local resolve_4 = Promise.resolve
        counters.track("Failed", source, u35, "NoUser")

        return resolve_4("Failed")
    end

    if not a3 then
        linking = LinkingProtocol.default
    else
        linking = a3.linking

        if not linking then
            linking = LinkingProtocol.default
        end
    end

    local fetchAuthTicket_2 = a3 and a3.fetchAuthTicket or fetchAuthTicket
    local u138 = {}
    u45 = u138
    local u139 = false

    local function release() -- Line: 120; upvalues: u139 (ref), u45 (upval), u138 (val)
        if not u139 and u45 == u138 then
            u45 = nil
        end
    end

    local function releaseAfterNativeOpen() -- Line: 125; upvalues: u139 (ref), u45 (upval), u138 (val)
        u139 = false

        if not u139 and u45 == u138 then
            u45 = nil
        end
    end

    if not a3 then
        delay = Promise.delay
    else
        delay = a3.delay

        if not delay then
            delay = Promise.delay
        end
    end

    local v1 = (((withTimeout(Promise.try(fetchAuthTicket_2), 10, delay)):andThen(
        function(a1_2)
            -- Line: 132
            -- upvalues: getUserId (val), u118 (val), counters (val), source (val), u35 (val), buildWebTaskUri (upval)
            -- upvalues: buildLoginRedirectUrl (upval), u33 (val), u139 (ref), Promise (upval), linking (val)
            -- upvalues: releaseAfterNativeOpen (val), delay (val), withTimeout (upval), a1 (val), u47 (upval)
            -- types: a1_2: string
            if getUserId() ~= u118 then
                counters.track("Failed", source, u35, "UserChanged")
                return "Failed"
            end

            local u18 = buildWebTaskUri(buildLoginRedirectUrl(u33, a1_2, u118))
            u139 = true
            local v1 = Promise.try(function() -- Line: 139; upvalues: linking (upval), u18 (val)
                return linking:openURL(u18)
            end)

            v1:finally(releaseAfterNativeOpen)
            delay(60):andThen(releaseAfterNativeOpen)

            return (withTimeout(v1, 10, delay)):andThen(
                function(a1_2)
                    -- Line: 146
                    -- upvalues: u139 (upval), counters (upval), source (upval), u35 (upval), a1 (upval)
                    -- types: a1_2: boolean
                    u139 = false

                    if a1_2 ~= true then
                        counters.track("Failed", source, u35, "OpenFailed")
                        return "Failed"
                    end

                    counters.track("Opened", source, a1)

                    return "Opened"
                end,
                function(a1_2)
                    -- Line: 154
                    -- upvalues: u47 (upval), counters (upval), source (upval), a1 (upval), u139 (upval), u35 (upval)
                    if a1_2 == u47 then
                        counters.track("OpenUnconfirmed", source, a1)
                        return "Ignored"
                    end

                    u139 = false
                    counters.track("Failed", source, u35, "OpenFailed")

                    return "Failed"
                end
            )
        end,
        function(a1) -- Line: 163; upvalues: u47 (upval), counters (val), source (val), u35 (val)
            counters.track("Failed", source, u35, if not (a1 == u47) then "TicketFailed" else "Timeout")
            return "Failed"
        end
    )):catch(function() -- Line: 166; upvalues: counters (val), source (val), u35 (val)
        counters.track("Failed", source, u35, "OpenFailed")
        return "Failed"
    end)):andThen(function(a1) -- Line: 169; upvalues: u139 (ref), u45 (upval), u138 (val); types: a1: string
        if not u139 and u45 == u138 then
            u45 = nil
        end

        return a1
    end)
    v1:finally(release)

    return v1
end