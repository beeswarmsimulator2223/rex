-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.DeveloperSubscription.createDeveloperSubscriptionStore
-- Decompile time: 50.66 ms

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent

require(Parent.HttpClient)

local StatusCodes = require(Parent.Http).StatusCodes
local Promise = require(Parent.Promise)
local createSingleEntityResolver = require(DataHydration.createSingleEntityResolver)
local FFlagDataHydrationPreserveIncompleteCatalogResults = require(DataHydration.Flags.FFlagDataHydrationPreserveIncompleteCatalogResults)
local FFlagBuildExperienceMonetizationManageKinds = require(DataHydration.Flags.FFlagBuildExperienceMonetizationManageKinds)
local DataHydrationUtils = require(DataHydration.DataHydrationUtils)
local fetchDeveloperSubscription = require(script.Parent.fetchDeveloperSubscription)
local DeveloperSubscriptionTypes = require(script.Parent.DeveloperSubscriptionTypes)
local u42 = table.freeze({errorMessage = "The local user changed while the Developer Subscription request was running"})

return function(a1)
    -- Line: 40
    -- upvalues: DataHydrationUtils (val), fetchDeveloperSubscription (val)
    -- upvalues: FFlagDataHydrationPreserveIncompleteCatalogResults (val), Promise (val)
    -- upvalues: createSingleEntityResolver (val), u42 (val), FFlagBuildExperienceMonetizationManageKinds (val)
    -- upvalues: StatusCodes (val), DeveloperSubscriptionTypes (val)
    -- types: a1: table?
    local v1 = a1 or {}
    local u3 = {network = v1.network, baseUrl = v1.baseUrl}
    local getLocalPlayerUserId = v1.getLocalPlayerUserId

    if not getLocalPlayerUserId then
        getLocalPlayerUserId = DataHydrationUtils.getLocalPlayerUserId
    end

    local observeLocalPlayerUserId = v1.observeLocalPlayerUserId
        or DataHydrationUtils.observeLocalPlayerUserId
    local u14 = 0
    local u15 = false
    local v2 = {
        cache = if not FFlagDataHydrationPreserveIncompleteCatalogResults then
            nil
        else
            {
                ttlSecondsForItem = function(a1) -- Line: 69
                    if a1.isIncomplete then
                        return 60
                    end

                    return nil
                end,
            },
        resolver = {replaceItems = true},
    }
    local u31 = createSingleEntityResolver(
        function(a1)
            -- Line: 49
            -- upvalues: fetchDeveloperSubscription (upval), u3 (val)
            -- upvalues: FFlagDataHydrationPreserveIncompleteCatalogResults (upval), Promise (upval)
            -- types: a1: number
            local v1 = fetchDeveloperSubscription.list(a1, u3)

            if not FFlagDataHydrationPreserveIncompleteCatalogResults then
                return v1
            end

            return v1:catch(function(a1) -- Line: 54; upvalues: Promise (upval)
                if typeof(a1) == "table" and a1.code == "IncompleteDeveloperSubscriptionList" then
                    return {
                        isIncomplete = true,
                        developerSubscriptions = a1.developerSubscriptions,
                        nextCursor = a1.nextCursor,
                    }
                end

                return Promise.reject(a1)
            end)
        end,
        v2
    )
    local u37 = observeLocalPlayerUserId(function() -- Line: 79; upvalues: u14 (ref)
        u14 = u14 + 1
    end)

    local function verificationError(a1, a2, a3, a4) -- Line: 91; types: a1: string?, a2: string
        return {
            outcome = "unverified",
            errorMessage = (("The Developer Subscription request could not be confirmed: %*. "):format(a2))
                .. "Do not automatically retry the write; inspect existing subscriptions first.",
            subscription = a3 or (if a1 == nil then nil else {id = a1}),
            cause = a4,
        }
    end

    local function failedError(a1, a2, a3) -- Line: 106; types: a1: string?, a2: string
        return {
            outcome = "failed",
            errorMessage = ("The Developer Subscription request was rejected: %*."):format(a2),
            subscription = if a1 == nil then nil else {id = a1},
            cause = a3,
        }
    end

    local function captureMutationToken() -- Line: 119; upvalues: getLocalPlayerUserId (val), u14 (ref)
        local v1 = getLocalPlayerUserId()

        if v1 == nil then
            return nil,
                {
                    outcome = "failed",
                    errorMessage = "The Developer Subscription request was rejected: a signed-in local user is required.",
                }
        end

        return {generation = u14, userId = v1}, nil
    end

    local function isTokenCurrent(a1)
        -- Line: 130
        -- upvalues: u15 (ref), u14 (ref), getLocalPlayerUserId (val)
        -- types: a1: table
        local v1 = not u15

        if v1 then
            v1 = false

            if a1.generation == u14 then
                v1 = a1.userId == getLocalPlayerUserId()
            end
        end

        return v1
    end

    local function currentTokenError(a1)
        -- Line: 134
        -- upvalues: u15 (ref), u14 (ref), getLocalPlayerUserId (val), u42 (upval)
        -- types: a1: table
        local v1 = not u15

        if v1 then
            v1 = false

            if a1.generation == u14 then
                v1 = a1.userId == getLocalPlayerUserId()
            end
        end

        if not v1 then
            return u42
        end

        return nil
    end

    local function refreshInventory(a1)
        -- Line: 141
        -- upvalues: u15 (ref), FFlagBuildExperienceMonetizationManageKinds (upval), u31 (val)
        -- types: a1: number
        if not u15 then
            if FFlagBuildExperienceMonetizationManageKinds then
                u31.refetch(a1)
                return
            end

            u31.clear()
            u31.fetch(a1)
        end
    end

    local function mutationResult(a1, a2)
        -- Line: 152
        -- upvalues: Promise (upval), failedError (val), StatusCodes (upval)
        -- types: a2: string?
        return a1:andThen(
            function(a1) -- Line: 156; upvalues: Promise (upval), failedError (upval), a2 (val)
                if not a1.success then
                    return Promise.reject((failedError(a2, ("the service returned failureReason %*"):format((tostring(a1.failureReason))), a1)))
                end

                return assert(a1.subscription, "A successful Developer Subscription mutation must return its identity")
            end,
            function(a1) -- Line: 170; upvalues: StatusCodes (upval), Promise (upval), failedError (upval), a2 (val)
                if typeof(a1) == "table" and a1.responseCode ~= nil then
                    local responseCode = a1.responseCode

                    if StatusCodes.BAD_REQUEST <= responseCode
                        and a1.responseCode < StatusCodes.INTERNAL_SERVER_ERROR
                        and a1.responseCode ~= StatusCodes.REQUEST_TIMEOUT then
                        return Promise.reject((failedError(a2, a1.errorMessage or "the service rejected the write", a1)))
                    end
                end

                return Promise.reject({
                    outcome = "unverified",
                    errorMessage = "The Developer Subscription request could not be confirmed: the write outcome is unknown. Do not automatically retry the write; inspect existing subscriptions first.",
                    subscription = if a2 == nil then nil else {id = a2},
                    cause = a1,
                })
            end
        )
    end

    local function verifyRead(a1, a2, a3, a4, a5)
        -- Line: 186
        -- upvalues: u15 (ref), u14 (ref), getLocalPlayerUserId (val), u42 (upval), Promise (upval)
        -- types: a1: table, a2: function, a3: function, a4: string, a5: string
        local v1
        local v2 = not u15

        if v2 then
            v2 = false

            if a1.generation == u14 then
                v2 = a1.userId == getLocalPlayerUserId()
            end
        end

        if (if v2 then nil else u42) == nil then
            return (a2()):andThen(
                function(a1_2)
                    -- Line: 199
                    -- upvalues: a1 (val), u15 (upval), u14 (upval), getLocalPlayerUserId (upval), u42 (upval)
                    -- upvalues: Promise (upval), a5 (val), a3 (val), a4 (val)
                    local v1 = not u15

                    if v1 then
                        v1 = false

                        if a1.generation == u14 then
                            v1 = a1.userId == getLocalPlayerUserId()
                        end
                    end

                    local v2 = if v1 then nil else u42

                    if v2 ~= nil then
                        return Promise.reject({
                            outcome = "unverified",
                            errorMessage = "The Developer Subscription request could not be confirmed: the local user changed during readback. Do not automatically retry the write; inspect existing subscriptions first.",
                            subscription = if a5 == nil then nil else {id = a5},
                            cause = v2,
                        })
                    end

                    if a3(a1_2) then
                        return a1_2
                    end

                    return Promise.reject({
                        outcome = "unverified",
                        errorMessage = (("The Developer Subscription request could not be confirmed: %*. "):format(a4))
                            .. "Do not automatically retry the write; inspect existing subscriptions first.",
                        subscription = a1_2 or (if a5 == nil then nil else {id = a5}),
                    })
                end,
                function(a1_2)
                    -- Line: 210
                    -- upvalues: u42 (upval), a1 (val), u15 (upval), u14 (upval), getLocalPlayerUserId (upval)
                    -- upvalues: Promise (upval), a5 (val), a4 (val)
                    if a1_2 ~= u42 then
                        local v1 = not u15

                        if v1 then
                            v1 = false

                            if a1.generation == u14 then
                                v1 = a1.userId == getLocalPlayerUserId()
                            end
                        end

                        if (if v1 then nil else u42) == nil then
                            return Promise.reject({
                                outcome = "unverified",
                                errorMessage = (("The Developer Subscription request could not be confirmed: %*. "):format(a4))
                                    .. "Do not automatically retry the write; inspect existing subscriptions first.",
                                subscription = if a5 == nil then nil else {id = a5},
                                cause = a1_2,
                            })
                        end
                    end

                    return Promise.reject({
                        outcome = "unverified",
                        errorMessage = "The Developer Subscription request could not be confirmed: the local user changed during readback. Do not automatically retry the write; inspect existing subscriptions first.",
                        subscription = if a5 == nil then nil else {id = a5},
                        cause = a1_2,
                    })
                end
            )
        end

        return Promise.reject({
            outcome = "unverified",
            errorMessage = "The Developer Subscription request could not be confirmed: the local user changed during readback. Do not automatically retry the write; inspect existing subscriptions first.",
            subscription = if a5 == nil then nil else {id = a5},
            cause = v1,
        })
    end

    local function tokenBoundGet(a1, a2, a3)
        -- Line: 220
        -- upvalues: u15 (ref), u14 (ref), getLocalPlayerUserId (val), u42 (upval), Promise (upval)
        -- upvalues: fetchDeveloperSubscription (upval), u3 (val)
        -- types: a1: table, a2: number, a3: string
        local v1 = not u15

        if v1 then
            v1 = false

            if a1.generation == u14 then
                v1 = a1.userId == getLocalPlayerUserId()
            end
        end

        local v2 = if v1 then nil else u42

        if v2 ~= nil then
            return Promise.reject(v2)
        end

        return (fetchDeveloperSubscription.get(a2, a3, u3)):andThen(function(a1_2)
            -- Line: 229
            -- upvalues: a1 (val), u15 (upval), u14 (upval), getLocalPlayerUserId (upval), u42 (upval), Promise (upval)
            local v1 = not u15

            if v1 then
                v1 = false

                if a1.generation == u14 then
                    v1 = a1.userId == getLocalPlayerUserId()
                end
            end

            local v2 = if v1 then nil else u42

            if v2 ~= nil then
                return (Promise.reject(v2))
            end

            return a1_2
        end)
    end

    local function withMutationPreflight(a1, a2, a3)
        -- Line: 235
        -- upvalues: getLocalPlayerUserId (val), u14 (ref), Promise (upval), tokenBoundGet (val), u15 (ref), u42 (upval)
        -- upvalues: failedError (val)
        -- types: a1: number, a2: string, a3: function
        local u7, v1
        local v2 = getLocalPlayerUserId()

        if v2 ~= nil then
            u7 = {generation = u14, userId = v2}
            v1 = nil
        else
            u7 = nil
            v1 = {
                outcome = "failed",
                errorMessage = "The Developer Subscription request was rejected: a signed-in local user is required.",
            }
        end

        if u7 == nil then
            return Promise.reject(v1)
        end

        return (tokenBoundGet(u7, a1, a2)):andThen(
            function(a1)
                -- Line: 244
                -- upvalues: u7 (val), u15 (upval), u14 (upval), getLocalPlayerUserId (upval), u42 (upval)
                -- upvalues: Promise (upval), failedError (upval), a2 (val), a3 (val)
                local v1 = not u15

                if v1 then
                    v1 = false

                    if u7.generation == u14 then
                        v1 = u7.userId == getLocalPlayerUserId()
                    end
                end

                local v2 = if v1 then nil else u42

                if v2 ~= nil then
                    return Promise.reject((failedError(a2, v2.errorMessage, v2)))
                end

                return a3(u7, a1)
            end,
            function(a1) -- Line: 250; upvalues: Promise (upval), failedError (upval), a2 (val)
                return Promise.reject((failedError(a2, if typeof(a1) ~= "table" then "the subscription could not be read before the write" else if typeof(a1.errorMessage) ~= "string" then "the subscription could not be read before the write" else a1.errorMessage, a1)))
            end
        )
    end

    local function runMutation(a1, a2, a3)
        -- Line: 258
        -- upvalues: u15 (ref), u14 (ref), getLocalPlayerUserId (val), u42 (upval), Promise (upval), failedError (val)
        -- upvalues: StatusCodes (upval)
        -- types: a1: table, a2: string?, a3: function
        local v1 = not u15

        if v1 then
            v1 = false

            if a1.generation == u14 then
                v1 = a1.userId == getLocalPlayerUserId()
            end
        end

        local v2 = if v1 then nil else u42

        if v2 ~= nil then
            return Promise.reject((failedError(a2, v2.errorMessage, v2)))
        end

        return ((a3()):andThen(
            function(a1) -- Line: 156; upvalues: Promise (upval), failedError (upval), a2 (val)
                if not a1.success then
                    return Promise.reject((failedError(a2, ("the service returned failureReason %*"):format((tostring(a1.failureReason))), a1)))
                end

                return assert(a1.subscription, "A successful Developer Subscription mutation must return its identity")
            end,
            function(a1) -- Line: 170; upvalues: StatusCodes (upval), Promise (upval), failedError (upval), a2 (val)
                if typeof(a1) == "table" and a1.responseCode ~= nil then
                    local responseCode = a1.responseCode

                    if StatusCodes.BAD_REQUEST <= responseCode
                        and a1.responseCode < StatusCodes.INTERNAL_SERVER_ERROR
                        and a1.responseCode ~= StatusCodes.REQUEST_TIMEOUT then
                        return Promise.reject((failedError(a2, a1.errorMessage or "the service rejected the write", a1)))
                    end
                end

                return Promise.reject({
                    outcome = "unverified",
                    errorMessage = "The Developer Subscription request could not be confirmed: the write outcome is unknown. Do not automatically retry the write; inspect existing subscriptions first.",
                    subscription = if a2 == nil then nil else {id = a2},
                    cause = a1,
                })
            end
        )):andThen(function(a1_2)
            -- Line: 267
            -- upvalues: a1 (val), u15 (upval), u14 (upval), getLocalPlayerUserId (upval), u42 (upval), Promise (upval)
            -- upvalues: a2 (val)
            local v1
            local v2 = not u15

            if v2 then
                v2 = false

                if a1.generation == u14 then
                    v2 = a1.userId == getLocalPlayerUserId()
                end
            end

            if (if v2 then nil else u42) == nil then
                return a1_2
            end

            return (Promise.reject({
                outcome = "unverified",
                errorMessage = "The Developer Subscription request could not be confirmed: the local user changed after the write. Do not automatically retry the write; inspect existing subscriptions first.",
                subscription = a1_2 or (if a2 == nil then nil else {id = a2}),
                cause = v1,
            }))
        end)
    end

    local function reconcileMutation(a1, a2)
        -- Line: 282
        -- upvalues: u15 (ref), FFlagBuildExperienceMonetizationManageKinds (upval), u31 (val), Promise (upval)
        -- types: a1: number
        return a2:andThen(
            function(a1_2)
                -- Line: 283
                -- upvalues: a1 (val), u15 (upval), FFlagBuildExperienceMonetizationManageKinds (upval), u31 (upval)
                if not u15 then
                    if FFlagBuildExperienceMonetizationManageKinds then
                        u31.refetch(a1)
                        return a1_2
                    end

                    u31.clear()
                    u31.fetch(a1)
                end

                return a1_2
            end,
            function(a1_2)
                -- Line: 286
                -- upvalues: a1 (val), u15 (upval), FFlagBuildExperienceMonetizationManageKinds (upval), u31 (upval)
                -- upvalues: Promise (upval)
                if typeof(a1_2) == "table" and a1_2.outcome == "unverified" and not u15 then
                    if not FFlagBuildExperienceMonetizationManageKinds then
                        u31.clear()
                        u31.fetch(a1)
                    else
                        u31.refetch(a1)
                    end
                end

                return Promise.reject(a1_2)
            end
        )
    end

    local u57 = {"description", "basePriceId", "currencyType", "priceInRobux", "isRegionalPricingEnabled"}

    local function readBackMutation(a1, a2, a3, a4, a5, a6)
        -- Line: 302
        -- upvalues: tokenBoundGet (val), Promise (upval), DeveloperSubscriptionTypes (upval), u57 (val), u42 (upval)
        -- upvalues: u15 (ref), u14 (ref), getLocalPlayerUserId (val)
        -- types: a1: table, a2: number, a3: string, a5: boolean, a6: boolean?
        return (tokenBoundGet(a1, a2, a3)):andThen(
            function(a1)
                -- Line: 310
                -- upvalues: a5 (val), a4 (val), Promise (upval), a3 (val), DeveloperSubscriptionTypes (upval)
                -- upvalues: u57 (upval), a6 (val)
                local v1

                if a5 then
                    if a1.name ~= a4.name then
                        return Promise.reject({
                            outcome = "unverified",
                            errorMessage = "The Developer Subscription request could not be confirmed: the stored name does not match. Do not automatically retry the write; inspect existing subscriptions first.",
                            subscription = a1 or (if a3 == nil then nil else {id = a3}),
                        })
                    end

                    if a1.productType ~= a4.productType then
                        return Promise.reject({
                            outcome = "unverified",
                            errorMessage = "The Developer Subscription request could not be confirmed: the stored product type does not match. Do not automatically retry the write; inspect existing subscriptions first.",
                            subscription = a1 or (if a3 == nil then nil else {id = a3}),
                        })
                    end

                    if a1.productStatusType ~= DeveloperSubscriptionTypes.ProductStatusType.Inactive then
                        return Promise.reject({
                            outcome = "unverified",
                            errorMessage = "The Developer Subscription request could not be confirmed: the new subscription is not inactive. Do not automatically retry the write; inspect existing subscriptions first.",
                            subscription = a1 or (if a3 == nil then nil else {id = a3}),
                        })
                    end
                end

                local v2 = nil
                local v3 = nil
                local v4 = a1

                for i, j in u57, v2, v3 do
                    v1 = false

                    if a6 == true then
                        v1 = j == "description"
                    end

                    if not v1 and a4[j] ~= nil and v4[j] ~= a4[j] then
                        return Promise.reject({
                            outcome = "unverified",
                            errorMessage = (("The Developer Subscription request could not be confirmed: %*. "):format((("the stored %* does not match"):format(j))))
                                .. "Do not automatically retry the write; inspect existing subscriptions first.",
                            subscription = v4 or (if a3 == nil then nil else {id = a3}),
                        })
                    end
                end

                return v4
            end,
            function(a1_2)
                -- Line: 337
                -- upvalues: u42 (upval), a1 (val), u15 (upval), u14 (upval), getLocalPlayerUserId (upval)
                -- upvalues: Promise (upval), a3 (val)
                if a1_2 ~= u42 then
                    local v1 = not u15

                    if v1 then
                        v1 = false

                        if a1.generation == u14 then
                            v1 = a1.userId == getLocalPlayerUserId()
                        end
                    end

                    if (if v1 then nil else u42) == nil then
                        return Promise.reject({
                            outcome = "unverified",
                            errorMessage = "The Developer Subscription request could not be confirmed: the authoritative readback failed. Do not automatically retry the write; inspect existing subscriptions first.",
                            subscription = if a3 == nil then nil else {id = a3},
                            cause = a1_2,
                        })
                    end
                end

                return Promise.reject({
                    outcome = "unverified",
                    errorMessage = "The Developer Subscription request could not be confirmed: the local user changed during readback. Do not automatically retry the write; inspect existing subscriptions first.",
                    subscription = if a3 == nil then nil else {id = a3},
                    cause = a1_2,
                })
            end
        )
    end

    local function describeError(a1) -- Line: 347
        if typeof(a1) == "table" and typeof(a1.errorMessage) == "string" then
            return a1.errorMessage
        end

        return (tostring(a1))
    end

    local function imageBlocker(a1, a2)
        -- Line: 355
        -- upvalues: DeveloperSubscriptionTypes (upval)
        -- types: a1: string
        local productStatusType = a2.productStatusType

        if productStatusType ~= DeveloperSubscriptionTypes.ProductStatusType.Inactive
            and productStatusType ~= DeveloperSubscriptionTypes.ProductStatusType.Active
            and productStatusType ~= DeveloperSubscriptionTypes.ProductStatusType.OffSale then
            return {
                outcome = "failed",
                errorMessage = "The Developer Subscription request was rejected: images can only be changed while a subscription is in a stable state.",
                subscription = if a1 == nil then nil else {id = a1},
                cause = a2,
            }
        end

        return nil
    end

    local function sendImage(a1, a2, a3, a4, a5)
        -- Line: 371
        -- upvalues: runMutation (val), fetchDeveloperSubscription (upval), u3 (val), verifyRead (val)
        -- upvalues: tokenBoundGet (val)
        -- types: a1: table, a2: number, a3: string, a4: number?
        return (runMutation(
            a1,
            a3,
            function()
                -- Line: 378
                -- upvalues: fetchDeveloperSubscription (upval), a2 (val), a3 (val), a1 (val), a5 (val), u3 (upval)
                return fetchDeveloperSubscription.uploadImage(a2, a3, a1.userId, a5, u3)
            end
        )):andThen(function()
            -- Line: 380
            -- upvalues: verifyRead (upval), a1 (val), tokenBoundGet (upval), a2 (val), a3 (val), a4 (val)
            return verifyRead(
                a1,
                function() -- Line: 381; upvalues: tokenBoundGet (upval), a1 (upval), a2 (upval), a3 (upval)
                    return tokenBoundGet(a1, a2, a3)
                end,
                function(a1) -- Line: 383; upvalues: a4 (upval)
                    local v1 = false

                    if a1.imageAssetId ~= nil then
                        v1 = false

                        if 0 < a1.imageAssetId then
                            v1 = a1.imageAssetId ~= a4
                        end
                    end

                    return v1
                end,
                "the uploaded image did not appear in authoritative reads",
                a3
            )
        end)
    end

    local function attachImage(a1, a2, a3, a4, a5, a6)
        -- Line: 394
        -- upvalues: DeveloperSubscriptionTypes (upval), Promise (upval), sendImage (val)
        -- types: a1: table, a2: number, a5: string, a6: string
        local v1
        local id = a3.id
        local productStatusType = a3.productStatusType

        if productStatusType == DeveloperSubscriptionTypes.ProductStatusType.Inactive
            or productStatusType == DeveloperSubscriptionTypes.ProductStatusType.Active
            or productStatusType == DeveloperSubscriptionTypes.ProductStatusType.OffSale then
            v1 = nil
        else
            v1 = {
                outcome = "failed",
                errorMessage = "The Developer Subscription request was rejected: images can only be changed while a subscription is in a stable state.",
                subscription = if id == nil then nil else {id = id},
                cause = a3,
            }
        end

        return (if v1 == nil then sendImage(a1, a2, a3.id, a3.imageAssetId, a4) else Promise.reject(v1)):catch(function(a1)
            -- Line: 406
            -- upvalues: a3 (val), Promise (upval), a5 (val), a6 (val)
            return Promise.reject({
                outcome = "unverified",
                errorMessage = ("%*, but its image could not be attached: %* %*"):format(a5, if typeof(a1) ~= "table" then tostring(a1) else if typeof(a1.errorMessage) ~= "string" then tostring(a1) else a1.errorMessage, a6),
                subscription = if typeof(a1) ~= "table" then
                    a3
                else
                    if a1.outcome ~= "unverified" then
                        a3
                    else
                        if a1.subscription == nil then a3 else a1.subscription,
                cause = a1,
            })
        end)
    end

    local function uploadImage(a1, a2, a3)
        -- Line: 450
        -- upvalues: withMutationPreflight (val), DeveloperSubscriptionTypes (upval), Promise (upval), sendImage (val)
        -- upvalues: reconcileMutation (val)
        -- types: a1: number, a2: string
        return reconcileMutation(
            a1,
            (withMutationPreflight(
                a1,
                a2,
                function(a1_2, a2_2)
                    -- Line: 455
                    -- upvalues: a2 (val), DeveloperSubscriptionTypes (upval), Promise (upval), sendImage (upval)
                    -- upvalues: a1 (val), a3 (val)
                    local v1
                    local productStatusType = a2_2.productStatusType

                    if productStatusType == DeveloperSubscriptionTypes.ProductStatusType.Inactive
                        or productStatusType == DeveloperSubscriptionTypes.ProductStatusType.Active
                        or productStatusType == DeveloperSubscriptionTypes.ProductStatusType.OffSale then
                        v1 = nil
                    else
                        v1 = {
                            outcome = "failed",
                            errorMessage = "The Developer Subscription request was rejected: images can only be changed while a subscription is in a stable state.",
                            subscription = if a2 == nil then nil else {id = a2},
                            cause = a2_2,
                        }
                    end

                    if v1 ~= nil then
                        return Promise.reject(v1)
                    end

                    return sendImage(a1_2, a1, a2, a2_2.imageAssetId, a3)
                end
            ))
        )
    end

    return {
        getSubscriptions = u31.get,
        fetchSubscriptions = u31.fetch,
        getAndFetchSubscriptions = u31.getAndFetch,
        getAccountResetGeneration = u31.getAccountResetGeneration,
        getPermission = function(a1) -- Line: 629; upvalues: fetchDeveloperSubscription (upval), u3 (val); types: a1: number
            return fetchDeveloperSubscription.getPermission(a1, u3)
        end,
        getPrices = function(a1) -- Line: 633; upvalues: fetchDeveloperSubscription (upval), u3 (val); types: a1: number
            return fetchDeveloperSubscription.getPrices(a1, u3)
        end,
        list = function(a1) -- Line: 83; upvalues: fetchDeveloperSubscription (upval), u3 (val); types: a1: number
            return fetchDeveloperSubscription.list(a1, u3)
        end,
        get = function(a1, a2)
            -- Line: 87
            -- upvalues: fetchDeveloperSubscription (upval), u3 (val)
            -- types: a1: number, a2: string
            return fetchDeveloperSubscription.get(a1, a2, u3)
        end,
        create = function(a1, a2)
            -- Line: 421
            -- upvalues: getLocalPlayerUserId (val), u14 (ref), Promise (upval), runMutation (val)
            -- upvalues: fetchDeveloperSubscription (upval), u3 (val), readBackMutation (val), attachImage (val)
            -- upvalues: reconcileMutation (val)
            -- types: a1: number
            local u6, v1
            local v2 = getLocalPlayerUserId()

            if v2 ~= nil then
                u6 = {generation = u14, userId = v2}
                v1 = nil
            else
                u6 = nil
                v1 = {
                    outcome = "failed",
                    errorMessage = "The Developer Subscription request was rejected: a signed-in local user is required.",
                }
            end

            if u6 == nil then
                return Promise.reject(v1)
            end

            return reconcileMutation(
                a1,
                ((runMutation(
                    u6,
                    nil,
                    function()
                        -- Line: 429
                        -- upvalues: fetchDeveloperSubscription (upval), a1 (val), a2 (val), u3 (upval)
                        return fetchDeveloperSubscription.create(a1, a2, u3)
                    end
                )):andThen(function(a1_2)
                    -- Line: 431
                    -- upvalues: readBackMutation (upval), u6 (val), a1 (val), a2 (val), attachImage (upval)
                    return (readBackMutation(u6, a1, a1_2.id, a2, true)):andThen(function(a1_2)
                        -- Line: 432
                        -- upvalues: a2 (upval), attachImage (upval), u6 (upval), a1 (upval)
                        local imageFile = a2.imageFile

                        if imageFile == nil then
                            return a1_2
                        end

                        return attachImage(u6, a1, a1_2, imageFile, "The subscription was created and is inactive", "Do not create it again. Retry only the image with an update action.")
                    end)
                end))
            )
        end,
        update = function(a1, a2, a3, a4)
            -- Line: 465
            -- upvalues: u57 (val), uploadImage (val), getLocalPlayerUserId (val), u14 (ref), Promise (upval)
            -- upvalues: runMutation (val), fetchDeveloperSubscription (upval), u3 (val), readBackMutation (val)
            -- upvalues: attachImage (val), reconcileMutation (val)
            -- types: a1: number, a2: string
            local u36, v1
            local imageFile = a3.imageFile

            if imageFile ~= nil then
                local v2 = false

                for i, j in u57 do
                    if a3[j] ~= nil then
                        v2 = true
                        break
                    end
                end

                if not v2 then
                    return uploadImage(a1, a2, imageFile)
                end
            end

            local v3 = getLocalPlayerUserId()

            if v3 ~= nil then
                u36 = {generation = u14, userId = v3}
                v1 = nil
            else
                u36 = nil
                v1 = {
                    outcome = "failed",
                    errorMessage = "The Developer Subscription request was rejected: a signed-in local user is required.",
                }
            end

            if u36 == nil then
                return Promise.reject(v1)
            end

            return reconcileMutation(
                a1,
                ((runMutation(
                    u36,
                    a2,
                    function()
                        -- Line: 488
                        -- upvalues: fetchDeveloperSubscription (upval), a1 (val), a2 (val), a3 (val), u3 (upval)
                        return fetchDeveloperSubscription.update(a1, a2, a3, u3)
                    end
                )):andThen(function()
                    -- Line: 490
                    -- upvalues: readBackMutation (upval), u36 (val), a1 (val), a2 (val), a3 (val), a4 (val)
                    -- upvalues: imageFile (val), attachImage (upval)
                    local v1 = readBackMutation
                    local v2 = false

                    if a4 ~= nil then
                        v2 = a4.acceptModeratedText == true
                    end

                    v1 = v1(u36, a1, a2, a3, false, v2)

                    return v1:andThen(function(a1_2)
                        -- Line: 498
                        -- upvalues: imageFile (upval), attachImage (upval), u36 (upval), a1 (upval)
                        if imageFile == nil then
                            return a1_2
                        end

                        return attachImage(u36, a1, a1_2, imageFile, "The subscription fields were updated", "Retry only the image.")
                    end)
                end))
            )
        end,
        uploadImage = uploadImage,
        activate = function(a1, a2)
            -- Line: 515
            -- upvalues: withMutationPreflight (val), DeveloperSubscriptionTypes (upval), Promise (upval)
            -- upvalues: runMutation (val), fetchDeveloperSubscription (upval), u3 (val), verifyRead (val)
            -- upvalues: tokenBoundGet (val), reconcileMutation (val)
            -- types: a1: number, a2: string
            return reconcileMutation(
                a1,
                (withMutationPreflight(
                    a1,
                    a2,
                    function(a1_2, a2_2)
                        -- Line: 516
                        -- upvalues: DeveloperSubscriptionTypes (upval), Promise (upval), a2 (val), runMutation (upval)
                        -- upvalues: fetchDeveloperSubscription (upval), a1 (val), u3 (upval), verifyRead (upval)
                        -- upvalues: tokenBoundGet (upval)
                        if a2_2.productStatusType
                                ~= DeveloperSubscriptionTypes.ProductStatusType.Inactive
                            and a2_2.productStatusType
                                ~= DeveloperSubscriptionTypes.ProductStatusType.OffSale then
                            local reject = Promise.reject
                            local v1 = a2

                            return reject({
                                outcome = "failed",
                                errorMessage = "The Developer Subscription request was rejected: only an inactive or off-sale subscription can be activated.",
                                subscription = if v1 == nil then nil else {id = v1},
                                cause = a2_2,
                            })
                        end

                        return (runMutation(
                            a1_2,
                            a2,
                            function()
                                -- Line: 525
                                -- upvalues: fetchDeveloperSubscription (upval), a1 (upval), a2 (upval), u3 (upval)
                                return fetchDeveloperSubscription.activate(a1, a2, u3)
                            end
                        )):andThen(function()
                            -- Line: 527
                            -- upvalues: verifyRead (upval), a1_2 (val), tokenBoundGet (upval), a1 (upval), a2 (upval)
                            -- upvalues: DeveloperSubscriptionTypes (upval)
                            return verifyRead(
                                a1_2,
                                function()
                                    -- Line: 528
                                    -- upvalues: tokenBoundGet (upval), a1_2 (upval), a1 (upval), a2 (upval)
                                    return tokenBoundGet(a1_2, a1, a2)
                                end,
                                function(a1) -- Line: 530; upvalues: DeveloperSubscriptionTypes (upval)
                                    return a1.productStatusType
                                        == DeveloperSubscriptionTypes.ProductStatusType.Active
                                end,
                                "the subscription did not become active",
                                a2
                            )
                        end)
                    end
                ))
            )
        end,
        deactivate = function(a1, a2, a3)
            -- Line: 538
            -- upvalues: Promise (upval), withMutationPreflight (val), DeveloperSubscriptionTypes (upval)
            -- upvalues: runMutation (val), fetchDeveloperSubscription (upval), u3 (val), verifyRead (val)
            -- upvalues: tokenBoundGet (val), reconcileMutation (val)
            -- types: a1: number, a2: string, a3: boolean
            if typeof(a3) == "boolean" then
                return reconcileMutation(
                    a1,
                    (withMutationPreflight(
                        a1,
                        a2,
                        function(a1_2, a2_2)
                            -- Line: 546
                            -- upvalues: a3 (val), DeveloperSubscriptionTypes (upval), Promise (upval), a2 (val)
                            -- upvalues: runMutation (upval), fetchDeveloperSubscription (upval), a1 (val), u3 (upval)
                            -- upvalues: verifyRead (upval), tokenBoundGet (upval)
                            if not a3
                                and a2_2.productStatusType
                                    == DeveloperSubscriptionTypes.ProductStatusType.OffSale then
                                return Promise.resolve(a2_2)
                            end

                            if a2_2.productStatusType
                                == DeveloperSubscriptionTypes.ProductStatusType.Active then
                                return (runMutation(
                                    a1_2,
                                    a2,
                                    function()
                                        -- Line: 562
                                        -- upvalues: fetchDeveloperSubscription (upval), a1 (upval), a2 (upval)
                                        -- upvalues: a3 (upval), u3 (upval)
                                        return fetchDeveloperSubscription.deactivate(a1, a2, a3, u3)
                                    end
                                )):andThen(function()
                                    -- Line: 564
                                    -- upvalues: verifyRead (upval), a1_2 (val), tokenBoundGet (upval), a1 (upval)
                                    -- upvalues: a2 (upval), a3 (upval), DeveloperSubscriptionTypes (upval)
                                    return verifyRead(
                                        a1_2,
                                        function()
                                            -- Line: 567
                                            -- upvalues: tokenBoundGet (upval), a1_2 (upval), a1 (upval), a2 (upval)
                                            return tokenBoundGet(a1_2, a1, a2)
                                        end,
                                        function(a1)
                                            -- Line: 570
                                            -- upvalues: a3 (upval), DeveloperSubscriptionTypes (upval)
                                            if not a3 then
                                                return a1.productStatusType
                                                    == DeveloperSubscriptionTypes.ProductStatusType.OffSale
                                            end

                                            local v1 = true

                                            if a1.productStatusType
                                                ~= DeveloperSubscriptionTypes.ProductStatusType.ToBeDeactivated then
                                                v1 = a1.productStatusType
                                                    == DeveloperSubscriptionTypes.ProductStatusType.Inactive
                                            end

                                            return v1
                                        end,
                                        if not a3 then "the subscription did not go off sale" else "the subscription did not begin deactivation",
                                        a2
                                    )
                                end)
                            end

                            if a3
                                and a2_2.productStatusType
                                    == DeveloperSubscriptionTypes.ProductStatusType.OffSale then
                                return (runMutation(
                                    a1_2,
                                    a2,
                                    function()
                                        -- Line: 562
                                        -- upvalues: fetchDeveloperSubscription (upval), a1 (upval), a2 (upval)
                                        -- upvalues: a3 (upval), u3 (upval)
                                        return fetchDeveloperSubscription.deactivate(a1, a2, a3, u3)
                                    end
                                )):andThen(function()
                                    -- Line: 564
                                    -- upvalues: verifyRead (upval), a1_2 (val), tokenBoundGet (upval), a1 (upval)
                                    -- upvalues: a2 (upval), a3 (upval), DeveloperSubscriptionTypes (upval)
                                    return verifyRead(
                                        a1_2,
                                        function()
                                            -- Line: 567
                                            -- upvalues: tokenBoundGet (upval), a1_2 (upval), a1 (upval), a2 (upval)
                                            return tokenBoundGet(a1_2, a1, a2)
                                        end,
                                        function(a1)
                                            -- Line: 570
                                            -- upvalues: a3 (upval), DeveloperSubscriptionTypes (upval)
                                            if not a3 then
                                                return a1.productStatusType
                                                    == DeveloperSubscriptionTypes.ProductStatusType.OffSale
                                            end

                                            local v1 = true

                                            if a1.productStatusType
                                                ~= DeveloperSubscriptionTypes.ProductStatusType.ToBeDeactivated then
                                                v1 = a1.productStatusType
                                                    == DeveloperSubscriptionTypes.ProductStatusType.Inactive
                                            end

                                            return v1
                                        end,
                                        if not a3 then "the subscription did not go off sale" else "the subscription did not begin deactivation",
                                        a2
                                    )
                                end)
                            end

                            local reject = Promise.reject
                            local v1 = a2

                            return reject({
                                outcome = "failed",
                                errorMessage = "The Developer Subscription request was rejected: the subscription cannot be deactivated from its current state.",
                                subscription = if v1 == nil then nil else {id = v1},
                                cause = a2_2,
                            })
                        end
                    ))
                )
            end

            return Promise.reject({
                outcome = "failed",
                errorMessage = "The Developer Subscription request was rejected: cancelRenewals must be chosen explicitly.",
                subscription = if a2 == nil then nil else {id = a2},
            })
        end,
        delete = function(a1, a2)
            -- Line: 587
            -- upvalues: withMutationPreflight (val), DeveloperSubscriptionTypes (upval), Promise (upval)
            -- upvalues: failedError (val), runMutation (val), fetchDeveloperSubscription (upval), u3 (val)
            -- upvalues: tokenBoundGet (val), u42 (upval), u15 (ref), u14 (ref), getLocalPlayerUserId (val)
            -- upvalues: StatusCodes (upval), reconcileMutation (val)
            -- types: a1: number, a2: string
            return reconcileMutation(
                a1,
                (withMutationPreflight(
                    a1,
                    a2,
                    function(a1_2, a2_2)
                        -- Line: 588
                        -- upvalues: DeveloperSubscriptionTypes (upval), Promise (upval), failedError (upval), a2 (val)
                        -- upvalues: runMutation (upval), fetchDeveloperSubscription (upval), a1 (val), u3 (upval)
                        -- upvalues: tokenBoundGet (upval), u42 (upval), u15 (upval), u14 (upval)
                        -- upvalues: getLocalPlayerUserId (upval), StatusCodes (upval)
                        if a2_2.productStatusType
                            ~= DeveloperSubscriptionTypes.ProductStatusType.Inactive then
                            return Promise.reject((failedError(a2, if a2_2.productStatusType ~= DeveloperSubscriptionTypes.ProductStatusType.ToBeDeactivated then "Deactivate the subscription and wait for it to become inactive before deleting it" else "Wait for the subscription to become inactive before deleting it", a2_2)))
                        end

                        return (runMutation(
                            a1_2,
                            a2,
                            function()
                                -- Line: 595
                                -- upvalues: fetchDeveloperSubscription (upval), a1 (upval), a2 (upval), u3 (upval)
                                return fetchDeveloperSubscription.delete(a1, a2, u3)
                            end
                        )):andThen(function()
                            -- Line: 597
                            -- upvalues: tokenBoundGet (upval), a1_2 (val), a1 (upval), a2 (upval)
                            -- upvalues: DeveloperSubscriptionTypes (upval), Promise (upval), u42 (upval), u15 (upval)
                            -- upvalues: u14 (upval), getLocalPlayerUserId (upval), StatusCodes (upval)
                            return (tokenBoundGet(a1_2, a1, a2)):andThen(
                                function(a1)
                                    -- Line: 598
                                    -- upvalues: DeveloperSubscriptionTypes (upval), Promise (upval), a2 (upval)
                                    if a1.productStatusType
                                            ~= DeveloperSubscriptionTypes.ProductStatusType.ToBeDeleted
                                        and a1.productStatusType
                                            ~= DeveloperSubscriptionTypes.ProductStatusType.Deleted then
                                        local reject = Promise.reject
                                        local v1 = a2

                                        return reject({
                                            outcome = "unverified",
                                            errorMessage = "The Developer Subscription request could not be confirmed: the subscription did not enter a deletion state. Do not automatically retry the write; inspect existing subscriptions first.",
                                            subscription = a1 or (if v1 == nil then nil else {id = v1}),
                                        })
                                    end

                                    return a1
                                end,
                                function(a1)
                                    -- Line: 608
                                    -- upvalues: u42 (upval), a1_2 (upval), u15 (upval), u14 (upval)
                                    -- upvalues: getLocalPlayerUserId (upval), Promise (upval), a2 (upval)
                                    -- upvalues: StatusCodes (upval)
                                    local v1

                                    if a1 ~= u42 then
                                        local v2 = a1_2
                                        v1 = not u15

                                        if v1 then
                                            v1 = false

                                            if v2.generation == u14 then
                                                v1 = v2.userId == getLocalPlayerUserId()
                                            end
                                        end

                                        if (if v1 then nil else u42) == nil then
                                            if typeof(a1) == "table"
                                                and a1.responseCode == StatusCodes.NOT_FOUND then
                                                return nil
                                            end

                                            local reject = Promise.reject
                                            v1 = a2

                                            return reject({
                                                outcome = "unverified",
                                                errorMessage = "The Developer Subscription request could not be confirmed: the deletion readback failed. Do not automatically retry the write; inspect existing subscriptions first.",
                                                subscription = if v1 == nil then nil else {id = v1},
                                                cause = a1,
                                            })
                                        end
                                    end

                                    local reject_2 = Promise.reject
                                    v1 = a2

                                    return reject_2({
                                        outcome = "unverified",
                                        errorMessage = "The Developer Subscription request could not be confirmed: the local user changed during deletion readback. Do not automatically retry the write; inspect existing subscriptions first.",
                                        subscription = if v1 == nil then nil else {id = v1},
                                        cause = a1,
                                    })
                                end
                            )
                        end)
                    end
                ))
            )
        end,
        clear = function() -- Line: 637; upvalues: u31 (val)
            u31.clear()
        end,
        dispose = function() -- Line: 641; upvalues: u15 (ref), u14 (ref), u37 (val), u31 (val)
            u15 = true
            u14 = u14 + 1

            u37()
            u31.dispose()
        end,
    }
end