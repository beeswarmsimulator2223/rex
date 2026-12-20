-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericAbuseReporting.GenericAbuseReporting.BeduiV2.Utils.Translate.translate
-- Decompile time: 8.99 ms

local v1
local GenericAbuseReporting = script:FindFirstAncestor("GenericAbuseReporting")
local Parent = GenericAbuseReporting.Parent
local Foundation = require(Parent.Foundation)
local SharedFlags = require(Parent.SharedFlags)
local getIconRichText = Foundation.Utility.getIconRichText
local IconName = Foundation.Enums.IconName
local v2 = game:DefineFastFlag("AbuseReportLinkIconNonBreakingSpace", false)
local FFlagAbuseReportTranslateColorWrapper = require(GenericAbuseReporting.Flags.FFlagAbuseReportTranslateColorWrapper)
local FFlagUpdateTranslateInReportRevamp = SharedFlags.FFlagUpdateTranslateInReportRevamp
local u28 = if not v2 then " " else " "

local function getWrappedText(a1, a2)
    -- Line: 70
    -- upvalues: u28 (val), getIconRichText (val), IconName (val)
    -- types: a1: table, a2: string
    local v1 = "{" .. a1.type .. "Start}"
    local v2 = "{" .. a1.type .. "End}"

    if a1.type == "link" then
        if a2:find(v1) ~= nil and a2:find(v2) ~= nil then
            return string.gsub(a2, ("%*(.-)%*"):format(v1, v2), "%1" .. u28 .. getIconRichText(IconName.ArrowUpRightFromSquare)),
                a1
        end

        return a2, nil
    end

    if a1.type == "strong" then
        return string.gsub(string.gsub(a2, v1, "<b>"), v2, "</b>"), nil
    end

    warn("Unknown wrapper type: " .. tostring(a1.type))

    return a2, nil
end

local function getWrappedTextByKey(a1, a2, a3, a4, a5)
    -- Line: 97
    -- upvalues: u28 (val), getIconRichText (val), IconName (val)
    -- types: a1: string, a2: table, a3: string, a4: string?, a5: boolean?
    local v1 = string.gsub(a1, "%p", "%%%0")
    local v2 = "{" .. v1 .. "Start}"
    local v3 = "{" .. v1 .. "End}"

    if a2.type ~= "link" then
        if a2.type == "strong" then
            return string.gsub(string.gsub(a3, v2, "<b>"), v3, "</b>"), nil
        end

        return a3, nil
    end

    if a3:find(v2) ~= nil and a3:find(v3) ~= nil then
        local v4 = (if not a5 then "%1" else "<u>%1</u>")
            .. u28 .. getIconRichText(IconName.ArrowUpRightFromSquare)

        if a2.variant == "link" and a4 then
            v4 = ("<font color=\"%*\">%*</font>"):format(a4, v4)
        end

        return string.gsub(a3, ("%*(.-)%*"):format(v2, v3), v4), a2
    end

    return a3, nil
end

local u42 = "{" .. (if not FFlagAbuseReportTranslateColorWrapper then "%w+" else "[%w_%.%-]+") .. "Start}"
local u46 = "{" .. v1 .. "End}"

local function stripWrapperTags(a1) -- Line: 133; upvalues: u42 (val), u46 (val); types: a1: string
    return ((a1:gsub(u42 .. "(.-)(" .. u46 .. ")", "%1")):gsub(u42, ""):gsub(u46, ""))
end

local u48 = nil

local function resolveParams(a1, a2) -- Line: 143; upvalues: u48 (ref); types: a1: table, a2: table?
    if a2 == nil then
        return nil
    end

    local v1 = {}

    for k, v in pairs(a2) do
        if type(v) ~= "string" then
            v1[k] = (u48(a1, v))
        else
            v1[k] = v
        end
    end

    return v1
end

function u48(a1, a2)
    -- Line: 238
    -- upvalues: FFlagUpdateTranslateInReportRevamp (val), resolveParams (val), u42 (val), u46 (val)
    -- types: a1: table
    if a2 == nil then
        return ""
    end

    if type(a2) == "string" then
        return a2
    end

    local v1 = a2["$translate"]
    local params = a2.params
    local v2 = nil

    if FFlagUpdateTranslateInReportRevamp then
        v2 = resolveParams(a1, params)
    end

    local v3 = a1[v1] or v1

    if not FFlagUpdateTranslateInReportRevamp then
        if params ~= nil then
            v3 = v3:gsub("{(.-)}", params)
        end
    elseif v2 ~= nil then
        v3 = v3:gsub("{(.-)}", v2)
    elseif params ~= nil then
        v3 = v3:gsub("{(.-)}", params)
    end

    return (v3:gsub(u42 .. "(.-)(" .. u46 .. ")", "%1"):gsub(u42, ""):gsub(u46, ""))
end

return {
    mergeTranslationParams = function(a1, a2) -- Line: 42; types: a2: table
        if type(a1) == "string" then
            return a1
        end

        local v1 = {}

        if a1.params then
            for k, v in pairs(a1.params) do
                v1[k] = v
            end
        end

        for k2, i in pairs(a2) do
            v1[k2] = i
        end

        return {["$translate"] = a1["$translate"], params = v1, wrappers = a1.wrappers}
    end,
    translateIntoString = u48,
    translateIntoRichTextString = function(a1, a2, a3, a4)
        -- Line: 168
        -- upvalues: FFlagUpdateTranslateInReportRevamp (val), resolveParams (val)
        -- upvalues: FFlagAbuseReportTranslateColorWrapper (val), getWrappedTextByKey (val), u42 (val), u46 (val)
        -- upvalues: getWrappedText (val)
        -- types: a1: table, a3: string?, a4: boolean?
        if a2 == nil then
            return "", nil
        end

        if type(a2) == "string" then
            return a2, nil
        end

        if type(a2) ~= "table" then
            return (tostring(a2)), nil
        end

        local v1 = a2["$translate"]

        if v1 and type(v1) == "string" then
            local v2, v3, v4
            local params = a2.params
            local v5 = nil

            if FFlagUpdateTranslateInReportRevamp then
                v5 = resolveParams(a1, params)
            end

            local v6 = a1[v1] or v1
            local v7 = nil

            if not FFlagUpdateTranslateInReportRevamp then
                if params ~= nil then
                    v6 = v6:gsub("{(.-)}", params)
                end
            elseif v5 ~= nil then
                v6 = v6:gsub("{(.-)}", v5)
            elseif params ~= nil then
                v6 = v6:gsub("{(.-)}", params)
            end

            if FFlagAbuseReportTranslateColorWrapper then
                if a2.wrappers then
                    for k2, i in pairs(a2.wrappers) do
                        v3, v4 = getWrappedTextByKey(k2, i, v6, a3, a4)
                        v6 = v3
                        v2 = v4

                        if v2 ~= nil and v7 == nil then
                            v7 = v2
                        end
                    end
                end

                return v6:gsub(u42 .. "(.-)(" .. u46 .. ")", "%1"):gsub(u42, ""):gsub(u46, ""), v7
            end

            if a2.wrappers then
                for k, v in pairs(a2.wrappers) do
                    v3, v4 = getWrappedText(v, v6)
                    v6 = v3
                    v2 = v4

                    if v2 ~= nil and v7 == nil then
                        v7 = v2
                    end
                end
            end

            return v6, v7
        end

        return "", nil
    end,
}