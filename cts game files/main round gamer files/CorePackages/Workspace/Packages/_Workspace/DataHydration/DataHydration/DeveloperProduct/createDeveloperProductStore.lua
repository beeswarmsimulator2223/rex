-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.DeveloperProduct.createDeveloperProductStore
-- Decompile time: 8.05 ms

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent

require(Parent.HttpClient)

local Promise = require(Parent.Promise)
local createSingleEntityResolver = require(DataHydration.createSingleEntityResolver)
local fetchDeveloperProduct = require(script.Parent.fetchDeveloperProduct)

require(script.Parent.DeveloperProductStoreTypes)

return function(a1)
    -- Line: 20
    -- upvalues: createSingleEntityResolver (val), fetchDeveloperProduct (val), Promise (val)
    -- types: a1: table?
    local v1 = a1 or {}
    local u3 = {network = v1.network, baseUrl = v1.baseUrl}
    local u9 = createSingleEntityResolver(function(a1)
        -- Line: 24
        -- upvalues: fetchDeveloperProduct (upval), u3 (val)
        -- types: a1: number
        return fetchDeveloperProduct.list(a1, u3)
    end)

    local function imageVerificationError(a1, a2) -- Line: 39; types: a2: string
        return {
            errorMessage = ("Developer product %s was created, but its uploaded image could not be verified because %s. Do not create another product; inspect the existing product before retrying."):format(tostring(a1.productId), a2),
            product = a1,
        }
    end

    local function readBackMutation(a1, a2, a3, a4)
        -- Line: 52
        -- upvalues: fetchDeveloperProduct (upval), u3 (val), u9 (val), Promise (upval)
        -- types: a1: number, a3: number?, a4: boolean?
        local v1 = fetchDeveloperProduct.get(a1, a2.productId, u3)
        v1 = if a3 ~= nil then
            v1:catch(function() -- Line: 75; upvalues: Promise (upval), a2 (val)
                return Promise.reject({
                    errorMessage = ("Developer product %s was created, but its uploaded image could not be verified because %s. Do not create another product; inspect the existing product before retrying."):format(tostring(a2.productId), "the product could not be read back"),
                    product = a2,
                })
            end)
        else
            v1:catch(function() -- Line: 60; upvalues: a4 (val), u9 (upval), a1 (val), Promise (upval), a2 (val)
                if not a4 then
                    return a2
                end

                u9.fetch(a1)

                return Promise.reject({
                    errorMessage = "The developer product update may have saved, but its text could not be verified because the follow-up read failed. List the product before retrying.",
                    outcome = "unverified",
                    product = {productId = a2.productId},
                })
            end)

        return v1:andThen(function(a1_2)
            -- Line: 79
            -- upvalues: u9 (upval), a1 (val), a3 (val), Promise (upval), a2 (val)
            u9.fetch(a1)

            if a3 ~= nil and a1_2.iconImageAssetId ~= a3 then
                return Promise.reject({
                    errorMessage = ("Developer product %s was created, but its uploaded image could not be verified because %s. Do not create another product; inspect the existing product before retrying."):format(tostring(a2.productId), "the stored icon did not match the returned icon"),
                    product = a2,
                })
            end

            return a1_2
        end)
    end

    return {
        getProducts = u9.get,
        fetchProducts = u9.fetch,
        getAndFetchProducts = u9.getAndFetch,
        getAccountResetGeneration = u9.getAccountResetGeneration,
        list = function(a1) -- Line: 28; upvalues: fetchDeveloperProduct (upval), u3 (val), u9 (val); types: a1: number
            return (fetchDeveloperProduct.list(a1, u3)):andThen(function(a1_2)
                -- Line: 29
                -- upvalues: u9 (upval), a1 (val)
                u9.update(a1, a1_2)
                return a1_2
            end)
        end,
        get = function(a1, a2)
            -- Line: 35
            -- upvalues: fetchDeveloperProduct (upval), u3 (val)
            -- types: a1: number, a2: number
            return fetchDeveloperProduct.get(a1, a2, u3)
        end,
        create = function(a1, a2)
            -- Line: 89
            -- upvalues: fetchDeveloperProduct (upval), u3 (val), Promise (upval), readBackMutation (val)
            -- types: a1: number
            return (fetchDeveloperProduct.create(a1, a2, u3)):andThen(function(a1_2)
                -- Line: 93
                -- upvalues: a2 (val), Promise (upval), readBackMutation (upval), a1 (val)
                if a2.imageFile ~= nil and a1_2.iconImageAssetId == nil then
                    return Promise.reject({
                        errorMessage = ("Developer product %s was created, but its uploaded image could not be verified because %s. Do not create another product; inspect the existing product before retrying."):format(tostring(a1_2.productId), "the API did not return an image asset ID"),
                        product = a1_2,
                    })
                end

                return readBackMutation(a1, a1_2, if a2.imageFile == nil then nil else a1_2.iconImageAssetId)
            end)
        end,
        update = function(a1, a2, a3, a4)
            -- Line: 105
            -- upvalues: fetchDeveloperProduct (upval), u3 (val), readBackMutation (val)
            -- types: a1: number, a2: number, a4: boolean?
            return (fetchDeveloperProduct.update(a1, a2, a3, u3)):andThen(function(a1_2)
                -- Line: 113
                -- upvalues: readBackMutation (upval), a1 (val), a4 (val)
                return readBackMutation(a1, a1_2, nil, a4)
            end)
        end,
        activate = function(a1, a2)
            -- Line: 118
            -- upvalues: fetchDeveloperProduct (upval), u3 (val), readBackMutation (val)
            -- types: a1: number, a2: number
            return (fetchDeveloperProduct.activate(a1, a2, u3)):andThen(function(a1_2)
                -- Line: 119
                -- upvalues: readBackMutation (upval), a1 (val)
                return readBackMutation(a1, a1_2)
            end)
        end,
        deactivate = function(a1, a2)
            -- Line: 124
            -- upvalues: fetchDeveloperProduct (upval), u3 (val), readBackMutation (val)
            -- types: a1: number, a2: number
            return (fetchDeveloperProduct.deactivate(a1, a2, u3)):andThen(function(a1_2)
                -- Line: 127
                -- upvalues: readBackMutation (upval), a1 (val)
                return readBackMutation(a1, a1_2)
            end)
        end,
        clear = function() -- Line: 132; upvalues: u9 (val)
            u9.clear()
        end,
        dispose = function() -- Line: 136; upvalues: u9 (val)
            u9.dispose()
        end,
    }
end