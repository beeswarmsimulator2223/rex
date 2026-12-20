-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiCoreSystem.SduiCoreSystem.ClientBinding.PropBuilder.SduiPropUtils
-- Decompile time: 109.66 ms

local evaluateCondition
local SduiCoreSystem = script:FindFirstAncestor("SduiCoreSystem")
local Parent = SduiCoreSystem.Parent
local FFlagSduiErrorPaths = require(Parent.SharedFlags).FFlagSduiErrorPaths
local DataHydration = require(Parent.DataHydration)

require(Parent.ServiceContractsProto)

local Signals = require(Parent.Signals)
local Cryo = require(Parent.Cryo)
local tutils = require(Parent.tutils)
local SduiDataBinder = require(SduiCoreSystem.ClientBinding.SduiDataBinder)
local tryGetPathFromData = require(SduiCoreSystem.ClientBinding.tryGetPathFromData)
local splitDottedPath = require(SduiCoreSystem.ClientBinding.splitDottedPath)
local buildDataBindingSourcesForTemplate = require(SduiCoreSystem.ClientBinding.buildDataBindingSourcesForTemplate)
local SduiClientBindingTypes = require(SduiCoreSystem.ClientBinding.SduiClientBindingTypes)
local SduiDataBindingContentType = require(SduiCoreSystem.ClientBinding.SduiDataBindingContentType)
local SduiErrors = require(SduiCoreSystem.SduiErrors)
local addSduiErrorContextFields = require(SduiCoreSystem.addSduiErrorContextFields)
local SduiLogger = require(SduiCoreSystem.SduiLogger)

require(SduiCoreSystem.SduiBuilderTypes)

local getSduiTokensStore = require(SduiCoreSystem.ClientBinding.getSduiTokensStore)
local SduiParseHelpers = require(SduiCoreSystem.SduiParseHelpers)
local SduiParsers = require(SduiCoreSystem.SduiParsers)

require(SduiCoreSystem.SduiComponentType)

local PropResultCategory = SduiClientBindingTypes.PropResultCategory
local applyFormatArgFormatter = (require(SduiCoreSystem.ClientBinding.PropBuilder.applyFormatArgFormatter)).applyFormatArgFormatter
local DataStatus = DataHydration.DataHydrationTypes.DataStatus
local FFlagSduiDismissPromptPageScope = require(Parent.SharedFlags).FFlagSduiDismissPromptPageScope
local u90 = table.freeze({status = DataStatus.Failed})
local u93 = table.freeze({})

local function resolveHydrationBinding(a1, a2, a3, a4)
    -- Line: 81
    -- upvalues: SduiDataBindingContentType (val), SduiDataBinder (val)
    -- types: a1: table, a4: boolean?
    local v1 = table.concat(a1, ".")
    local v2 = a1[1]
    local v3 = a2 and a2[v2]

    if v3 == nil then
        if SduiDataBindingContentType[v2] ~= nil then
            error((("Could not find data bindingSource for key %*, bindingPath: %*"):format(v2, v1)))
        end

        return nil, nil
    end

    local contentType = v3.contentType
    local id = v3.id

    if #a1 < 2 then
        error((("Unsupported path for contentType %*, bindingPath: %*"):format(contentType, v1)))
    end

    local v4, v5 = SduiDataBinder.getFieldValue(contentType, a1, id, a3, v3.fetchIfMissing or a4)

    return v4, v5
end

local function resolveBindingPathValue(a1, a2, a3, a4, a5, a6, a7)
    -- Line: 131
    -- upvalues: tryGetPathFromData (val), SduiDataBinder (val), resolveHydrationBinding (val)
    -- types: a2: table, a5: function?, a6: boolean?
    local v1, v2 = tryGetPathFromData(a4(a1), a2)

    if v1 and v2 ~= nil then
        if a5 then
            return a5(v2, a1)
        end

        return v2
    end

    local v3 = a2 and a2[1]

    if SduiDataBinder.isClientContentType(v3) then
        local v4 = SduiDataBinder.getFieldValueForClientContentType(v3, a2, a1, a7)

        if a5 and v4 ~= nil then
            return a5(v4, a1)
        end

        return v4
    end

    local v5, v6 = resolveHydrationBinding(a2, a3(a1), a1, a6)

    if a5 and v5 ~= nil then
        v5 = a5(v5, a1)
    end

    return v5, v6
end

local function generateDynamicBindingPropValue(a1, a2, a3, a4, a5, a6)
    -- Line: 207
    -- upvalues: splitDottedPath (val), Signals (val), resolveBindingPathValue (val), SduiParseHelpers (val)
    -- upvalues: FFlagSduiErrorPaths (val), addSduiErrorContextFields (val), SduiLogger (val), SduiErrors (val)
    -- upvalues: u90 (val), tutils (val)
    -- types: a1: string, a5: function?, a6: boolean?
    local currentComponentType = a3.currentComponentType
    local currentParserName = a3.currentParserName
    local u10 = splitDottedPath(a1)

    if not u10 or #u10 == 0 then
        error((("Invalid bindingPath: %*"):format(a1)))
    end

    return Signals.createComputed(
        function(a1_2)
            -- Line: 223
            -- upvalues: resolveBindingPathValue (upval), u10 (val), a2 (val), a4 (val), a5 (val), a6 (val), a3 (val)
            -- upvalues: a1 (val), SduiParseHelpers (upval), currentComponentType (val), currentParserName (val)
            -- upvalues: FFlagSduiErrorPaths (upval), addSduiErrorContextFields (upval), SduiLogger (upval)
            -- upvalues: SduiErrors (upval), u90 (upval)
            local success, err, v1 = pcall(function()
                -- Line: 224
                -- upvalues: resolveBindingPathValue (upval), a1_2 (val), u10 (upval), a2 (upval), a4 (upval)
                -- upvalues: a5 (upval), a6 (upval), a3 (upval)
                local v1, v2 = resolveBindingPathValue(a1_2, u10, a2, a4, a5, a6, a3)
                return v1, v2
            end)

            if success then
                return {data = err, status = v1}
            end

            local v2 = {
                value = a1,
                message = SduiParseHelpers.stringifyValue(err),
                name = a3.debugName,
                componentType = currentComponentType,
                parserName = currentParserName,
            }

            if FFlagSduiErrorPaths then
                addSduiErrorContextFields(v2, a3.errorContext)
            end

            SduiLogger.reportError(SduiErrors.SduiErrorType.FailedToComputeDynamicBinding, v2, a3.appPage)

            return u90
        end,
        tutils.shallowEqual
    )
end

local function substituteFormatArg(a1, a2, a3) -- Line: 311; types: a1: string, a2: string, a3: string
    return a1:gsub(
        "{" .. a2 .. "}",
        function() -- Line: 313; upvalues: a3 (val)
            return a3
        end
    )
end

local function validateNumbers(a1, a2, a3) -- Line: 476
    if typeof(a2) ~= "number" then
        a2 = tonumber(a2)
    end

    local v1 = if typeof(a3) == "number" then a3 else tonumber(a3)

    if typeof(a2) ~= "number" or typeof(v1) ~= "number" then
        error((("%* without numbers, %*: %*, %*: %*"):format(a1, a2, typeof(a2), v1, (typeof(v1)))))
    end

    return a2, v1
end

local function isEmpty(a1) -- Line: 495
    if a1 == nil then
        return true
    end

    if type(a1) == "string" then
        return a1 == ""
    end

    if type(a1) == "table" then
        return next(a1) == nil
    end

    return false
end

local function isSame(a1, a2) -- Line: 520; upvalues: SduiParsers (val)
    if a1 == a2 then
        return true
    end

    if a1 == nil then
        return false
    end

    local v1 = typeof(a2)

    if typeof(a1) ~= v1 then
        if v1 == "string" then
            a1 = tostring(a1)
        elseif v1 == "number" then
            a1 = tonumber(a1)
        elseif v1 == "boolean" then
            a1 = SduiParsers.parseBooleanProp_(a1, nil, nil)
        end
    end

    return a1 == a2
end

local u106 = nil

if FFlagSduiDismissPromptPageScope then
    local function contains(a1, a2) -- Line: 543; upvalues: isSame (val)
        if typeof(a1) == "table" and typeof(a2) == "string" then
            if a1[a2] ~= nil then
                return true
            end

            for i, j in a1 do
                if typeof(i) == "number" and isSame(j, a2) then
                    return true
                end
            end

            return false
        end

        return false
    end

    function u106(a1, a2) -- Line: 563; upvalues: DataStatus (val), contains (val); types: a2: function
        local v1, v2 = a2(a1.field)

        if v2 and v2 ~= DataStatus.Ready then
            return nil, v2
        end

        local kind = a1.kind

        if kind == nil or kind.type == nil then
            error("nil target kind in ContainsCondition")
        end

        if kind.type == "string_value" then
            return (contains(v1, kind.value))
        end

        if kind.type ~= "binding_path_value" then
            error((("Unknown ContainsCondition target kind %*"):format(kind.type)))
            return (contains(v1, nil))
        end

        local v3, v4 = a2(kind.value)
        local value = v3
        local v5 = v4

        if v5 and v5 ~= DataStatus.Ready then
            return nil, v5
        end

        if value == nil then
            return nil
        end

        return (contains(v1, value))
    end
end

function evaluateCondition(a1, a2, a3, a4, a5)
    -- Line: 622
    -- upvalues: splitDottedPath (val), resolveBindingPathValue (val), DataStatus (val), validateNumbers (val)
    -- upvalues: isSame (val), FFlagSduiDismissPromptPageScope (val), u106 (ref), evaluateCondition (val)
    -- types: a2: table
    local v1, v2, v3, v4, v5

    if a2 == nil then
        return true
    end

    local kind = a2 and a2.kind and a2.kind.type
    local kind_2 = a2 and a2.kind and a2.kind.value

    if kind == nil then
        error("nil conditionType in condition")
    end

    if kind_2 == nil then
        error("nil conditionValue in condition")
    end

    if kind == "comparison" then
        local err, success, v6
        local u48 = splitDottedPath(kind_2.field)
        success, err, v3 = pcall(function()
            -- Line: 646
            -- upvalues: resolveBindingPathValue (upval), a1 (val), u48 (val), a3 (val), a5 (val), a4 (val)
            return resolveBindingPathValue(a1, u48, a3, a5, nil, true, a4)
        end)

        if (if not success then nil else err) == nil then
            return nil, v3
        end

        if v1 and v1 ~= DataStatus.Ready then
            return nil, v1
        end

        local value = kind_2.kind.value
        local op = kind_2.op

        if op == "OP_LT" then
            v6, v3 = validateNumbers(op, v5, value)
            v6 = v6 < v3

            return v6
        end

        if op == "OP_LTE" then
            v6, v3 = validateNumbers(op, v5, value)
            v6 = v6 <= v3

            return v6
        end

        if op == "OP_GT" then
            v6, v3 = validateNumbers(op, v5, value)
            v6 = v3 < v6

            return v6
        end

        if op == "OP_GTE" then
            v6, v3 = validateNumbers(op, v5, value)
            v6 = v3 <= v6

            return v6
        end

        if op == "OP_E" then
            return (isSame(v5, value))
        end

        if op == "OP_NE" then
            return not isSame(v5, value)
        end

        error((("Unknown operator for comparison %*"):format(op)))

        return nil
    end

    if kind == "is_null" then
        local err_2, success_2
        local u134 = splitDottedPath(kind_2.field)
        success_2, err_2, v3 = pcall(function()
            -- Line: 646
            -- upvalues: resolveBindingPathValue (upval), a1 (val), u134 (val), a3 (val), a5 (val), a4 (val)
            return resolveBindingPathValue(a1, u134, a3, a5, nil, true, a4)
        end)
        v1 = v3

        if v1 and v1 ~= DataStatus.Ready then
            return nil, v1
        end

        return (if not success_2 then nil else err_2) == nil
    end

    if kind == "is_not_null" then
        local err_3, success_3
        local u157 = splitDottedPath(kind_2.field)
        success_3, err_3, v3 = pcall(function()
            -- Line: 646
            -- upvalues: resolveBindingPathValue (upval), a1 (val), u157 (val), a3 (val), a5 (val), a4 (val)
            return resolveBindingPathValue(a1, u157, a3, a5, nil, true, a4)
        end)
        v1 = v3

        if v1 and v1 ~= DataStatus.Ready then
            return nil, v1
        end

        return (if not success_3 then nil else err_3) ~= nil
    end

    if kind == "is_empty" then
        local err_4, success_4
        local u180 = splitDottedPath(kind_2.field)
        success_4, err_4, v3 = pcall(function()
            -- Line: 646
            -- upvalues: resolveBindingPathValue (upval), a1 (val), u180 (val), a3 (val), a5 (val), a4 (val)
            return resolveBindingPathValue(a1, u180, a3, a5, nil, true, a4)
        end)
        v1 = v3

        if v1 and v1 ~= DataStatus.Ready then
            return nil, v1
        end

        if (if not success_4 then nil else err_4) == nil then
            return true
        end

        if type(v5) == "string" then
            return v5 == ""
        end

        if type(v5) == "table" then
            return next(v5) == nil
        end

        return false
    end

    if kind == "is_not_empty" then
        local err_5, success_5
        local u217 = splitDottedPath(kind_2.field)
        success_5, err_5, v3 = pcall(function()
            -- Line: 646
            -- upvalues: resolveBindingPathValue (upval), a1 (val), u217 (val), a3 (val), a5 (val), a4 (val)
            return resolveBindingPathValue(a1, u217, a3, a5, nil, true, a4)
        end)
        v5 = if not success_5 then nil else err_5
        v1 = v3

        if v1 and v1 ~= DataStatus.Ready then
            return nil, v1
        end

        return not (if v5 ~= nil then
            if type(v5) ~= "string" then
                if type(v5) ~= "table" then false else next(v5) == nil
            else
                v5 == ""
        else
            true)
    end

    if FFlagSduiDismissPromptPageScope and kind == "contains" then
        return u106(
            kind_2,
            function(a1_2)
                -- Line: 642
                -- upvalues: splitDottedPath (upval), resolveBindingPathValue (upval), a1 (val), a3 (val), a5 (val)
                -- upvalues: a4 (val)
                -- types: a1_2: string
                local u3 = splitDottedPath(a1_2)
                local success, err, v1 = pcall(function()
                    -- Line: 646
                    -- upvalues: resolveBindingPathValue (upval), a1 (upval), u3 (val), a3 (upval), a5 (upval)
                    -- upvalues: a4 (upval)
                    return resolveBindingPathValue(a1, u3, a3, a5, nil, true, a4)
                end)

                if success then
                    return err, v1
                end

                return nil, v1
            end
        )
    end

    if kind == "and_condition" then
        v1 = nil
        v2 = nil

        for k, n in kind_2.conditions, v1, v2 do
            v3, v4 = evaluateCondition(a1, n, a3, a4, a5)

            if v4 and v4 ~= DataStatus.Ready then
                return v3, v4
            end

            if not v3 then
                return v3
            end
        end

        return true
    end

    if kind ~= "or_condition" then
        return nil
    end

    v1 = nil
    v2 = nil

    for i, j in kind_2.conditions, v1, v2 do
        v3, v4 = evaluateCondition(a1, j, a3, a4, a5)

        if v4 and v4 ~= DataStatus.Ready then
            return v3, v4
        end

        if not v3 and v3 ~= nil then
            continue
        end

        return v3, v4
    end

    return false
end

local function selectConditionalOption(a1, a2, a3, a4, a5)
    -- Line: 769
    -- upvalues: evaluateCondition (val), DataStatus (val)
    -- types: a2: table
    local v1, v2

    for i, j in a2 do
        v1, v2 = evaluateCondition(a1, j.condition, a3, a4, a5)

        if v1 then
            return j, v2
        end

        if v2 and v2 ~= DataStatus.Ready then
            return v1, v2
        end
    end

    return nil
end

local function resolveTablePropValue(a1, a2, a3, a4, a5, a6, a7, a8, a9)
    -- Line: 878
    -- upvalues: Cryo (val), u93 (val), DataStatus (val)
    -- types: a2: table, a3: table?, a4: table?, a9: function?
    local v1 = Cryo.Dictionary.join(a4 or u93, a2 or u93)
    local v2 = nil

    if a3 then
        local status

        for i, j in a3 do
            v1[i] = j(a1).data
            status = j(a1).status

            if status and status ~= DataStatus.Ready then
                v2 = status
            end
        end
    end

    return v1, v2
end

return {
    generateStaticPropValue = function(a1, a2) -- Line: 183; types: a2: function?
        if a2 then
            return a2(a1)
        end

        return a1
    end,
    generateDynamicBindingPropValue = generateDynamicBindingPropValue,
    generateTokenBindingPropValue = function(a1, a2, a3)
        -- Line: 271
        -- upvalues: splitDottedPath (val), Signals (val), getSduiTokensStore (val), tryGetPathFromData (val)
        -- upvalues: FFlagSduiErrorPaths (val), addSduiErrorContextFields (val), SduiLogger (val), SduiErrors (val)
        -- upvalues: u90 (val), DataStatus (val), tutils (val)
        -- types: a1: string, a3: function?
        local currentComponentType = a2.currentComponentType
        local currentParserName = a2.currentParserName
        local u7 = splitDottedPath(a1)

        return Signals.createComputed(
            function(a1)
                -- Line: 281
                -- upvalues: getSduiTokensStore (upval), a2 (val), tryGetPathFromData (upval), u7 (val)
                -- upvalues: currentComponentType (val), currentParserName (val), FFlagSduiErrorPaths (upval)
                -- upvalues: addSduiErrorContextFields (upval), SduiLogger (upval), SduiErrors (upval), u90 (upval)
                -- upvalues: a3 (val), DataStatus (upval)
                local v1 = getSduiTokensStore().getTokens(a1, a2.appPage)
                local v2, v3 = tryGetPathFromData(v1, u7)

                if v2 then
                    if a3 then
                        v3 = a3(v3)
                    end

                    return {data = v3, status = DataStatus.Ready}
                end

                local v4 = {
                    message = ("Could not find token with tokenPath %*"):format((table.concat(u7, "."))),
                    name = a2.debugName,
                    componentType = currentComponentType,
                    parserName = currentParserName,
                }

                if FFlagSduiErrorPaths then
                    addSduiErrorContextFields(v4, a2.errorContext)
                end

                SduiLogger.reportError(SduiErrors.SduiErrorType.TokenBindingFailed, v4, a2.appPage)

                return u90
            end,
            tutils.shallowEqual
        )
    end,
    generateFormatStringPropValue = function(a1, a2, a3, a4, a5)
        -- Line: 339
        -- upvalues: FFlagSduiErrorPaths (val), applyFormatArgFormatter (val), u90 (val)
        -- upvalues: generateDynamicBindingPropValue (val), Signals (val), addSduiErrorContextFields (val)
        -- upvalues: SduiLogger (val), SduiErrors (val), tutils (val)
        -- types: a1: table, a5: function?
        local type_2, v1, value
        local currentComponentType = a3.currentComponentType
        local currentParserName = a3.currentParserName

        if typeof(a1) ~= "table" then
            error((("Unexpected type for stringFormat %*"):format((typeof(a1)))))
        end

        local str = a1.str

        if not str then
            if a1.translation then
                str = a3.resolveLocalizedLiteral(a1.translation, if not FFlagSduiErrorPaths then nil else a3.errorContext)
            end
        elseif str == "" and a1.translation then
            str = a3.resolveLocalizedLiteral(a1.translation, if not FFlagSduiErrorPaths then nil else a3.errorContext)
        end

        if not str or str == "" then
            error("No format string for prop")
        end

        if not a1.args then
            error((("No args found for format. If no args needed, use literal. %*"):format(str)))
        end

        local u188 = {}
        local u189 = {}
        local args = a1.args
        local v2 = nil
        local v3 = nil
        local v4, v5 = a2, a4

        for i, j in args, v2, v3 do
            type_2 = j.kind.type
            value = j.kind.value

            if type_2 ~= "literal" then
                if type_2 ~= "binding_path" then
                    warn((("Unrecognized argType in buildFormatString %*"):format(type_2)))
                else
                    u188[i] = (generateDynamicBindingPropValue(value, v4, a3, v5))

                    if j.formatter then
                        u189[i] = j.formatter
                    end
                end
            elseif not j.formatter then
                v1 = str
                local u114 = tostring(value)
                str = v1:gsub(
                    "{" .. i .. "}",
                    function() -- Line: 313; upvalues: u114 (val)
                        return u114
                    end
                )
            else
                local u97 = applyFormatArgFormatter(value, j.formatter, a3.appPage, if not FFlagSduiErrorPaths then nil else a3.errorContext)

                if u97 == nil then
                    return function() -- Line: 391; upvalues: u90 (upval)
                        return u90
                    end
                end

                str = str:gsub(
                    "{" .. i .. "}",
                    function() -- Line: 313; upvalues: u97 (val)
                        return u97
                    end
                )
            end
        end

        return (Signals.createComputed(
            function(a1)
                -- Line: 409
                -- upvalues: str (ref), u188 (val), u189 (val), applyFormatArgFormatter (upval), a3 (val)
                -- upvalues: FFlagSduiErrorPaths (upval), u90 (upval), a5 (val), currentComponentType (val)
                -- upvalues: currentParserName (val), addSduiErrorContextFields (upval), SduiLogger (upval)
                -- upvalues: SduiErrors (upval)
                local data, status, v1, v2, v3, v4
                local u108 = str
                local v5 = nil
                local v6 = nil

                for i, j in u188, v5, v6 do
                    v4 = j(a1)
                    data = v4.data
                    status = v4.status

                    if data == nil then
                        return {status = status}
                    end

                    v1 = if not u189 then nil else u189[i]

                    if not v1 then
                        v2 = u108

                        if v2 then
                            v3 = u108
                            local u97 = tostring(data)
                            v2 = v3:gsub(
                                "{" .. i .. "}",
                                function() -- Line: 313; upvalues: u97 (val)
                                    return u97
                                end
                            )
                        end

                        u108 = v2
                    else
                        local u74 = applyFormatArgFormatter(data, v1, a3.appPage, if not FFlagSduiErrorPaths then nil else a3.errorContext)

                        if u74 == nil then
                            return u90
                        end

                        u108 = u108
                            and u108:gsub(
                                "{" .. i .. "}",
                                function() -- Line: 313; upvalues: u74 (val)
                                    return u74
                                end
                            )
                    end
                end

                if not a5 then
                    return {data = u108}
                end

                local success, err = pcall(function() -- Line: 439; upvalues: a5 (upval), u108 (ref)
                    return a5(u108)
                end)

                if success then
                    return {data = err}
                end

                v6 = {
                    value = u108,
                    message = ("Parser in formatString for str %*"):format(str),
                    name = a3.debugName,
                    componentType = currentComponentType,
                    parserName = currentParserName,
                }

                if FFlagSduiErrorPaths then
                    addSduiErrorContextFields(v6, a3.errorContext)
                end

                SduiLogger.reportError(SduiErrors.SduiErrorType.FailedToParseProp, v6, a3.appPage)

                return u90
            end,
            tutils.shallowEqual
        ))
    end,
    generateConditionalPropValue = function(a1, a2, a3, a4, a5, a6, a7, a8)
        -- Line: 805
        -- upvalues: Signals (val), selectConditionalOption (val), PropResultCategory (val), DataStatus (val)
        -- upvalues: SduiParseHelpers (val), FFlagSduiErrorPaths (val), addSduiErrorContextFields (val)
        -- upvalues: SduiLogger (val), SduiErrors (val), u90 (val), tutils (val)
        -- types: a1: table, a6: function, a7: function?, a8: boolean?
        local currentComponentType = a3.currentComponentType
        local currentParserName = a3.currentParserName
        local options = a1.options

        return Signals.createComputed(
            function(a1)
                -- Line: 820
                -- upvalues: selectConditionalOption (upval), options (val), a2 (val), a3 (val), a5 (val), a6 (val)
                -- upvalues: a4 (val), a7 (val), PropResultCategory (upval), DataStatus (upval), a8 (val)
                -- upvalues: SduiParseHelpers (upval), currentComponentType (val), currentParserName (val)
                -- upvalues: FFlagSduiErrorPaths (upval), addSduiErrorContextFields (upval), SduiLogger (upval)
                -- upvalues: SduiErrors (upval), u90 (upval)
                local success, err, v1 = pcall(function()
                    -- Line: 821
                    -- upvalues: selectConditionalOption (upval), a1 (val), options (upval), a2 (upval), a3 (upval)
                    -- upvalues: a5 (upval), a6 (upval), a4 (upval), a7 (upval), PropResultCategory (upval)
                    -- upvalues: DataStatus (upval)
                    local v1, status = selectConditionalOption(a1, options, a2, a3, a5)

                    if v1 == nil then
                        return nil, status
                    end

                    local kind = v1 and v1.kind and v1.kind.type
                    local kind_2 = v1 and v1.kind and v1.kind.value
                    local data, v2 = a6(kind, kind_2, a2, a5, a3, a4, a7)

                    if v2 == PropResultCategory.PropSignal then
                        local v3 = data(a1)
                        data = v3.data

                        if v3.status and v3.status ~= DataStatus.Ready then
                            status = v3.status
                        end
                    end

                    return data, status
                end)

                if success then
                    return {data = err, status = v1, isNestedComponentConfig = a8}
                end

                local v2 = {
                    message = SduiParseHelpers.stringifyValue(err),
                    name = a3.debugName,
                    componentType = currentComponentType,
                    parserName = currentParserName,
                }

                if FFlagSduiErrorPaths then
                    addSduiErrorContextFields(v2, a3.errorContext)
                end

                SduiLogger.reportError(SduiErrors.SduiErrorType.FailedToEvaluateConditionalProp, v2, a3.appPage)

                return u90
            end,
            tutils.shallowEqual
        )
    end,
    generateTablePropSignalValue = function(a1, a2, a3, a4, a5, a6, a7)
        -- Line: 906
        -- upvalues: Signals (val), resolveTablePropValue (val), SduiParseHelpers (val), FFlagSduiErrorPaths (val)
        -- upvalues: addSduiErrorContextFields (val), SduiLogger (val), SduiErrors (val), u90 (val), tutils (val)
        -- types: a1: table, a6: function, a7: function?
        local currentComponentType = a3.currentComponentType
        local currentParserName = a3.currentParserName
        local u15, u16, u17 = a6(a1, a2, a5, a3, a4)

        return Signals.createComputed(
            function(a1)
                -- Line: 925
                -- upvalues: resolveTablePropValue (upval), u15 (val), u16 (val), u17 (val), a2 (val), a3 (val)
                -- upvalues: a4 (val), a5 (val), a6 (val), a7 (val), SduiParseHelpers (upval)
                -- upvalues: currentComponentType (val), currentParserName (val), FFlagSduiErrorPaths (upval)
                -- upvalues: addSduiErrorContextFields (upval), SduiLogger (upval), SduiErrors (upval), u90 (upval)
                local success, err, v1 = pcall(function()
                    -- Line: 926
                    -- upvalues: resolveTablePropValue (upval), a1 (val), u15 (upval), u16 (upval), u17 (upval)
                    -- upvalues: a2 (upval), a3 (upval), a4 (upval), a5 (upval), a6 (upval)
                    local v1, v2 = resolveTablePropValue(a1, u15, u16, u17, a2, a3, a4, a5, a6)
                    return v1, v2
                end)

                if not success then
                    local v2 = {
                        message = SduiParseHelpers.stringifyValue(err),
                        name = a3.debugName,
                        componentType = currentComponentType,
                        parserName = currentParserName,
                    }

                    if FFlagSduiErrorPaths then
                        addSduiErrorContextFields(v2, a3.errorContext)
                    end

                    SduiLogger.reportError(SduiErrors.SduiErrorType.FailedToParseProp, v2, a3.appPage)

                    return u90
                end

                if a7 and err ~= nil then
                    local success_2, err_2 = pcall(function() -- Line: 943; upvalues: a7 (upval), err (ref)
                        return a7(err)
                    end)

                    if not success_2 then
                        local v3 = SduiParseHelpers.stringifyValue(err_2)
                        local v4 = {
                            value = SduiParseHelpers.stringifyValue(err),
                            message = ("Failed to apply propParser to table prop %*"):format(v3),
                            name = a3.debugName,
                            componentType = currentComponentType,
                            parserName = currentParserName,
                        }

                        if FFlagSduiErrorPaths then
                            addSduiErrorContextFields(v4, a3.errorContext)
                        end

                        SduiLogger.reportError(SduiErrors.SduiErrorType.FailedToParseProp, v4, a3.appPage)

                        return u90
                    end

                    err = err_2
                end

                return {data = err, status = v1}
            end,
            tutils.shallowEqual
        )
    end,
    selectConditionalOption = selectConditionalOption,
    evaluateCondition = evaluateCondition,
    resolveHydrationBinding = resolveHydrationBinding,
    resolveBindingPathValue = resolveBindingPathValue,
    resolveTablePropValue = resolveTablePropValue,
    resolveSourceArray = function(a1, a2, a3, a4, a5, a6)
        -- Line: 998
        -- upvalues: splitDottedPath (val), resolveBindingPathValue (val)
        -- types: a1: string?
        if a1 == "binding_path" then
            return resolveBindingPathValue(a3, splitDottedPath(a2), a4, a5, nil, nil, a6)
        end

        if a1 == "literal" then
            return a2 and a2.items
        end

        return nil
    end,
    resolveFieldMap = function(a1, a2, a3, a4, a5, a6, a7)
        -- Line: 1031
        -- upvalues: resolveTablePropValue (val)
        -- types: a1: table, a7: function
        local v1, v2 = a7(a1, a2, a3, a4, a5)
        return resolveTablePropValue(a6, v1, v2, nil, a2, a4, a5, a3, nil)
    end,
    mapArrayWithFieldMap = function(a1, a2, a3, a4, a5, a6, a7)
        -- Line: 1071
        -- upvalues: buildDataBindingSourcesForTemplate (val), resolveTablePropValue (val)
        -- types: a1: table, a2: table, a3: table, a7: function
        local v1, v2, v3, v4
        local v5 = {}

        for i, j in a1 do
            local u23 = buildDataBindingSourcesForTemplate(j, a2)

            function v1() -- Line: 1083; upvalues: u23 (val)
                return u23
            end

            function v2() -- Line: 1086; upvalues: j (val)
                return j
            end

            v3, v4 = a7(a3, v1, v2, a4, a5)

            table.insert(v5, (resolveTablePropValue(a6, v3, v4, nil, v1, a4, a5, v2, nil)))
        end

        return v5
    end,
    isComponentVisible = function(a1, a2) -- Line: 1103
        if a1.isComponentFilteredSignal == nil then
            return true
        end

        return a1.isComponentFilteredSignal(a2).data ~= true
    end,
    resolveTemplate = function(a1, a2, a3) -- Line: 1139; types: a1: string?
        if a2 ~= nil then
            return a2
        end

        if a1 == nil or a1 == "" then
            error("Missing roblox_component")
        end

        local v1 = a3.getTemplateForRobloxComponent(a1)

        if v1 == nil then
            error((("Could not find template for roblox_component %*"):format(a1)))
        end

        return v1
    end,
    resolveTemplateFromData = function(a1, a2) -- Line: 1164
        local inline_component = a1.inline_component
        local roblox_component = a1.roblox_component

        if inline_component ~= nil then
            return inline_component
        end

        if roblox_component == nil or roblox_component == "" then
            error("Missing roblox_component")
        end

        local v1 = a2.getTemplateForRobloxComponent(roblox_component)

        if v1 == nil then
            error((("Could not find template for roblox_component %*"):format(roblox_component)))
        end

        return v1
    end,
}