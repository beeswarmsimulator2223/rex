-- Script path: game:GetService("CorePackages").Packages._Index.GraphQL.GraphQL.TestMatchers.toThrow
-- Decompile time: 1.60 ms

return function(a1, a2, a3) -- Line: 16; types: a1: function, a2: string?, a3: boolean?
    local success, err = pcall(a1)

    if success then
        return {pass = false, message = "Expected function to throw"}
    end

    if typeof(a2) ~= "string" then
        return {pass = true, message = "Expected function not to throw"}
    end

    local message_2 = nil

    if typeof(err) == "string" then
        message_2 = err
    elseif typeof(err) == "table" and typeof(err.message) == "string" then
        message_2 = err.message
    end

    if message_2 == nil then
        return {
            pass = false,
            message = string.format("Matcher Error:\nExpected function to throw a string or an Error object, but it threw an error of type '%s'.\nYou may wish to use `pcall` instead and run custom expectations on the returned error", (typeof(err))),
        }
    end

    if message_2:find(a2, 1, not a3) ~= nil then
        return {
            pass = true,
            message = string.format("Expected function not to throw with '%s'", a2),
        }
    end

    return {
        pass = false,
        message = string.format("Expected function to throw with\n'%s'\nbut threw\n'%s'\ninstead", a2, message_2),
    }
end