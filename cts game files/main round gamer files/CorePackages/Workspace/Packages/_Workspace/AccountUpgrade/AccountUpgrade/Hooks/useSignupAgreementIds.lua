-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AccountUpgrade.AccountUpgrade.Hooks.useSignupAgreementIds
-- Decompile time: 7.29 ms

local AccountUpgrade = script:FindFirstAncestor("AccountUpgrade")
local Parent = AccountUpgrade.Parent
local React = require(Parent.React)
local Promise = require(Parent.Promise)
local FetchSignupUserAgreements = require(Parent.UserAgreements).FetchSignupUserAgreements
local useRoactService = require(Parent.RobloxAppHooks).useRoactService
local RoactNetworking = require(Parent.RoactServiceTags).RoactNetworking
local RoactAnalytics = require(Parent.RoactServiceTags).RoactAnalytics
local u32 = (require(AccountUpgrade.Flags.FIntAccountUpgradeAgreementIdsSubmitWaitMs)) / 1000

local function toAgreementIds(a1) -- Line: 20; types: a1: table?
    local id

    if a1 == nil then
        return nil
    end

    local v1 = {}

    for i, j in a1 do
        id = j.id

        if type(id) == "string" and id ~= "" then
            table.insert(v1, id)
        end
    end

    if #v1 == 0 then
        return nil
    end

    return v1
end

local function resolveNil() -- Line: 38
    return nil
end

return function(a1)
    -- Line: 42
    -- upvalues: useRoactService (val), RoactNetworking (val), RoactAnalytics (val), React (val), Promise (val)
    -- upvalues: FetchSignupUserAgreements (val), toAgreementIds (val), resolveNil (val), u32 (val)
    -- types: a1: boolean
    local u3 = useRoactService(RoactNetworking)
    local u6 = useRoactService(RoactAnalytics)
    local u10 = React.useRef(nil)
    local v1 = {a1, u3, u6}
    local u18 = React.useCallback(
        function()
            -- Line: 47
            -- upvalues: a1 (val), Promise (upval), u10 (val), FetchSignupUserAgreements (upval), u3 (val), u6 (val)
            -- upvalues: toAgreementIds (upval), resolveNil (upval), u32 (upval)
            if not a1 then
                return Promise.resolve(nil)
            end

            local current = u10.current

            if not current then
                current = ((Promise.try(FetchSignupUserAgreements, u3, u6)):andThen(toAgreementIds)):catch(resolveNil)
            end

            if u10.current == nil then
                u10.current = current
                current:andThen(function(a1) -- Line: 57; upvalues: u10 (upval); types: a1: table?
                    if a1 == nil then
                        u10.current = nil
                    end
                end)
            end

            return Promise.new(function(a1) -- Line: 64; upvalues: current (val), Promise (upval), u32 (upval)
                current:andThen(a1)

                local v1 = u32
                ;(Promise.delay(v1)):andThen(function() -- Line: 66; upvalues: a1 (val)
                    a1(nil)
                end)
            end)
        end,
        v1
    )
    local v2 = {a1, u18}

    React.useEffect(
        function() -- Line: 72; upvalues: a1 (val), u18 (val)
            if a1 then
                u18()
            end
        end,
        v2
    )

    return u18
end