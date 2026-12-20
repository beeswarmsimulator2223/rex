-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.GamePassConfig.createGamePassConfigStore
-- Decompile time: 57.61 ms

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent

require(Parent.HttpClient)

local StatusCodes = require(Parent.Http).StatusCodes
local Promise = require(Parent.Promise)
local createSingleEntityResolver = require(DataHydration.createSingleEntityResolver)
local FFlagDataHydrationPreserveIncompleteCatalogResults = require(DataHydration.Flags.FFlagDataHydrationPreserveIncompleteCatalogResults)
local FFlagBuildExperienceMonetizationManageKinds = require(DataHydration.Flags.FFlagBuildExperienceMonetizationManageKinds)
local DataHydrationUtils = require(DataHydration.DataHydrationUtils)
local incompleteListCode = require(script.Parent.incompleteListCode)
local fetchGamePassConfig = require(script.Parent.fetchGamePassConfig)
local isManagedPricingEnabled = require(script.Parent.isManagedPricingEnabled)

require(script.Parent.GamePassConfigTypes)

local u52 = table.freeze({errorMessage = "The local user changed while the Game Pass request was running"})

return function(a1)
    -- Line: 41
    -- upvalues: DataHydrationUtils (val), fetchGamePassConfig (val)
    -- upvalues: FFlagDataHydrationPreserveIncompleteCatalogResults (val), incompleteListCode (val), Promise (val)
    -- upvalues: createSingleEntityResolver (val), u52 (val), FFlagBuildExperienceMonetizationManageKinds (val)
    -- upvalues: StatusCodes (val), isManagedPricingEnabled (val)
    -- types: a1: table?
    local v1 = a1 or {}
    local u3 = {network = v1.network, baseUrl = v1.baseUrl}
    local getLocalPlayerUserId = v1.getLocalPlayerUserId

    if not getLocalPlayerUserId then
        getLocalPlayerUserId = DataHydrationUtils.getLocalPlayerUserId
    end

    local observeLocalPlayerUserId = v1.observeLocalPlayerUserId
        or DataHydrationUtils.observeLocalPlayerUserId
    local u14 = false
    local u15 = 0
    local v2 = {
        cache = if not FFlagDataHydrationPreserveIncompleteCatalogResults then
            nil
        else
            {
                ttlSecondsForItem = function(a1) -- Line: 71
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
            -- Line: 51
            -- upvalues: fetchGamePassConfig (upval), u3 (val)
            -- upvalues: FFlagDataHydrationPreserveIncompleteCatalogResults (upval), incompleteListCode (upval)
            -- upvalues: Promise (upval)
            -- types: a1: number
            local v1 = fetchGamePassConfig.list(a1, u3)

            if not FFlagDataHydrationPreserveIncompleteCatalogResults then
                return v1
            end

            return v1:catch(function(a1) -- Line: 56; upvalues: incompleteListCode (upval), Promise (upval)
                if typeof(a1) == "table" and a1.code == incompleteListCode then
                    return {
                        isIncomplete = true,
                        gamePasses = a1.gamePasses,
                        nextPageToken = a1.nextPageToken,
                    }
                end

                return Promise.reject(a1)
            end)
        end,
        v2
    )
    local u37 = observeLocalPlayerUserId(function() -- Line: 81; upvalues: u15 (ref)
        u15 = u15 + 1
    end)

    local function verificationError(a1, a2, a3) -- Line: 100; types: a2: string
        local v1 = {outcome = "unverified"}
        local v2 = if a1 == nil then
            ("The Game Pass request could not be verified: %*. "):format(a2)
        else
            ("Game pass %* could not be verified: %*. "):format(a1.gamePassId, a2)
        v1.errorMessage = v2 .. "Inspect the existing game pass before retrying. Do not create another game pass."
        v1.gamePass = a1
        v1.cause = a3

        return v1
    end

    local function failedError(a1, a2, a3) -- Line: 117; types: a1: number?, a2: string
        return {
            outcome = "failed",
            errorMessage = ("The Game Pass request was rejected: %*."):format(a2),
            gamePass = if a1 == nil then nil else {gamePassId = a1},
            cause = a3,
        }
    end

    local function captureMutationToken(a1)
        -- Line: 126
        -- upvalues: getLocalPlayerUserId (val), u15 (ref)
        -- types: a1: number?
        local v1 = getLocalPlayerUserId()

        if v1 ~= nil then
            return {generation = u15, userId = v1}, nil
        end

        return nil,
            {
                outcome = "failed",
                errorMessage = "The Game Pass request was rejected: a signed-in local user is required.",
                gamePass = if a1 == nil then nil else {gamePassId = a1},
            }
    end

    local function currentTokenError(a1)
        -- Line: 137
        -- upvalues: u14 (ref), u15 (ref), getLocalPlayerUserId (val), u52 (upval)
        -- types: a1: table
        if not u14 and a1.generation == u15 and a1.userId == getLocalPlayerUserId() then
            return nil
        end

        return u52
    end

    local function refreshInventory(a1)
        -- Line: 144
        -- upvalues: u14 (ref), FFlagBuildExperienceMonetizationManageKinds (upval), u31 (val)
        -- types: a1: number
        if not u14 then
            if FFlagBuildExperienceMonetizationManageKinds then
                u31.refetch(a1)
                return
            end

            u31.clear()
            u31.fetch(a1)
        end
    end

    local function mutationResult(a1, a2)
        -- Line: 155
        -- upvalues: StatusCodes (upval), Promise (upval), failedError (val)
        -- types: a2: number?
        return a1:catch(function(a1)
            -- Line: 156
            -- upvalues: StatusCodes (upval), Promise (upval), failedError (upval), a2 (val)
            if typeof(a1) == "table" and a1.responseCode ~= nil then
                local responseCode = a1.responseCode

                if StatusCodes.BAD_REQUEST <= responseCode
                    and a1.responseCode < StatusCodes.INTERNAL_SERVER_ERROR
                    and a1.responseCode ~= StatusCodes.REQUEST_TIMEOUT then
                    return Promise.reject((failedError(a2, a1.errorMessage or "the service rejected the write", a1)))
                end
            end

            local reject_2 = Promise.reject
            local v1 = if a2 == nil then nil else {gamePassId = a2}

            return reject_2({
                outcome = "unverified",
                errorMessage = (if v1 == nil then
                    "The Game Pass request could not be verified: the write outcome is unknown. "
                else
                    ("Game pass %* could not be verified: the write outcome is unknown. "):format(v1.gamePassId))
                    .. "Inspect the existing game pass before retrying. Do not create another game pass.",
                gamePass = v1,
                cause = a1,
            })
        end)
    end

    local function runMutation(a1, a2, a3)
        -- Line: 178
        -- upvalues: u14 (ref), u15 (ref), getLocalPlayerUserId (val), u52 (upval), Promise (upval), failedError (val)
        -- upvalues: StatusCodes (upval)
        -- types: a1: table, a2: number?, a3: function
        local v1 = if u14 or a1.generation ~= u15 then
            u52
        else
            if a1.userId == getLocalPlayerUserId() then nil else u52

        if v1 ~= nil then
            return Promise.reject((failedError(a2, v1.errorMessage, v1)))
        end

        return ((a3()):catch(function(a1)
            -- Line: 156
            -- upvalues: StatusCodes (upval), Promise (upval), failedError (upval), a2 (val)
            if typeof(a1) == "table" and a1.responseCode ~= nil then
                local responseCode = a1.responseCode

                if StatusCodes.BAD_REQUEST <= responseCode
                    and a1.responseCode < StatusCodes.INTERNAL_SERVER_ERROR
                    and a1.responseCode ~= StatusCodes.REQUEST_TIMEOUT then
                    return Promise.reject((failedError(a2, a1.errorMessage or "the service rejected the write", a1)))
                end
            end

            local reject_2 = Promise.reject
            local v1 = if a2 == nil then nil else {gamePassId = a2}

            return reject_2({
                outcome = "unverified",
                errorMessage = (if v1 == nil then
                    "The Game Pass request could not be verified: the write outcome is unknown. "
                else
                    ("Game pass %* could not be verified: the write outcome is unknown. "):format(v1.gamePassId))
                    .. "Inspect the existing game pass before retrying. Do not create another game pass.",
                gamePass = v1,
                cause = a1,
            })
        end)):andThen(function(a1_2)
            -- Line: 183
            -- upvalues: a1 (val), u14 (upval), u15 (upval), getLocalPlayerUserId (upval), u52 (upval), a2 (val)
            -- upvalues: Promise (upval)
            local v1

            if (if u14 then
                u52
            else
                if a1.generation ~= u15 then
                    u52
                else
                    if a1.userId == getLocalPlayerUserId() then nil else u52)
                == nil then
                return a1_2
            end

            local v2 = if typeof(a1_2) ~= "table" then
                if a2 == nil then nil else {gamePassId = a2}
            else
                if typeof(a1_2.gamePassId) == "number" then
                    a1_2
                else
                    if a2 == nil then nil else {gamePassId = a2}

            return Promise.reject({
                outcome = "unverified",
                errorMessage = (if v2 == nil then
                    "The Game Pass request could not be verified: the local user changed after the write. "
                else
                    ("Game pass %* could not be verified: the local user changed after the write. "):format(v2.gamePassId))
                    .. "Inspect the existing game pass before retrying. Do not create another game pass.",
                gamePass = v2,
                cause = v1,
            })
        end)
    end

    local function tokenBoundGet(a1, a2, a3)
        -- Line: 197
        -- upvalues: u14 (ref), u15 (ref), getLocalPlayerUserId (val), u52 (upval), Promise (upval)
        -- upvalues: fetchGamePassConfig (upval), u3 (val)
        -- types: a1: table, a2: number, a3: number
        local v1 = if u14 or a1.generation ~= u15 then
            u52
        else
            if a1.userId == getLocalPlayerUserId() then nil else u52

        if v1 ~= nil then
            return Promise.reject(v1)
        end

        return (fetchGamePassConfig.get(a2, a3, u3)):andThen(function(a1_2)
            -- Line: 206
            -- upvalues: a1 (val), u14 (upval), u15 (upval), getLocalPlayerUserId (upval), u52 (upval), Promise (upval)
            local v1 = if u14 then
                u52
            else
                if a1.generation ~= u15 then
                    u52
                else
                    if a1.userId == getLocalPlayerUserId() then nil else u52

            if v1 ~= nil then
                return (Promise.reject(v1))
            end

            return a1_2
        end)
    end

    local function reconcileMutation(a1, a2)
        -- Line: 212
        -- upvalues: u14 (ref), FFlagBuildExperienceMonetizationManageKinds (upval), u31 (val), Promise (upval)
        -- types: a1: number
        return a2:andThen(
            function(a1_2)
                -- Line: 213
                -- upvalues: a1 (val), u14 (upval), FFlagBuildExperienceMonetizationManageKinds (upval), u31 (upval)
                if not u14 then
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
                -- Line: 216
                -- upvalues: a1 (val), u14 (upval), FFlagBuildExperienceMonetizationManageKinds (upval), u31 (upval)
                -- upvalues: Promise (upval)
                if typeof(a1_2) == "table" and a1_2.outcome == "unverified" and not u14 then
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

    local function readBackMutation(a1, a2, a3, a4, a5, a6, a7, a8)
        -- Line: 224
        -- upvalues: tokenBoundGet (val), Promise (upval), isManagedPricingEnabled (upval), u52 (upval), u14 (ref)
        -- upvalues: u15 (ref), getLocalPlayerUserId (val)
        -- types: a1: table, a2: number, a3: number, a4: number?, a5: number?, a6: boolean?, a8: boolean?
        return (tokenBoundGet(a1, a2, a3)):andThen(
            function(a1)
                -- Line: 234
                -- upvalues: a4 (val), Promise (upval), a5 (val), a6 (val), a7 (val), a8 (val)
                -- upvalues: isManagedPricingEnabled (upval)
                local priceInformation, reject_6, v1, v2, v3

                if a4 ~= nil and a1.iconAssetId ~= a4 then
                    return Promise.reject({
                        outcome = "unverified",
                        errorMessage = (if a1 == nil then
                            "The Game Pass request could not be verified: the stored icon did not match the returned icon. "
                        else
                            ("Game pass %* could not be verified: the stored icon did not match the returned icon. "):format(a1.gamePassId))
                            .. "Inspect the existing game pass before retrying. Do not create another game pass.",
                        gamePass = a1,
                    })
                end

                if a5 == nil then
                    if a6 ~= nil and a1.isForSale ~= a6 then
                        return Promise.reject({
                            outcome = "unverified",
                            errorMessage = (if a1 == nil then
                                "The Game Pass request could not be verified: the sale state does not match the requested state. "
                            else
                                ("Game pass %* could not be verified: the sale state does not match the requested state. "):format(a1.gamePassId))
                                .. "Inspect the existing game pass before retrying. Do not create another game pass.",
                            gamePass = a1,
                        })
                    end

                    if a7 ~= nil then
                        for k, n in {"name", "description"} do
                            if not a8 and a7[n] ~= nil and a1[n] ~= a7[n] then
                                reject_6 = Promise.reject
                                v3 = ("the stored %* does not match the request"):format(n)
                                v2 = {outcome = "unverified"}
                                v1 = if a1 == nil then
                                    ("The Game Pass request could not be verified: %*. "):format(v3)
                                else
                                    ("Game pass %* could not be verified: %*. "):format(a1.gamePassId, v3)
                                v2.errorMessage = v1
                                    .. "Inspect the existing game pass before retrying. Do not create another game pass."
                                v2.gamePass = a1

                                return reject_6(v2)
                            end
                        end

                        if a7.isManagedPricingEnabled ~= nil
                            and (isManagedPricingEnabled(a1)) ~= a7.isManagedPricingEnabled then
                            return Promise.reject({
                                outcome = "unverified",
                                errorMessage = (if a1 == nil then
                                    "The Game Pass request could not be verified: the stored isManagedPricingEnabled does not match the request. "
                                else
                                    ("Game pass %* could not be verified: the stored isManagedPricingEnabled does not match the request. "):format(a1.gamePassId))
                                    .. "Inspect the existing game pass before retrying. Do not create another game pass.",
                                gamePass = a1,
                            })
                        end

                        priceInformation = a1.priceInformation

                        if a7.priceInRobux ~= nil then
                            if priceInformation ~= nil
                                and priceInformation.defaultPriceInRobux == a7.priceInRobux then
                                return a1
                            end

                            return Promise.reject({
                                outcome = "unverified",
                                errorMessage = (if a1 == nil then
                                    "The Game Pass request could not be verified: the stored price does not match the request. "
                                else
                                    ("Game pass %* could not be verified: the stored price does not match the request. "):format(a1.gamePassId))
                                    .. "Inspect the existing game pass before retrying. Do not create another game pass.",
                                gamePass = a1,
                            })
                        end
                    end

                    return a1
                end

                if a1.iconAssetId ~= nil
                    and not (a1.iconAssetId <= 0)
                    and a1.iconAssetId ~= a5 then
                    if a6 ~= nil and a1.isForSale ~= a6 then
                        return Promise.reject({
                            outcome = "unverified",
                            errorMessage = (if a1 == nil then
                                "The Game Pass request could not be verified: the sale state does not match the requested state. "
                            else
                                ("Game pass %* could not be verified: the sale state does not match the requested state. "):format(a1.gamePassId))
                                .. "Inspect the existing game pass before retrying. Do not create another game pass.",
                            gamePass = a1,
                        })
                    end

                    if a7 ~= nil then
                        for i, j in {"name", "description"} do
                            if not a8 and a7[j] ~= nil and a1[j] ~= a7[j] then
                                reject_6 = Promise.reject
                                v3 = ("the stored %* does not match the request"):format(j)
                                v2 = {outcome = "unverified"}
                                v1 = if a1 == nil then
                                    ("The Game Pass request could not be verified: %*. "):format(v3)
                                else
                                    ("Game pass %* could not be verified: %*. "):format(a1.gamePassId, v3)
                                v2.errorMessage = v1
                                    .. "Inspect the existing game pass before retrying. Do not create another game pass."
                                v2.gamePass = a1

                                return reject_6(v2)
                            end
                        end

                        if a7.isManagedPricingEnabled ~= nil
                            and (isManagedPricingEnabled(a1)) ~= a7.isManagedPricingEnabled then
                            return Promise.reject({
                                outcome = "unverified",
                                errorMessage = (if a1 == nil then
                                    "The Game Pass request could not be verified: the stored isManagedPricingEnabled does not match the request. "
                                else
                                    ("Game pass %* could not be verified: the stored isManagedPricingEnabled does not match the request. "):format(a1.gamePassId))
                                    .. "Inspect the existing game pass before retrying. Do not create another game pass.",
                                gamePass = a1,
                            })
                        end

                        priceInformation = a1.priceInformation

                        if a7.priceInRobux ~= nil then
                            if priceInformation ~= nil
                                and priceInformation.defaultPriceInRobux == a7.priceInRobux then
                                return a1
                            end

                            return Promise.reject({
                                outcome = "unverified",
                                errorMessage = (if a1 == nil then
                                    "The Game Pass request could not be verified: the stored price does not match the request. "
                                else
                                    ("Game pass %* could not be verified: the stored price does not match the request. "):format(a1.gamePassId))
                                    .. "Inspect the existing game pass before retrying. Do not create another game pass.",
                                gamePass = a1,
                            })
                        end
                    end

                    return a1
                end

                return Promise.reject({
                    outcome = "unverified",
                    errorMessage = (if a1 == nil then
                        "The Game Pass request could not be verified: the replacement image is not visible yet. "
                    else
                        ("Game pass %* could not be verified: the replacement image is not visible yet. "):format(a1.gamePassId))
                        .. "Inspect the existing game pass before retrying. Do not create another game pass.",
                    gamePass = a1,
                })
            end,
            function(a1_2)
                -- Line: 273
                -- upvalues: u52 (upval), a1 (val), u14 (upval), u15 (upval), getLocalPlayerUserId (upval)
                -- upvalues: Promise (upval), a3 (val)
                local v1

                if a1_2 ~= u52
                    and (if u14 then
                        u52
                    else
                        if a1.generation ~= u15 then
                            u52
                        else
                            if a1.userId == getLocalPlayerUserId() then nil else u52)
                        == nil then
                    local reject = Promise.reject
                    v1 = {gamePassId = a3}

                    return reject({
                        outcome = "unverified",
                        errorMessage = (if v1 == nil then
                            "The Game Pass request could not be verified: the readback failed. "
                        else
                            ("Game pass %* could not be verified: the readback failed. "):format(v1.gamePassId))
                            .. "Inspect the existing game pass before retrying. Do not create another game pass.",
                        gamePass = v1,
                        cause = a1_2,
                    })
                end

                local reject_2 = Promise.reject
                v1 = {gamePassId = a3}

                return reject_2({
                    outcome = "unverified",
                    errorMessage = (if v1 == nil then
                        "The Game Pass request could not be verified: the local user changed during readback. "
                    else
                        ("Game pass %* could not be verified: the local user changed during readback. "):format(v1.gamePassId))
                        .. "Inspect the existing game pass before retrying. Do not create another game pass.",
                    gamePass = v1,
                    cause = a1_2,
                })
            end
        )
    end

    local function update(a1, a2, a3, a4)
        -- Line: 312
        -- upvalues: getLocalPlayerUserId (val), u15 (ref), Promise (upval), runMutation (val)
        -- upvalues: fetchGamePassConfig (upval), u3 (val), readBackMutation (val), tokenBoundGet (val), u52 (upval)
        -- upvalues: u14 (ref), failedError (val), reconcileMutation (val)
        -- types: a1: number, a2: number
        local u12, v1
        local v2 = getLocalPlayerUserId()

        if v2 ~= nil then
            u12 = {generation = u15, userId = v2}
            v1 = nil
        else
            u12 = nil
            v1 = {
                outcome = "failed",
                errorMessage = "The Game Pass request was rejected: a signed-in local user is required.",
                gamePass = if a2 == nil then nil else {gamePassId = a2},
            }
        end

        if u12 == nil then
            return Promise.reject(v1)
        end

        local function mutate(a1_2)
            -- Line: 322
            -- upvalues: runMutation (upval), u12 (val), a2 (val), fetchGamePassConfig (upval), a1 (val), a3 (val)
            -- upvalues: u3 (upval), readBackMutation (upval), a4 (val)
            -- types: a1_2: number?
            return (runMutation(
                u12,
                a2,
                function()
                    -- Line: 323
                    -- upvalues: fetchGamePassConfig (upval), a1 (upval), a2 (upval), a3 (upval), u3 (upval)
                    return fetchGamePassConfig.update(a1, a2, a3, u3)
                end
            )):andThen(function()
                -- Line: 325
                -- upvalues: readBackMutation (upval), u12 (upval), a1 (upval), a2 (upval), a1_2 (val), a3 (upval)
                -- upvalues: a4 (upval)
                local v1 = readBackMutation
                local v2 = u12
                local v3 = a1
                local v4 = a2
                local isForSale = a3.isForSale
                local v5 = a3
                local v6 = false

                if a4 ~= nil then
                    v6 = a4.acceptModeratedText == true
                end

                return v1(v2, v3, v4, nil, a1_2, isForSale, v5, v6)
            end)
        end

        return reconcileMutation(
            a1,
            if a3.imageFile == nil then
                mutate(nil)
            else
                (tokenBoundGet(u12, a1, a2)):andThen(
                    function(a1) -- Line: 340; upvalues: Promise (upval), mutate (val)
                        if a1.iconAssetId == nil then
                            return Promise.reject({
                                outcome = "failed",
                                errorMessage = "The existing icon could not be read. No update was sent.",
                                gamePass = a1,
                            })
                        end

                        return mutate(a1.iconAssetId)
                    end,
                    function(a1)
                        -- Line: 349
                        -- upvalues: u52 (upval), u12 (val), u14 (upval), u15 (upval), getLocalPlayerUserId (upval)
                        -- upvalues: Promise (upval), failedError (upval), a2 (val)
                        if a1 ~= u52
                            and (if u14 then
                                u52
                            else
                                if u12.generation ~= u15 then
                                    u52
                                else
                                    if u12.userId == getLocalPlayerUserId() then nil else u52)
                                == nil then
                            return Promise.reject((failedError(a2, a1.errorMessage or "the existing Game Pass could not be read before the update", a1)))
                        end

                        return Promise.reject((failedError(a2, u52.errorMessage, a1)))
                    end
                )
        )
    end

    return {
        getGamePasses = u31.get,
        fetchGamePasses = u31.fetch,
        refetchGamePasses = u31.refetch,
        getAndFetchGamePasses = u31.getAndFetch,
        getAccountResetGeneration = u31.getAccountResetGeneration,
        list = function(a1) -- Line: 85; upvalues: fetchGamePassConfig (upval), u3 (val); types: a1: number
            return fetchGamePassConfig.list(a1, u3)
        end,
        get = function(a1, a2) -- Line: 89; upvalues: fetchGamePassConfig (upval), u3 (val); types: a1: number, a2: number
            return fetchGamePassConfig.get(a1, a2, u3)
        end,
        batchGet = function(a1, a2)
            -- Line: 93
            -- upvalues: Promise (upval), fetchGamePassConfig (upval), u3 (val)
            -- types: a1: number, a2: table
            if #a2 == 0 then
                return Promise.resolve({gamePasses = {}})
            end

            return fetchGamePassConfig.batchGet(a1, a2, u3)
        end,
        create = function(a1, a2)
            -- Line: 283
            -- upvalues: getLocalPlayerUserId (val), u15 (ref), Promise (upval), runMutation (val)
            -- upvalues: fetchGamePassConfig (upval), u3 (val), readBackMutation (val), reconcileMutation (val)
            -- types: a1: number
            local u6, v1
            local v2 = getLocalPlayerUserId()

            if v2 ~= nil then
                u6 = {generation = u15, userId = v2}
                v1 = nil
            else
                u6 = nil
                v1 = {
                    outcome = "failed",
                    errorMessage = "The Game Pass request was rejected: a signed-in local user is required.",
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
                    function() -- Line: 288; upvalues: fetchGamePassConfig (upval), a1 (val), a2 (val), u3 (upval)
                        return fetchGamePassConfig.create(a1, a2, u3)
                    end
                )):andThen(function(a1_2)
                    -- Line: 290
                    -- upvalues: a2 (val), Promise (upval), readBackMutation (upval), u6 (val), a1 (val)
                    if a2.imageFile == nil then
                        return readBackMutation(u6, a1, a1_2.gamePassId, if a2.imageFile == nil then nil else a1_2.iconAssetId, nil, if a2.isForSale == nil then false else a2.isForSale, a2)
                    end

                    if a1_2.iconAssetId ~= nil and not (a1_2.iconAssetId <= 0) then
                        return readBackMutation(u6, a1, a1_2.gamePassId, if a2.imageFile == nil then nil else a1_2.iconAssetId, nil, if a2.isForSale == nil then false else a2.isForSale, a2)
                    end

                    local reject = Promise.reject
                    local v1 = {gamePassId = a1_2.gamePassId}

                    return reject({
                        outcome = "unverified",
                        errorMessage = (if v1 == nil then
                            "The Game Pass request could not be verified: the API did not return an uploaded image asset ID. "
                        else
                            ("Game pass %* could not be verified: the API did not return an uploaded image asset ID. "):format(v1.gamePassId))
                            .. "Inspect the existing game pass before retrying. Do not create another game pass.",
                        gamePass = v1,
                    })
                end))
            )
        end,
        update = update,
        activate = function(a1, a2) -- Line: 367; upvalues: update (val); types: a1: number, a2: number
            return update(
                a1,
                a2,
                {isForSale = true}
            )
        end,
        deactivate = function(a1, a2) -- Line: 371; upvalues: update (val); types: a1: number, a2: number
            return update(
                a1,
                a2,
                {isForSale = false}
            )
        end,
        setArchived = function(a1, a2, a3)
            -- Line: 375
            -- upvalues: getLocalPlayerUserId (val), u15 (ref), Promise (upval), runMutation (val)
            -- upvalues: fetchGamePassConfig (upval), u3 (val), readBackMutation (val), reconcileMutation (val)
            -- types: a1: number, a2: number, a3: boolean
            local u11, v1
            local v2 = getLocalPlayerUserId()

            if v2 ~= nil then
                u11 = {generation = u15, userId = v2}
                v1 = nil
            else
                u11 = nil
                v1 = {
                    outcome = "failed",
                    errorMessage = "The Game Pass request was rejected: a signed-in local user is required.",
                    gamePass = if a2 == nil then nil else {gamePassId = a2},
                }
            end

            if u11 == nil then
                return Promise.reject(v1)
            end

            return reconcileMutation(
                a1,
                ((runMutation(
                    u11,
                    a2,
                    function()
                        -- Line: 384
                        -- upvalues: fetchGamePassConfig (upval), a1 (val), a2 (val), a3 (val), u3 (upval)
                        return fetchGamePassConfig.setArchived(a1, a2, a3, u3)
                    end
                )):andThen(function()
                    -- Line: 386
                    -- upvalues: readBackMutation (upval), u11 (val), a1 (val), a2 (val), Promise (upval), a3 (val)
                    return (readBackMutation(u11, a1, a2)):andThen(function(a1)
                        -- Line: 387
                        -- upvalues: Promise (upval), a3 (upval)
                        if a1.isArchived == nil then
                            return Promise.reject({
                                outcome = "unverified",
                                errorMessage = (if a1 == nil then
                                    "The Game Pass request could not be verified: archiving is not available for this account yet. "
                                else
                                    ("Game pass %* could not be verified: archiving is not available for this account yet. "):format(a1.gamePassId))
                                    .. "Inspect the existing game pass before retrying. Do not create another game pass.",
                                gamePass = a1,
                            })
                        end

                        if a1.isArchived ~= a3 then
                            return Promise.reject({
                                outcome = "unverified",
                                errorMessage = (if a1 == nil then
                                    "The Game Pass request could not be verified: the archive state is unchanged. "
                                else
                                    ("Game pass %* could not be verified: the archive state is unchanged. "):format(a1.gamePassId))
                                    .. "Inspect the existing game pass before retrying. Do not create another game pass.",
                                gamePass = a1,
                            })
                        end

                        if a3 and a1.isForSale ~= false then
                            return Promise.reject({
                                outcome = "unverified",
                                errorMessage = (if a1 == nil then
                                    "The Game Pass request could not be verified: the archived pass was not taken off sale. "
                                else
                                    ("Game pass %* could not be verified: the archived pass was not taken off sale. "):format(a1.gamePassId))
                                    .. "Inspect the existing game pass before retrying. Do not create another game pass.",
                                gamePass = a1,
                            })
                        end

                        return a1
                    end)
                end))
            )
        end,
        removeFromInventory = function(a1, a2)
            -- Line: 405
            -- upvalues: getLocalPlayerUserId (val), u15 (ref), Promise (upval), tokenBoundGet (val), runMutation (val)
            -- upvalues: fetchGamePassConfig (upval), u3 (val), u52 (upval), u14 (ref), failedError (val)
            -- upvalues: StatusCodes (upval)
            -- types: a1: number, a2: number
            local u10, v1
            local v2 = getLocalPlayerUserId()

            if v2 ~= nil then
                u10 = {generation = u15, userId = v2}
                v1 = nil
            else
                u10 = nil
                v1 = {
                    outcome = "failed",
                    errorMessage = "The Game Pass request was rejected: a signed-in local user is required.",
                    gamePass = if a2 == nil then nil else {gamePassId = a2},
                }
            end

            if u10 == nil then
                return Promise.reject(v1)
            end

            return (tokenBoundGet(u10, a1, a2)):andThen(
                function()
                    -- Line: 410
                    -- upvalues: runMutation (upval), u10 (val), a2 (val), fetchGamePassConfig (upval), u3 (upval)
                    return runMutation(
                        u10,
                        a2,
                        function() -- Line: 411; upvalues: fetchGamePassConfig (upval), a2 (upval), u3 (upval)
                            return fetchGamePassConfig.removeFromInventory(a2, u3)
                        end
                    )
                end,
                function(a1)
                    -- Line: 414
                    -- upvalues: u52 (upval), u10 (val), u14 (upval), u15 (upval), getLocalPlayerUserId (upval)
                    -- upvalues: Promise (upval), failedError (upval), a2 (val), StatusCodes (upval)
                    if a1 ~= u52 then
                        local v1 = if u14 then
                            u52
                        else
                            if u10.generation ~= u15 then
                                u52
                            else
                                if u10.userId == getLocalPlayerUserId() then nil else u52

                        if v1 == nil then
                            v1 = false

                            if typeof(a1) == "table" then
                                v1 = false

                                if a1.responseCode ~= nil then
                                    v1 = false
                                    local responseCode = a1.responseCode

                                    if StatusCodes.BAD_REQUEST <= responseCode then
                                        v1 = false

                                        if a1.responseCode < StatusCodes.INTERNAL_SERVER_ERROR then
                                            v1 = a1.responseCode ~= StatusCodes.REQUEST_TIMEOUT
                                        end
                                    end
                                end
                            end

                            return Promise.reject((failedError(a2, if not v1 then "the game pass could not be read before removing it. Nothing was removed; try again" else "the game pass could not be found in this experience. Nothing was removed", a1)))
                        end
                    end

                    return Promise.reject((failedError(a2, u52.errorMessage, a1)))
                end
            )
        end,
        getSalesLimit = function(a1) -- Line: 436; upvalues: fetchGamePassConfig (upval), u3 (val); types: a1: number
            return fetchGamePassConfig.getSalesLimit(a1, u3)
        end,
        clear = function() -- Line: 440; upvalues: u31 (val)
            u31.clear()
        end,
        dispose = function() -- Line: 444; upvalues: u14 (ref), u15 (ref), u37 (val), u31 (val)
            u14 = true
            u15 = u15 + 1

            u37()
            u31.dispose()
        end,
    }
end