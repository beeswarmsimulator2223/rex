-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.UrlMatching.UrlMatching.UrlMatcher
-- Decompile time: 10.64 ms

local Parent = script.Parent.Parent
local matchAllRegex = require(script.Parent.matchAllRegex)
local Cryo = require(Parent.Cryo)
local RegExp = require(Parent.RegExp)
local StringTrim = (require(Parent.StringUtilities)).StringTrim
local Regex = require(script.Parent.Regex)

require(script.Parent.Types)

local Constants = require(script.Parent.Constants)
local u33 = {
    protocolStrict = false,
    subdomainStrict = true,
    trimPunctuation = false,
    protocolPatterns = {"https?"},
    subdomainPatterns = {"www"},
}
u33.domainsPatterns = {Constants.ANY_DOMAIN_PATTERN}
local u40 = {}
u40.__index = u40

function u40.new(a1)
    -- Line: 66
    -- upvalues: Cryo (val), u33 (val), Regex (val), Constants (val), RegExp (val), u40 (val)
    local v1 = Cryo.Dictionary.union(
        u33,
        a1 or {}
    )
    local v2 = (Regex.oneOf(v1.protocolPatterns))
        .. Regex.COLON .. Regex.SLASH .. Regex.SLASH
    local v3 = Regex.oneOf({Regex.negativeLookbehind(Regex.ALPHANUMERIC), v2})
    local v4 = Regex.negativeLookahead(v2)
    local v5 = (Regex.oneOf(v1.subdomainPatterns)) .. Regex.DOT
    local v6 = Regex.oneOf(v1.domainsPatterns)
    local v7 = if v1.pathPatterns == nil then "" else Regex.oneOf(v1.pathPatterns)
    local zeroOrMore = Regex.zeroOrMore
    local v8 = Regex.zeroOrOneOf(Regex.QUESTION .. Regex.zeroOrMore(v4 .. Constants.QUERY_CHAR))
    local v9 = Regex.zeroOrOneOf(Regex.HASH .. Regex.zeroOrMore(v4 .. Constants.FRAGMENT_CHAR))
    local v10 = Regex.oneOf({
        Regex.lookahead(v2),
        Regex.negativeLookahead(Regex.ALPHANUMERIC),
        Regex.STRING_END,
    })
    local v11 = {
        _urlPattern = RegExp(
            (Regex.capture(if not v1.protocolStrict then v3 else v2))
                .. (Regex.capture(if not v1.subdomainStrict then Regex.zeroOrOneOf(v5) else Regex.oneOf(v5)))
                    .. (Regex.capture(v6))
                        .. (Regex.capture(
                            (Regex.capture(v7))
                                .. (zeroOrMore({
                                    Regex.SLASH
                                        .. Regex.oneOrMore(v4 .. Constants.PATH_CHAR),
                                }))
                                    .. Regex.zeroOrOneOf(Regex.SLASH)
                        ))
                            .. (Regex.capture(v8)) .. (Regex.capture(v9)) .. v10,
            "m"
        ),
        _trimPunctuation = v1.trimPunctuation,
        match = u40.match,
    }

    setmetatable(v11, u40)

    return v11
end

function u40.default() -- Line: 108; upvalues: u40 (val), u33 (val)
    return u40.new(u33)
end

function u40.match(a1, a2)
    -- Line: 119
    -- upvalues: matchAllRegex (val), StringTrim (val)
    -- types: a1: table, a2: string
    local u2 = {}
    local u3 = 0
    local success, err = pcall(function()
        -- Line: 122
        -- upvalues: matchAllRegex (upval), a2 (val), a1 (val), u3 (ref), StringTrim (upval), u2 (val)
        local capturedGroups, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16
        local v17 = matchAllRegex(a2:lower(), a1._urlPattern)
        local v18 = nil
        local v19 = nil

        for i, j in v17, v18, v19 do
            v13 = u3 + j.index
            v14 = v13 + #j.matchedText - 1
            u3 = v14

            if a1._trimPunctuation and not j.matchedText:match("%b()$") then
                v15 = StringTrim(
                    j.matchedText,
                    "%?%.%!%,%;%:%(%)",
                    {right = true}
                )

                if v15 ~= j.matchedText then
                    j = matchAllRegex(v15, a1._urlPattern)[1]
                end

                v14 = v13 + #v15 - 1
            end

            capturedGroups = j.capturedGroups
            v15, v16, v1, v2, v3, v4, v5 = unpack(capturedGroups)
            v6 = a2:sub(v13, v14)
            v7 = #v15 + 1 + #v16 + #v1
            v8 = v7 + #v2
            v9 = v8 + #v4
            v10 = v6:sub(v7, v8 - 1)
            v11 = v6:sub(v8, v9 - 1)
            v12 = v6:sub(v9, v9 + #v5 - 1)

            table.insert(
                u2,
                {
                    startIndex = v13,
                    endIndex = v14,
                    matchedPath = v3,
                    url = {
                        fullText = v6,
                        protocol = StringTrim(
                            v15,
                            ":/",
                            {right = true}
                        ),
                        subdomain = StringTrim(
                            v16,
                            ".",
                            {right = true}
                        ),
                        domain = v1,
                        path = v10,
                        query = if v11 == "" then nil else StringTrim(
                            v11,
                            "?",
                            {left = true}
                        ),
                        fragment = if v12 == "" then nil else StringTrim(
                            v12,
                            "#",
                            {left = true}
                        ),
                    },
                }
            )
        end

        return u2
    end)

    if success then
        return err or {}
    end

    warn("UrlMatcher:match failed: " .. tostring(err))

    return {}
end

return u40