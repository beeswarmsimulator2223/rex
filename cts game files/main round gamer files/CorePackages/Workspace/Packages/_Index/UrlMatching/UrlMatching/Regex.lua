-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.UrlMatching.UrlMatching.Regex
-- Decompile time: 4.17 ms

local function group(a1, a2) -- Line: 29; types: a2: string
    return "(" .. a2 .. (if type(a1) ~= "string" then table.concat(a1, "|") else a1) .. ")"
end

return {
    SLASH = "\\/",
    QUESTION = "\\?",
    DASH = "\\-",
    DOT = "\\.",
    HASH = "\\#",
    COLON = "\\:",
    STRING_START = "^",
    STRING_END = "$",
    NON_WHITESPACE = "\\S",
    WHITESPACE = "\\s",
    ALPHANUMERIC = "\\w",
    oneOf = function(a1) -- Line: 33
        return "("
            .. "?:" .. (if type(a1) ~= "string" then table.concat(a1, "|") else a1) .. ")"
    end,
    capture = function(a1) -- Line: 37
        return "("
            .. "" .. (if type(a1) ~= "string" then table.concat(a1, "|") else a1) .. ")"
    end,
    zeroOrOneOf = function(a1) -- Line: 41
        return ("("
            .. "?:" .. (if type(a1) ~= "string" then table.concat(a1, "|") else a1) .. ")")
            .. "?"
    end,
    zeroOrMore = function(a1) -- Line: 65
        return ("("
            .. "?:" .. (if type(a1) ~= "string" then table.concat(a1, "|") else a1) .. ")")
            .. "*"
    end,
    oneOrMore = function(a1) -- Line: 61
        return ("("
            .. "?:" .. (if type(a1) ~= "string" then table.concat(a1, "|") else a1) .. ")")
            .. "+"
    end,
    lookahead = function(a1) -- Line: 45
        return "("
            .. "?=" .. (if type(a1) ~= "string" then table.concat(a1, "|") else a1) .. ")"
    end,
    lookbehind = function(a1) -- Line: 53
        return "("
            .. "?<=" .. (if type(a1) ~= "string" then table.concat(a1, "|") else a1) .. ")"
    end,
    negativeLookahead = function(a1) -- Line: 49
        return "("
            .. "?!" .. (if type(a1) ~= "string" then table.concat(a1, "|") else a1) .. ")"
    end,
    negativeLookbehind = function(a1) -- Line: 57
        return "("
            .. "?<!" .. (if type(a1) ~= "string" then table.concat(a1, "|") else a1) .. ")"
    end,
    matchWhole = function(a1) -- Line: 69; types: a1: string
        return "^" .. a1 .. "$"
    end,
    regexOr = function(a1, a2) -- Line: 73; types: a1: string, a2: string
        return a1 .. "|" .. a2
    end,
    set = function(a1) -- Line: 77; types: a1: string
        return "[" .. a1 .. "]"
    end,
    notSet = function(a1) -- Line: 81; types: a1: string
        return "[" .. "^" .. a1 .. "]"
    end,
}