-- Script path: game:GetService("CorePackages").Packages._Index.SocialLibraries.SocialLibraries.TestingAnalytics.validateEventList
-- Decompile time: 3.60 ms

local SocialLibraries = script:FindFirstAncestor("SocialLibraries")
local dependencies = require(SocialLibraries.dependencies)
local llama = dependencies.llama
local Enums = require(script.Parent.Parent.Analytics.Enums)
local Contexts = Enums.Contexts
local EventTypes = Enums.EventTypes
local SubPages = Enums.SubPages
local Pages = Enums.Pages

require(script.Parent.Parent.Analytics.FireEvent.Types)

local isEnum = require(script.Parent.Parent.Utils.isEnum)
local t = dependencies.t
local formatKeyValidationError = require(script.Parent.formatKeyValidationError)
local formatErrorForIncorrectKey = require(script.Parent.formatErrorForIncorrectKey)
local u56 = t.strictInterface({
    context = t.any,
    eventType = t.any,
    additionalInfo = t.optional(t.table),
    formatRulesForAdditionalInfo = t.optional(t.table),
})

return function(a1, a2)
    -- Line: 23
    -- upvalues: llama (val), isEnum (val), Contexts (val), formatKeyValidationError (val), EventTypes (val)
    -- upvalues: formatErrorForIncorrectKey (val), u56 (val), SubPages (val), Pages (val)
    -- types: a2: table?
    llama.Dictionary.map(
        a1,
        function(a1, a2_2)
            -- Line: 24
            -- upvalues: isEnum (upval), Contexts (upval), formatKeyValidationError (upval), EventTypes (upval)
            -- upvalues: formatErrorForIncorrectKey (upval), u56 (upval), SubPages (upval), Pages (upval), llama (upval)
            -- upvalues: a2 (val)
            local u7 = if not isEnum(a2_2) then a2_2 else a2_2.rawValue()
            assert(Contexts.isEnumValue(a1.context), (formatKeyValidationError("context", "a Context enum", u7)))
            assert(EventTypes.isEnumValue(a1.eventType), (formatKeyValidationError("eventType", "an EventType enum", u7)))

            local v1 = true

            if type(a1.additionalInfo) ~= "table" then
                v1 = a1.additionalInfo == nil
            end

            assert(v1, (formatKeyValidationError("additionalInfo", "nil or a table", u7)))

            v1 = true

            if type(a1.formatRulesForAdditionalInfo) ~= "table" then
                v1 = a1.formatRulesForAdditionalInfo == nil
            end

            assert(v1, (formatKeyValidationError("formatRulesForAdditionalInfo", "nil or a table", u7)))
            assert((formatErrorForIncorrectKey(u56)(a1, u7)))

            if a1.additionalInfo then
                v1 = true

                if a1.additionalInfo.subpage ~= nil then
                    v1 = SubPages.isEnumValue(a1.additionalInfo.subpage)
                end

                assert(v1, (formatKeyValidationError("subpage additional info", "SubPages enum", u7)))

                v1 = true

                if a1.additionalInfo.page ~= nil then
                    v1 = Pages.isEnumValue(a1.additionalInfo.page)
                end

                assert(v1, (formatKeyValidationError("page additional info", "Pages enum", u7)))

                v1 = a2 or {}
                llama.Dictionary.map(
                    v1,
                    function(a1_2, a2) -- Line: 53; upvalues: a1 (val), u7 (val)
                        assert(a1_2(a1.additionalInfo[a2]), a2 .. " key is invalid. Issue with: " .. u7)
                    end
                )
            end
        end
    )
    return true
end