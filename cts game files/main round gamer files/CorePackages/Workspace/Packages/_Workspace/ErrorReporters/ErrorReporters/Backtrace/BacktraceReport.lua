-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ErrorReporters.ErrorReporters.Backtrace.BacktraceReport
-- Decompile time: 21.28 ms

local Parent = script:FindFirstAncestor("ErrorReporters").Parent
local HttpService = game:GetService("HttpService")
local Cryo = require(Parent.Cryo)
local t = require(Parent.t)
local ProcessErrorStack = require(script.Parent.Parent.ProcessErrorStack)
local v1 = t.strictInterface({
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
local v2 = t.strictInterface({
    name = t.optional(t.string),
    fault = t.optional(t.boolean),
    stack = t.optional(t.array(v1)),
})
local v3 = t.strictInterface({name = t.string, registers = t.map(t.string, t.string)})
local v4 = t.strictInterface({
    text = t.optional(t.string),
    startLine = t.optional(t.number),
    startColumn = t.optional(t.number),
    startPos = t.optional(t.number),
    path = t.optional(t.string),
    tabWidth = t.optional(t.number),
})
local v5 = t.strictInterface({read = t.boolean, write = t.boolean, exec = t.boolean})
local v6 = t.strictInterface({
    start = t.string,
    size = t.optional(t.number),
    data = t.optional(t.string),
    perms = t.optional(v5),
})
local v7 = t.strictInterface({
    start = t.string,
    size = t.number,
    code_file = t.optional(t.string),
    version = t.optional(t.string),
    debug_file = t.optional(t.string),
    debug_identifier = t.optional(t.string),
    debug_file_exists = t.optional(t.boolean),
})
local v8 = t.optional(t.map(t.string, t.some(t.string, t.number, t.boolean)))
local v9 = t.optional(
    t.map(
        t.string,
        function(a1) -- Line: 76; upvalues: t (val)
            local checkTypeRecursive

            function checkTypeRecursive(a1) -- Line: 77; upvalues: checkTypeRecursive (val), t (upval)
                local v1, v2

                if type(a1) ~= "table" then
                    return t.some(t.string, t.number, t.boolean)(a1)
                end

                for k, v in pairs(a1) do
                    v1, v2 = checkTypeRecursive(v)

                    if not v1 then
                        return false, string.format("error when checking key: %s - %s", k, v2)
                    end
                end

                return true
            end

            return checkTypeRecursive(a1)
        end
    )
)
local u212 = t.intersection(
    t.strictInterface({
        uuid = t.string,
        timestamp = t.number,
        lang = t.string,
        langVersion = t.string,
        agent = t.string,
        agentVersion = t.string,
        threads = t.map(t.string, v2),
        mainThread = t.string,
        attributes = v8,
        annotations = v9,
        symbolication = t.optional(t.literal("minidump")),
        entryThread = t.optional(t.string),
        arch = t.optional(v3),
        fingerprint = t.optional(t.string),
        classifiers = t.optional(t.array(t.string)),
        sourceCode = t.optional(t.map(t.string, v4)),
        memory = t.optional(t.array(v6)),
        modules = t.optional(t.array(v7)),
    }),
    function(a1) -- Line: 121
        local stack
        local v1 = false

        for k, v in pairs(a1.threads) do
            stack = v.stack

            if stack ~= nil then
                for i, i2 in ipairs(stack) do
                    if i2.registers ~= nil then
                        v1 = true
                        break
                    end
                end
            end

            if v1 then
                break
            end
        end

        if v1 and a1.arch == nil then
            return false, "arch must exist if you want to have registers in the stack"
        end

        return true
    end
)
local u213 = {IAttributes = v8, IAnnotations = v9}
u213.__index = u213

local function v10(a1) -- Line: 154; upvalues: Cryo (val)
    if a1 and type(a1) == "table" then
        local v1 = Cryo.Dictionary.keys(a1)

        if #v1 > 0 then
            local v2 = a1[v1[1]]

            if v2 and v2.path ~= nil then
                return v2.path
            end
        end
    end

    return ""
end

function u213.validate(a1) -- Line: 167; upvalues: u212 (val)
    return u212(a1)
end

function u213.new() -- Line: 172; upvalues: HttpService (val), u213 (val)
    local v1 = {
        lang = "lua",
        langVersion = "Roblox",
        agent = "backtrace-Lua",
        agentVersion = "0.1.0",
        mainThread = "default",
        uuid = HttpService:GenerateGUID(false):lower(),
        timestamp = os.time(),
        threads = {},
    }
    setmetatable(v1, u213)

    return v1
end

function u213:addAttributes(a2) -- Line: 189; upvalues: Cryo (val)
    if type(a2) ~= "table" then
        warn("Cannot add attributes of type: ", (type(a2)))
        return
    end

    self.attributes = Cryo.Dictionary.join(
        self.attributes or {},
        a2
    )
end

function u213:addAnnotations(a2) -- Line: 202; upvalues: Cryo (val)
    if type(a2) ~= "table" then
        warn("Cannot add annotations of type: ", (type(a2)))
        return
    end

    self.annotations = Cryo.Dictionary.join(
        self.annotations or {},
        a2
    )
end

function u213:addStackToThread(a2, a3) -- Line: 215; upvalues: Cryo (val)
    self.threads = Cryo.Dictionary.join(
        self.threads,
        {[a3] = {name = a3, stack = a2}}
    )
end

function u213:addStackToMainThread(a2) -- Line: 228
    self:addStackToThread(a2, self.mainThread)
end

function u213.fromMessageAndStack(a1, a2) -- Line: 232; upvalues: u213 (val), ProcessErrorStack (val), Cryo (val)
    local path
    local v1 = u213.new()

    v1:addAttributes({["error.message"] = a1})

    local v2, v3 = ProcessErrorStack(a2)
    v1:addStackToMainThread(v2)

    v1.sourceCode = v3
    local v4 = {}
    local sourceCode = v1.sourceCode

    if not sourceCode or type(sourceCode) ~= "table" then
        path = ""
    else
        local v5 = Cryo.Dictionary.keys(sourceCode)

        if not (#v5 > 0) then
            path = ""
        else
            local v6 = sourceCode[v5[1]]
            path = if not v6 then "" else if v6.path == nil then "" else v6.path
        end
    end

    v4.MainSourcePath = path
    v1:addAttributes(v4)

    return v1
end

function u213.fromDetails(a1) -- Line: 250; upvalues: u213 (val), ProcessErrorStack (val), Cryo (val)
    local path, v1, v2, v3
    local v4 = u213.new()

    v4:addAttributes({["error.message"] = a1.message})

    v4.sourceCode = {}
    local v5 = 0

    for i, v in ipairs(a1.stacks) do
        v2, v3, v1 = ProcessErrorStack(v, v5)

        if i ~= 1 then
            v4:addStackToThread(v2, "stack" .. i)
        else
            v4:addStackToMainThread(v2)
        end

        v4.sourceCode = Cryo.Dictionary.join(v4.sourceCode, v3)
        v5 = v1
    end

    v4:addAnnotations(a1.annotations)

    local v6 = {}
    local sourceCode = v4.sourceCode

    if not sourceCode or type(sourceCode) ~= "table" then
        path = ""
    else
        v2 = Cryo.Dictionary.keys(sourceCode)

        if not (#v2 > 0) then
            path = ""
        else
            v3 = sourceCode[v2[1]]
            path = if not v3 then "" else if v3.path == nil then "" else v3.path
        end
    end

    v6.MainSourcePath = path
    v4:addAttributes(v6)

    return v4
end

return u213