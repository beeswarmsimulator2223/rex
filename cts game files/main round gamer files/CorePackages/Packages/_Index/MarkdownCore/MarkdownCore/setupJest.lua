-- Script path: game:GetService("CorePackages").Packages._Index.MarkdownCore.MarkdownCore.setupJest
-- Decompile time: 3.64 ms

local Parent = (script:FindFirstAncestor("MarkdownCore")).Parent
local JestGlobals = require(Parent.Dev.JestGlobals)
local beforeAll = JestGlobals.beforeAll
local expect = JestGlobals.expect
local jest = JestGlobals.jest

local function toWarnWith(a1, a2, a3) -- Line: 7; upvalues: jest (val), expect (val)
    local u3 = false
    local u4 = ""
    local v1 = (jest.spyOn(jest.globalEnv, "warn")).mockImplementation(function(a1)
        -- Line: 10
        -- upvalues: expect (upval), a3 (val), u3 (ref), u4 (ref)
        print("WARN", a1)

        local success, err = pcall(function() -- Line: 12; upvalues: expect (upval), a1 (val), a3 (upval)
            expect(a1).toEqual(a3)
        end)

        if success then
            u3 = true
            u4 = err
        end
    end)
    local success, err = pcall(a2)

    if not success then
        v1:mockRestore()
        error(err)
    end

    local v2 = if not u3 then
        function() -- Line: 33; upvalues: a3 (val)
            return (("Expected to warn with string containing \"%*\" but did not find a match"):format(a3))
        end
    else
        function() -- Line: 29; upvalues: a3 (val), u4 (ref)
            return (("Expected never to warn with string containing \"%*\" but got \"%*\""):format(a3, u4))
        end
    v1:mockRestore()

    return {message = v2, pass = u3}
end

local function toWarn(a1, a2) -- Line: 44; upvalues: jest (val)
    local u2 = 0
    local v1 = (jest.spyOn(jest.globalEnv, "warn")).mockImplementation(function(a1) -- Line: 46; upvalues: u2 (ref)
        print("WARN", a1)

        u2 = u2 + 1
    end)
    local success, err = pcall(a2)

    if not success then
        v1:mockRestore()
        error(err)
    end

    local v2 = if not (u2 > 0) then
        function() -- Line: 63
            return "Expected to warn but never did"
        end
    else
        function() -- Line: 59; upvalues: u2 (ref)
            return (("Expected never to warn but got %* warnings"):format(u2))
        end
    v1:mockRestore()

    return {message = v2, pass = u2 > 0}
end

beforeAll(function() -- Line: 75; upvalues: expect (val), toWarnWith (val), toWarn (val)
    expect.extend({toWarnWith = toWarnWith, toWarn = toWarn})
end)