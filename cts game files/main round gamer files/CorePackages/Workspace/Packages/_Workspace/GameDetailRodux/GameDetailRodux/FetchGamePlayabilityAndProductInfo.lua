-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GameDetailRodux.GameDetailRodux.FetchGamePlayabilityAndProductInfo
-- Decompile time: 4.16 ms

local Parent = script:FindFirstAncestor("GameDetailRodux").Parent
local Promise = require(Parent.Promise)
local PlayabilityStatusEnum = require(Parent.DiscoveryTypes).PlayabilityStatusEnum
local ApiFetchPlayabilityStatus = require(Parent.PlayabilityRodux).PlayabilityStatus.ApiFetchPlayabilityStatus
local PerformFetch = require(Parent.Http).PerformFetch
local FetchGamesProductInfo = (require(Parent.GameProductInfoRodux)).FetchGamesProductInfo

return {
    KeyMapper = function(a1) -- Line: 9
        return "luaapp.playability-and-productinfo." .. a1
    end,
    Fetch = function(a1, a2)
        -- Line: 17
        -- upvalues: PerformFetch (val), ApiFetchPlayabilityStatus (val), PlayabilityStatusEnum (val)
        -- upvalues: FetchGamesProductInfo (val), Promise (val)
        assert(type(a2) == "string", "FetchPlayabilityAndProductInfo thunk expects universeId to be a string")
        return PerformFetch.Single(
            "luaapp.playability-and-productinfo." .. a2,
            function(a1_2)
                -- Line: 20
                -- upvalues: ApiFetchPlayabilityStatus (upval), a1 (val), a2 (val), PlayabilityStatusEnum (upval)
                -- upvalues: FetchGamesProductInfo (upval), Promise (upval)
                return (a1_2:dispatch(
                    (ApiFetchPlayabilityStatus.Fetch(
                        a1,
                        {a2}
                    ))
                )):andThen(function(a1_3)
                    -- Line: 23
                    -- upvalues: ApiFetchPlayabilityStatus (upval), a2 (upval), a1_2 (val)
                    -- upvalues: PlayabilityStatusEnum (upval), FetchGamesProductInfo (upval), a1 (upval)
                    -- upvalues: Promise (upval)
                    if not (a1_3[ApiFetchPlayabilityStatus.KeyMapper(a2)]:unwrap()) then
                        return Promise.reject()
                    end

                    local u16 = a1_2:getState().PlayabilityStatus[a2]

                    if u16.isPlayable ~= false then
                        return Promise.resolve(u16.playabilityStatus)
                    end

                    if u16.playabilityStatus ~= PlayabilityStatusEnum.PurchaseRequired
                        and u16.playabilityStatus ~= PlayabilityStatusEnum.FiatPurchaseRequired then
                        return Promise.resolve(u16.playabilityStatus)
                    end

                    return (a1_2:dispatch(
                        (FetchGamesProductInfo.Fetch(
                            a1,
                            {a2}
                        ))
                    )):andThen(function(a1)
                        -- Line: 39
                        -- upvalues: FetchGamesProductInfo (upval), a2 (upval), Promise (upval), u16 (val)
                        if (a1[FetchGamesProductInfo.KeyMapper(a2)]:unwrap()) then
                            return Promise.resolve(u16.playabilityStatus)
                        end

                        return Promise.reject()
                    end)
                end)
            end
        )
    end,
    GetFetchingStatus = function(a1, a2) -- Line: 59; upvalues: PerformFetch (val)
        return PerformFetch.GetStatus(a1, "luaapp.playability-and-productinfo." .. a2)
    end,
}