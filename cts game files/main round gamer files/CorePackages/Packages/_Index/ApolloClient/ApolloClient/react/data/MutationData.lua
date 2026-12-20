-- Script path: game:GetService("CorePackages").Packages._Index.ApolloClient.ApolloClient.react.data.MutationData
-- Decompile time: 6.66 ms

local v1 = {}
local Parent_2 = script.Parent.Parent.Parent
local Parent = Parent_2.Parent
local LuauPolyfill = require(Parent.LuauPolyfill)
local Boolean = LuauPolyfill.Boolean
local Object = LuauPolyfill.Object
local equal = require(Parent_2.jsutils.equal)
local DocumentType = require(script.Parent.Parent.parser).DocumentType
local ApolloError = (require(Parent_2.errors)).ApolloError

require(script.Parent.Parent.types.types)

local OperationData = require(script.Parent.OperationData).OperationData
local mergeOptions = (require(Parent_2.core)).mergeOptions

require(Parent_2.link.core)

local v2 = {__index = OperationData}
local u50 = setmetatable(
    {},
    v2
)
u50.__index = u50

function u50.new(a1)
    -- Line: 83
    -- upvalues: OperationData (val), Boolean (val), DocumentType (val), u50 (val)
    -- types: a1: table
    local u5 = OperationData.new(a1.options, a1.context)

    function u5.runMutation(a1) -- Line: 92; upvalues: u5 (val), Boolean (upval); types: a1: table?
        if a1 == nil then
            a1 = {}
        end

        u5:onMutationStart()

        local u9 = u5:generateNewMutationId()

        return ((u5:mutate(a1)):andThen(function(a1) -- Line: 100; upvalues: u5 (upval), u9 (val)
            u5:onMutationCompleted(a1, u9)
            return a1
        end)):catch(function(a1) -- Line: 104; upvalues: u5 (upval), u9 (val), Boolean (upval)
            local v1 = u5:getOptions()
            local onError = v1.onError

            u5:onMutationError(a1, u9)

            if Boolean.toJSBoolean(onError) then
                onError(v1, a1)
                return {errors = a1}
            end

            error(a1)
        end)
    end

    u5:verifyDocumentType(a1.options.mutation, DocumentType.Mutation)

    u5.result = a1.result
    u5.setResult = a1.setResult
    u5.mostRecentMutationId = 0

    return (setmetatable(u5, u50))
end

function u50.execute(a1, a2) -- Line: 127; upvalues: DocumentType (val), Object (val)
    a1.isMounted = true
    a1:verifyDocumentType((a1:getOptions()).mutation, DocumentType.Mutation)

    return {
        a1.runMutation,
        (Object.assign(
            {},
            a2,
            {client = a1:refreshClient().client}
        )),
    }
end

function u50.afterExecute(a1) -- Line: 133
    a1.isMounted = true
    return function(...) -- Line: 135; upvalues: a1 (val)
        return a1:unmount(...)
    end
end

function u50.cleanup(a1) -- Line: 140
end

function u50:mutate(a2) -- Line: 144; upvalues: mergeOptions (val)
    return (self:refreshClient()).client:mutate((mergeOptions(self:getOptions(), a2)))
end

function u50:onMutationStart() -- Line: 148
    if not self.result.loading and not self:getOptions().ignoreResults then
        self:updateResult({loading = true, called = true})
    end
end

function u50:onMutationCompleted(a2, a3)
    -- Line: 160
    -- upvalues: ApolloError (val), Boolean (val)
    -- types: self: table, a3: number
    local v1 = self:getOptions()
    local onCompleted = v1.onCompleted
    local ignoreResults = v1.ignoreResults
    local data = a2.data
    local errors = a2.errors
    local v2 = if not errors or not (#errors > 0) then
        nil
    else
        ApolloError.new({graphQLErrors = errors})

    local function callOncomplete() -- Line: 172; upvalues: Boolean (upval), onCompleted (val), data (val)
        if Boolean.toJSBoolean(onCompleted) then
            return onCompleted(data)
        end

        return nil
    end

    if self:isMostRecentMutation(a3) and not ignoreResults then
        self:updateResult({called = true, loading = false, data = data, error = v2})
    end

    if not Boolean.toJSBoolean(onCompleted) then
        return
    end

    onCompleted(data)
end

function u50:onMutationError(a2, a3) -- Line: 191; types: self: table, a3: number
    if self:isMostRecentMutation(a3) then
        self:updateResult({loading = false, called = true, error = a2})
    end
end

function u50:generateNewMutationId() -- Line: 202
    self.mostRecentMutationId = self.mostRecentMutationId + 1
    return self.mostRecentMutationId
end

function u50:isMostRecentMutation(a2) -- Line: 207; types: self: table, a2: number
    return self.mostRecentMutationId == a2
end

function u50:updateResult(a2) -- Line: 211; upvalues: equal (val); types: self: table, a2: table
    if not self.isMounted then
        return nil
    end

    if self.previousResult and equal(self.previousResult, a2) then
        return nil
    end

    self:setResult(a2)

    self.previousResult = a2

    return a2
end

v1.MutationData = u50

return v1