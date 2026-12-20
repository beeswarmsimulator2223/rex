-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ErrorReporters.ErrorReporters.Sentry.ErrorReport
-- Decompile time: 12.87 ms

local Parent = script:FindFirstAncestor("ErrorReporters").Parent
local Cryo = require(Parent.Cryo)
local t = require(Parent.t)

require(Parent.SentrySdk)

local ProcessErrorStack = require(script.Parent.Parent.ProcessErrorStack)
local Constants = require(script.Parent.Constants)
local v1 = t.optional(t.map(t.string, t.some(t.string, t.number, t.boolean)))
local v2 = t.optional(
    t.map(
        t.string,
        function(a1) -- Line: 58; upvalues: t (val)
            local checkTypeRecursive

            function checkTypeRecursive(a1) -- Line: 59; upvalues: checkTypeRecursive (val), t (upval)
                local v1, v2

                if type(a1) ~= "table" then
                    return (t.some(t.string, t.number, t.boolean)(a1)), nil
                end

                for k, v in pairs(a1) do
                    v1, v2 = checkTypeRecursive(v)

                    if not v1 then
                        return false,
                            string.format("error when checking key: %s - %s", k, v2 or "unknown error")
                    end
                end

                return true, nil
            end

            local v1, v2 = checkTypeRecursive(a1)

            return v1, v2
        end
    )
)
local v3 = t.optional(t.map(t.string, (t.map(t.string, t.some(t.string, t.number, t.boolean)))))
local v4 = t.optional(
    t.array(
        (t.interface({
            type = t.optional(t.string),
            category = t.optional(t.string),
            message = t.optional(t.string),
            data = t.optional(t.table),
            level = t.optional(t.string),
            timestamp = t.optional(t.number),
            origin = t.optional(t.string),
        }))
    )
)
local v5 = t.strictInterface({
    guessed_frame = t.optional(t.boolean),
    funcName = t.optional(t.string),
    address = t.optional(t.string),
    line = t.optional(t.string),
    column = t.optional(t.string),
    sourceCode = t.optional(t.string),
    library = t.optional(t.string),
    debug_identifier = t.optional(t.string),
    faulted = t.optional(t.boolean),
    registers = t.optional(t.map(t.string, t.some(t.string, t.number))),
})
local u162 = t.intersection(
    t.strictInterface({
        threads = t.map(
            t.string,
            (t.strictInterface({
                name = t.optional(t.string),
                fault = t.optional(t.boolean),
                stack = t.optional(t.array(v5)),
            }))
        ),
        message = t.optional(t.string),
        level = t.optional(t.string),
        attributes = v1,
        annotations = v2,
        tags = t.optional(t.map(t.string, t.string)),
        customMetadata = v3,
        breadcrumbs = v4,
        timestamp = t.optional(t.number),
    })
)
local u163 = {IAttributes = v1, IAnnotations = v2, ICustomMetadata = v3, IBreadcrumbs = v4}
u163.__index = u163

function u163.validate(a1) -- Line: 170; upvalues: u162 (val)
    return u162(a1)
end

function u163.new() -- Line: 180; upvalues: u163 (val)
    local v1 = {
        threads = {},
        attributes = {},
        annotations = {},
        customMetadata = {},
        breadcrumbs = {},
    }
    setmetatable(v1, u163)

    return v1
end

function u163.addAttributes(a1, a2) -- Line: 199; upvalues: Cryo (val); types: a1: table, a2: table
    if type(a2) ~= "table" then
        warn("Cannot add attributes of type: ", (type(a2)))
        return
    end

    a1.attributes = Cryo.Dictionary.join(a1.attributes, a2)
end

function u163:addAnnotations(a2) -- Line: 217; upvalues: Cryo (val); types: self: table, a2: table
    if type(a2) ~= "table" then
        warn("Cannot add annotations of type: ", (type(a2)))
        return
    end

    self.annotations = Cryo.Dictionary.join(self.annotations, a2)
end

local function sanitizeCustomMetadataGroup(a1) -- Line: 239
    local v1

    if type(a1) ~= "table" then
        return nil
    end

    local v2 = {}

    for k, v in pairs(a1) do
        v1 = type(v)

        if v1 == "string" or v1 == "number" or v1 == "boolean" then
            v2[k] = v
        end
    end

    if next(v2) == nil then
        return nil
    end

    return v2
end

function u163.addCustomMetadata(a1, a2)
    -- Line: 271
    -- upvalues: sanitizeCustomMetadataGroup (val), Cryo (val)
    -- types: a1: table, a2: table
    local v1, v2

    if type(a2) ~= "table" then
        warn("Cannot add custom metadata of type: ", (type(a2)))
        return
    end

    local customMetadata = a1.customMetadata

    for k, v in pairs(a2) do
        v1 = sanitizeCustomMetadataGroup(v)

        if v1 ~= nil then
            v2 = customMetadata[k]

            if v2 == nil then
                customMetadata[k] = v1
            else
                customMetadata[k] = (Cryo.Dictionary.join(v2, v1))
            end
        end
    end

    a1.customMetadata = customMetadata
end

function u163:addBreadcrumb(a2) -- Line: 304
    if type(a2) ~= "table" then
        warn("Cannot add breadcrumb of type: ", (type(a2)))
        return
    end

    local v1 = {
        type = a2.type or "default",
        category = a2.category,
        message = a2.message,
        data = a2.data,
        level = a2.level or "info",
        origin = a2.origin,
    }
    local timestamp = a2.timestamp or os.time()
    v1.timestamp = timestamp

    table.insert(self.breadcrumbs, v1)
end

function u163.addBreadcrumbs(a1, a2) -- Line: 331; types: a1: table, a2: table
    if type(a2) ~= "table" then
        warn("Cannot add breadcrumbs of type: ", (type(a2)))
        return
    end

    for i, v in ipairs(a2) do
        a1:addBreadcrumb(v)
    end
end

function u163.fromMessageAndStack(a1, a2, a3)
    -- Line: 350
    -- upvalues: u163 (val), Constants (val), ProcessErrorStack (val)
    -- types: a1: string, a2: string
    local v1 = u163.new()
    v1.message = a1
    v1.level = a3 or Constants.DEFAULT_ERROR_LEVEL
    local v2, v3 = ProcessErrorStack(a2)

    for i, j in v2 do
        if j.sourceCode and v3[j.sourceCode] then
            j.sourceCode = v3[j.sourceCode].path
        end
    end

    v1.threads = {main = {name = "main", stack = v2}}

    return v1
end

function u163.fromDetails(a1) -- Line: 382; upvalues: u163 (val), Constants (val); types: a1: table
    local v1

    if not a1.stack then
        v1 = u163.new()
        v1.message = a1.message
        local level = a1.level or Constants.DEFAULT_ERROR_LEVEL
        v1.level = level
    else
        v1 = u163.fromMessageAndStack(a1.message, a1.stack, a1.level)
    end

    if a1.annotations then
        v1:addAnnotations(a1.annotations)
    end

    return v1
end

return u163