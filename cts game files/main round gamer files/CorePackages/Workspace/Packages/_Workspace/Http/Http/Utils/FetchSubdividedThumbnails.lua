-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Http.Http.Utils.FetchSubdividedThumbnails
-- Decompile time: 7.77 ms

local Http = script:FindFirstAncestor("Http")
local Parent = Http.Parent
local Thumbnail = require(Http.Models).Thumbnail
local PerformFetch = require(Http.PerformFetch)
local ArgCheck = require(Parent.ArgCheck)
local Promise = require(Parent.Promise)
local Result = require(Parent.Result)
local tutils = require(Parent.tutils)
local u36 = math.max(0, (tonumber((settings():GetFVariable("LuaAppNonFinalThumbnailMaxRetries")))) or 0)
local u48 = math.max(0, (tonumber((settings():GetFVariable("LuaAppThumbnailsApiRetryTimeMultiplier")))) or 0)
local u49 = {}

function u49._fetchIcons(a1, a2, a3, a4, a5, a6, a7, a8)
    -- Line: 20
    -- upvalues: Result (val), Thumbnail (val), Promise (val)
    local function keyMapperForCurrentRequestNameAndSize(a1) -- Line: 30; upvalues: a5 (val), a6 (val), a4 (val)
        return a5({targetId = a1, requestName = a6, iconSize = a4})
    end

    local function getTableOfFailedResults(a1) -- Line: 38; upvalues: a5 (val), a6 (val), a4 (val), Result (upval)
        local v1
        local v2 = {}

        for k, v in pairs(a1) do
            v1 = a5({targetId = v, requestName = a6, iconSize = a4})
            v2[v1] = (Result.new(
                false,
                {targetId = v}
            ))
        end

        return v2
    end

    return (a7(a2, a3, a4)):andThen(
        function(a1_2)
            -- Line: 49
            -- upvalues: getTableOfFailedResults (val), a3 (val), Thumbnail (upval), a4 (val), a5 (val), a6 (val)
            -- upvalues: Result (upval), a1 (val), a8 (val), Promise (upval)
            local v1 = getTableOfFailedResults(a3)
            local v2 = {}
            local responseBody = a1_2 and a1_2.responseBody and a1_2.responseBody.data

            if typeof(responseBody) == "table" then
                local v3, v4, v5

                for k, v in pairs(responseBody) do
                    if Thumbnail.isCompleteThumbnailData(v) then
                        v5 = tostring(v.targetId)
                        v3 = false

                        if Thumbnail.checkStateIsFinal(v.state) then
                            v2[v5] = (Thumbnail.fromThumbnailData(v, a4))
                            v3 = true
                        end

                        v4 = a5({targetId = v5, requestName = a6, iconSize = a4})
                        v1[v4] = (Result.new(v3, v))
                    end
                end
            end

            a1:dispatch((a8(v2)))

            return Promise.resolve(v1)
        end,
        function(a1) -- Line: 69; upvalues: getTableOfFailedResults (val), a3 (val), Promise (upval)
            return Promise.resolve((getTableOfFailedResults(a3)))
        end
    )
end

function u49._fetch(a1, a2, a3, a4, a5, a6, a7, a8)
    -- Line: 75
    -- upvalues: u49 (val), u36 (ref), u48 (ref), Thumbnail (val), tutils (val), Promise (val)
    return (u49._fetchIcons(a1, a2, a3, a4, a5, a6, a7, a8)):andThen(function(a1_2)
        -- Line: 95
        -- upvalues: u36 (upval), u48 (upval), Thumbnail (upval), tutils (upval), Promise (upval), u49 (upval), a1 (val)
        -- upvalues: a2 (val), a3 (val), a4 (val), a5 (val), a6 (val), a7 (val), a8 (val)
        local retry
        local u1 = {}
        local u2 = a1_2

        if _G.__TESTEZ_RUNNING_TEST__ then
            u36 = 1
            u48 = 0.001
        end

        function retry(a1_2)
            -- Line: 104
            -- upvalues: u2 (ref), Thumbnail (upval), u1 (val), tutils (upval), Promise (upval), u48 (upval)
            -- upvalues: u49 (upval), a1 (upval), a2 (upval), a3 (upval), a4 (upval), a5 (upval), a6 (upval), a7 (upval)
            -- upvalues: a8 (upval), retry (val)
            local v1, v2
            local v3 = {}

            for k, v in pairs(u2) do
                v1, v2 = v:unwrap()

                if not v1 or not Thumbnail.checkStateIsFinal(v2.state) then
                    table.insert(v3, v2)
                else
                    u1[k] = v
                end
            end

            if tutils.fieldCount(v3) == 0 then
                return Promise.resolve(u1)
            end

            return ((Promise.new(function(a1, a2) -- Line: 122; upvalues: u48 (upval), a1_2 (val)
                coroutine.wrap(function() -- Line: 123; upvalues: u48 (upval), a1_2 (upval), a1 (val)
                    wait(u48 * math.pow(2, a1_2 - 1))
                    a1()
                end)()
            end)):andThen(function()
                -- Line: 130
                -- upvalues: u49 (upval), a1 (upval), a2 (upval), a3 (upval), a4 (upval), a5 (upval), a6 (upval)
                -- upvalues: a7 (upval), a8 (upval)
                return u49._fetchIcons(a1, a2, a3, a4, a5, a6, a7, a8)
            end)):andThen(function(a1)
                -- Line: 142
                -- upvalues: u2 (upval), a1_2 (val), retry (upval), Promise (upval), u1 (upval)
                u2 = a1

                if a1_2 > 1 then
                    return retry(a1_2 - 1)
                end

                return Promise.resolve(u1)
            end)
        end

        return (retry(u36))
    end)
end

function u49.Fetch(a1, a2, a3, a4, a5, a6) -- Line: 156; upvalues: ArgCheck (val), u49 (val), PerformFetch (val)
    ArgCheck.isType(a2, "table", "requests")
    ArgCheck.isType(a4, "string", "requestName")
    ArgCheck.isNonNegativeNumber(#a2, "requests count")

    u49.KeyMapper = a3

    return PerformFetch.Batch(
        a2,
        a3,
        function(a1_2, a2) -- Line: 162; upvalues: u49 (upval), a1 (val), a3 (val), a4 (val), a5 (val), a6 (val)
            local targetId
            local v1 = {}
            local iconSize = nil

            for i, v in ipairs(a2) do
                targetId = v.targetId
                iconSize = v.iconSize

                table.insert(v1, targetId)
            end

            return u49._fetch(a1_2, a1, v1, iconSize, a3, a4, a5, a6)
        end
    )
end

return u49