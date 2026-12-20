-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PioneerUtils.PioneerUtils.maybeLeavePioneerOnFaeDownAge
-- Decompile time: 7.30 ms

local PioneerUtils = script:FindFirstAncestor("PioneerUtils")
local Parent = PioneerUtils.Parent
local Fetch = require(Parent.Fetch)
local fetch = Fetch.fetch
local Response = Fetch.Response
local Promise = require(Parent.Promise)
local Url = (require(Parent.Http)).Url
local PioneerLeaveReason = require(PioneerUtils.PioneerLeaveReason)
local isPioneerLaunch = require(PioneerUtils.isPioneerLaunch)
local leaveExperience = require(PioneerUtils.leaveExperience)
local u30 = string.format("%s/users/authenticated/app-launch-info", Url.USERS_URL)

local function fetchIsConfirmedThirteenPlus()
    -- Line: 16
    -- upvalues: Promise (val), fetch (val), u30 (val), Response (val)
    return Promise.new(function(a1) -- Line: 17; upvalues: fetch (upval), u30 (upval), Response (upval)
        local v1 = (fetch(
            u30,
            {method = "GET"}
        )):catch(function() -- Line: 19; upvalues: Response (upval)
            return Response.error()
        end):expect()

        if not v1.ok then
            a1(false)
            return
        end

        local v2 = v1:json():catch(function() -- Line: 31
            return nil
        end):expect()
        local v3 = false

        if typeof(v2) == "table" then
            v3 = false

            if typeof(v2.ageBracket) == "number" then
                v3 = v2.ageBracket ~= 1
            end
        end

        a1(v3)
    end)
end

return function(a1, a2)
    -- Line: 47
    -- upvalues: isPioneerLaunch (val), Promise (val), fetch (val), u30 (val), Response (val), leaveExperience (val)
    -- upvalues: PioneerLeaveReason (val)
    -- types: a1: boolean, a2: function?
    local function stay() -- Line: 48; upvalues: a2 (val)
        if a2 then
            a2()
        end
    end

    if not isPioneerLaunch() then
        if a2 then
            a2()
        end

        return
    end

    if a1 then
        return (Promise.new(function(a1) -- Line: 17; upvalues: fetch (upval), u30 (upval), Response (upval)
            local v1 = (fetch(
                u30,
                {method = "GET"}
            )):catch(function() -- Line: 19; upvalues: Response (upval)
                return Response.error()
            end):expect()

            if not v1.ok then
                a1(false)
                return
            end

            local v2 = v1:json():catch(function() -- Line: 31
                return nil
            end):expect()
            local v3 = false

            if typeof(v2) == "table" then
                v3 = false

                if typeof(v2.ageBracket) == "number" then
                    v3 = v2.ageBracket ~= 1
                end
            end

            a1(v3)
        end)):andThen(function(a1)
            -- Line: 64
            -- upvalues: a2 (val), leaveExperience (upval), PioneerLeaveReason (upval)
            if not a1 then
                leaveExperience(PioneerLeaveReason.AccountUnder13)
            elseif a2 then
                a2()
            end

            return not a1
        end)
    end

    if a2 then
        a2()
    end
end