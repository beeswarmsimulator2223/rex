-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiCoreSystem.SduiCoreSystem.SduiParsers
-- Decompile time: 176.14 ms

local SduiCoreSystem = script:FindFirstAncestor("SduiCoreSystem")
local Parent = SduiCoreSystem.Parent
local Cryo = require(Parent.Cryo)
local React = require(Parent.React)
local Images = (require(Parent.FoundationImages)).Images
local GetImageData = require(Parent.RobloxAppAssets).GetImageData
local FocusNavigationEventNameEnum = require(Parent.FocusNavigationUtils).FocusNavigationEventNameEnum
local InputHandlers = require(Parent.InputHandlers)
local executeAction = require(SduiCoreSystem.executeAction)

require(SduiCoreSystem.SduiActionType)

local SduiBuilder = require(SduiCoreSystem.SduiBuilder)
local SduiBuilderProcessingPhase = require(SduiCoreSystem.SduiBuilderTypes).SduiBuilderProcessingPhase

require(SduiCoreSystem.SduiComponentType)
require(SduiCoreSystem.SduiConfigTypes)

local SduiResponsiveHelpers = require(SduiCoreSystem.SduiResponsiveHelpers)
local SduiErrors = require(SduiCoreSystem.SduiErrors)
local SduiErrorType = SduiErrors.SduiErrorType
local getSduiComponentWrapper = require(SduiCoreSystem.getSduiComponentWrapper)
local getSduiActionHandlerRegistry = require(SduiCoreSystem.getSduiActionHandlerRegistry)
local getSduiTokensStore = require(SduiCoreSystem.ClientBinding.getSduiTokensStore)

require(SduiCoreSystem.SduiContentTypes)

local SduiParseHelpers = require(SduiCoreSystem.SduiParseHelpers)
require(SduiCoreSystem.SduiFocusNavigationTypes)

local function withErrorHandling(a1) -- Line: 44; upvalues: Cryo (val), SduiParseHelpers (val), SduiErrorType (val)
    return function(a1_2, a2, a3, a4)
        -- Line: 45
        -- upvalues: a1 (val), Cryo (upval), SduiParseHelpers (upval), SduiErrorType (upval)
        local success, err = pcall(function()
            -- Line: 46
            -- upvalues: a1 (upval), a1_2 (val), a2 (val), a3 (val), a4 (val)
            return a1(a1_2, a2, a3, a4)
        end)

        if success then
            return err
        end

        local v1 = Cryo.Dictionary.join(
            if typeof(err) == "table" then
                err
            else
                if typeof(err) ~= "string" then {} else {message = err},
            {value = SduiParseHelpers.stringifyValue(a1_2)}
        )
        a2.dependencies.logger.reportError(SduiErrorType.FailedToParse, v1, a2.appPage)

        if typeof(err) == "table" then
            return err.overrideValue
        end

        return nil
    end
end

local function parseFoundationTokenHelper(a1, a2, a3, a4)
    -- Line: 80
    -- upvalues: getSduiTokensStore (val)
    -- types: a2: string, a3: string
    local v1 = typeof(a1)

    if v1 == a2 then
        return a1
    end

    if v1 ~= "string" then
        error({parserName = a3, message = ("Invalid inputType. Expect string. %*"):format(v1)})
    end

    local v2 = getSduiTokensStore().getTokens(false, a4.appPage)
    local v3 = a1:split(".")
    local v4 = nil
    local v5 = nil
    local v6, v7, v8 = a2, a3, a1

    for i, j in v3, v4, v5 do
        if typeof(v2) ~= "table" then
            error({parserName = v7, message = ("Invalid path for token for input %*"):format(v8)})
        else
            v2 = v2[j]
        end

        if v2 == nil then
            error({parserName = v7, message = ("Nil tokens for input %*"):format(v8)})
        end
    end

    if typeof(v2) ~= v6 then
        error({
            parserName = v7,
            message = ("Unexpected token type for %*. %* ~= %*"):format(v8, typeof(v2), v6),
        })
    end

    return v2
end

local function parseNumberToken(a1, a2, a3, a4) -- Line: 121; upvalues: parseFoundationTokenHelper (val)
    return (parseFoundationTokenHelper(a1, "number", "parseNumberToken", a2))
end

local function parseTypographyToken(a1, a2, a3, a4) -- Line: 130; upvalues: parseFoundationTokenHelper (val)
    return (parseFoundationTokenHelper(a1, "table", "parseTypographyToken", a2))
end

local function parseFontFromTypographyToken(a1, a2, a3, a4) -- Line: 139; upvalues: parseFoundationTokenHelper (val)
    return (parseFoundationTokenHelper(a1, "EnumItem", "parseFontFromTypographyToken", a2))
end

local function parseColorToken(a1, a2, a3, a4) -- Line: 148; upvalues: parseFoundationTokenHelper (val)
    return (parseFoundationTokenHelper(a1, "table", "parseColorToken", a2))
end

local function parseLuaTableEnumHelper(a1, a2, a3, a4) -- Line: 157; types: a2: string, a3: table, a4: table
    local v1 = typeof(a1)

    if v1 == a2 and a4[a1] then
        return a1
    end

    if v1 ~= "string" then
        error({
            parserName = "parseLuaTableEnumHelper",
            message = ("Invalid input type to parser: %*. Expected string."):format(v1),
        })
    end

    local v2 = a3[a1]

    if v2 ~= nil then
        return v2
    end

    local v3 = ""

    for i in a4 do
        v3 = v3 .. i .. ", "
    end

    error({
        parserName = "parseLuaTableEnumHelper",
        message = ("Failed to parse lua table enum. input: %* validValues: %*"):format(a1, v3),
    })
end

local u79 = {}

local function makeLuaTableEnumParser(a1, a2)
    -- Line: 195
    -- upvalues: parseLuaTableEnumHelper (val)
    -- types: a1: table, a2: string
    local u2 = {}

    for i, j in a1 do
        u2[j] = true
    end

    return function(a1_2, a2_2, a3, a4)
        -- Line: 200
        -- upvalues: parseLuaTableEnumHelper (upval), a2 (val), a1 (val), u2 (val)
        return parseLuaTableEnumHelper(a1_2, a2, a1, u2)
    end
end

local function parseEngineEnumHelper(a1, a2) -- Line: 217; types: a2: userdata
    if typeof(a1) == "EnumItem" then
        return a1
    end

    if typeof(a1) ~= "string" then
        error({
            parserName = "parseEngineEnumHelper",
            message = ("Invalid input type Engine Enum value. Expect string. received %*"):format(a1),
        })
    end

    local success, err = pcall(function() -- Line: 228; upvalues: a2 (val), a1 (val)
        return a2[a1]
    end)

    if success then
        return err
    end

    error({parserName = "parseEngineEnumHelper", message = err})
end

local u83 = {}

local function makeEngineEnumParser(a1) -- Line: 244; upvalues: parseEngineEnumHelper (val); types: a1: userdata
    return function(a1_2, a2, a3, a4) -- Line: 245; upvalues: parseEngineEnumHelper (upval), a1 (val)
        return parseEngineEnumHelper(a1_2, a1)
    end
end

local function parseUDim2(a1, a2, a3, a4) -- Line: 265
    local u6 = typeof(a1)

    if u6 == "UDim2" then
        return a1
    end

    local success, err = pcall(function() -- Line: 276; upvalues: u6 (val), a1 (val)
        if u6 == "string" then
            local v1 = string.split(a1, ",")

            if #v1 == 4 then
                return UDim2.new(tonumber(v1[1]) or 0, tonumber(v1[2]) or 0, tonumber(v1[3]) or 0, tonumber(v1[4]) or 0)
            end

            error("Not enough components in string to parse UDim2")

            return
        end

        if u6 ~= "table" then
            error((("Invalid input type for parseUDim2: %*"):format(u6)))
            return
        end

        if #a1 == 4 then
            return UDim2.new(tonumber(a1[1]) or 0, tonumber(a1[2]) or 0, tonumber(a1[3]) or 0, tonumber(a1[4]) or 0)
        end

        error("Not enough components in table to parse UDim2")
    end)

    if success and err then
        return err
    end

    error({parserName = "parseUDim2", message = if typeof(err) ~= "string" then nil else err})
end

local function parseUDim(a1, a2, a3, a4) -- Line: 315
    local u6 = typeof(a1)

    if u6 == "UDim" then
        return a1
    end

    local success, err = pcall(function() -- Line: 326; upvalues: u6 (val), a1 (val)
        if u6 == "string" then
            local v1 = string.split(a1, ",")

            if #v1 == 2 then
                return UDim.new(tonumber(v1[1]) or 0, tonumber(v1[2]) or 0)
            end

            error("Not enough components in string to parse UDim")

            return
        end

        if u6 == "table" then
            if #a1 == 2 then
                return UDim.new(tonumber(a1[1]) or 0, tonumber(a1[2]) or 0)
            end

            error("Not enough components in table to parse UDim")

            return
        end

        if u6 == "number" then
            return UDim.new(0, a1)
        end

        error((("Invalid input type for parseUDim: %*"):format(u6)))
    end)

    if success and err then
        return err
    end

    error({parserName = "parseUDim", message = if typeof(err) ~= "string" then nil else err})
end

local function parseColor3(a1, a2, a3, a4) -- Line: 357; upvalues: parseFoundationTokenHelper (val)
    local u6 = typeof(a1)

    if u6 == "Color3" then
        return a1
    end

    local success, err = pcall(function()
        -- Line: 368
        -- upvalues: u6 (val), a1 (val), a2 (val), a3 (val), a4 (val), parseFoundationTokenHelper (upval)
        if u6 ~= "string" then
            if u6 == "table" then
                return Color3.fromRGB(a1.r, a1.g, a1.b)
            end

            error((("Invalid input type for parseColor3: %*"):format(u6)))

            return
        end

        local success, err = pcall(function() -- Line: 371; upvalues: a1 (upval)
            return Color3.fromHex(a1)
        end)

        if success and err then
            return err
        end

        local success_2, err_2 = pcall(function()
            -- Line: 381
            -- upvalues: a1 (upval), a2 (upval), a3 (upval), a4 (upval), parseFoundationTokenHelper (upval)
            return (parseFoundationTokenHelper(a1, "table", "parseColorToken", a2))
        end)
        local v1 = err_2

        if success_2 and typeof(v1) == "table" and v1.Color3 ~= nil then
            return v1.Color3
        end

        error((("Invalid input for Color3: %*"):format(a1)))
    end)

    if success and err then
        return err
    end

    error({
        parserName = "parseColor3",
        message = if typeof(err) ~= "string" then
            if typeof(err) ~= "table" then nil else err.message
        else
            err,
    })
end

local v1 = Color3.new(0, 0, 0)
local u94 = {
    startOpacity = 0,
    endOpacity = 1,
    degree = 270,
    startColor = v1,
    endColor = v1,
}

local function isValidGradient(a1) -- Line: 419
    if typeof(a1) ~= "table"
        or typeof(a1.startColor) ~= "Color3"
        or typeof(a1.endColor) ~= "Color3"
        or typeof(a1.startOpacity) ~= "number"
        or typeof(a1.endOpacity) ~= "number"
        or typeof(a1.degree) ~= "number" then
        return false
    end

    return true
end

local function parseGradient(a1, a2, a3, a4)
    -- Line: 443
    -- upvalues: isValidGradient (val), parseColor3 (val), u94 (val)
    local degree_3, endColor, endOpacity_2, err, err_2, startColor, startOpacity_2, success, success_2
    local v1 = typeof(a1)

    if v1 ~= "table" then
        error({
            parserName = "parseGradient",
            message = ("invalid input type for parseGradient: %*"):format(v1),
        })

        if not a1.startColor then
            startColor = u94.startColor
        else
            success, err = pcall(function()
                -- Line: 463
                -- upvalues: parseColor3 (upval), a1 (val), a2 (val), a3 (val), a4 (val)
                return parseColor3(a1.startColor, a2, a3, a4)
            end)
            startColor = err

            if not success then
                error({
                    parserName = "parseGradient",
                    message = if typeof(startColor) ~= "string" then "failed to parse startColor field" else startColor,
                })
            end
        end

        if not a1.endColor then
            endColor = u94.endColor
        else
            success_2, err_2 = pcall(function()
                -- Line: 478
                -- upvalues: parseColor3 (upval), a1 (val), a2 (val), a3 (val), a4 (val)
                return parseColor3(a1.endColor, a2, a3, a4)
            end)
            endColor = err_2

            if not success_2 then
                error({
                    parserName = "parseGradient",
                    message = if typeof(endColor) ~= "string" then "failed to parse endColor field" else endColor,
                })
            end
        end

        startOpacity_2 = nil

        if typeof(a1.startOpacity) == "number" then
            startOpacity_2 = a1.startOpacity
        elseif a1.startOpacity ~= nil then
            error({
                parserName = "parseGradient",
                message = ("invalid input type for startOpacity: %*"):format((typeof(a1.startOpacity))),
            })
        end

        endOpacity_2 = nil

        if typeof(a1.endOpacity) == "number" then
            endOpacity_2 = a1.endOpacity
        elseif a1.endOpacity ~= nil then
            error({
                parserName = "parseGradient",
                message = ("invalid input type for endOpacity: %*"):format((typeof(a1.endOpacity))),
            })
        end

        degree_3 = nil

        if typeof(a1.degree) == "number" then
            degree_3 = a1.degree
        elseif a1.degree ~= nil then
            error({
                parserName = "parseGradient",
                message = ("invalid input type for degree: %*"):format((typeof(a1.degree))),
            })
        end

        return {
            startColor = startColor,
            endColor = endColor,
            startOpacity = startOpacity_2 or u94.startOpacity,
            endOpacity = endOpacity_2 or u94.endOpacity,
            degree = degree_3 or u94.degree,
        }
    end

    if isValidGradient(a1) then
        return a1
    end

    if not a1.startColor then
        startColor = u94.startColor
    else
        success, err = pcall(function()
            -- Line: 463
            -- upvalues: parseColor3 (upval), a1 (val), a2 (val), a3 (val), a4 (val)
            return parseColor3(a1.startColor, a2, a3, a4)
        end)
        startColor = err

        if not success then
            error({
                parserName = "parseGradient",
                message = if typeof(startColor) ~= "string" then "failed to parse startColor field" else startColor,
            })
        end
    end

    if not a1.endColor then
        endColor = u94.endColor
    else
        success_2, err_2 = pcall(function()
            -- Line: 478
            -- upvalues: parseColor3 (upval), a1 (val), a2 (val), a3 (val), a4 (val)
            return parseColor3(a1.endColor, a2, a3, a4)
        end)
        endColor = err_2

        if not success_2 then
            error({
                parserName = "parseGradient",
                message = if typeof(endColor) ~= "string" then "failed to parse endColor field" else endColor,
            })
        end
    end

    startOpacity_2 = nil

    if typeof(a1.startOpacity) == "number" then
        startOpacity_2 = a1.startOpacity
    elseif a1.startOpacity ~= nil then
        error({
            parserName = "parseGradient",
            message = ("invalid input type for startOpacity: %*"):format((typeof(a1.startOpacity))),
        })
    end

    endOpacity_2 = nil

    if typeof(a1.endOpacity) == "number" then
        endOpacity_2 = a1.endOpacity
    elseif a1.endOpacity ~= nil then
        error({
            parserName = "parseGradient",
            message = ("invalid input type for endOpacity: %*"):format((typeof(a1.endOpacity))),
        })
    end

    degree_3 = nil

    if typeof(a1.degree) == "number" then
        degree_3 = a1.degree
    elseif a1.degree ~= nil then
        error({
            parserName = "parseGradient",
            message = ("invalid input type for degree: %*"):format((typeof(a1.degree))),
        })
    end

    return {
        startColor = startColor,
        endColor = endColor,
        startOpacity = startOpacity_2 or u94.startOpacity,
        endOpacity = endOpacity_2 or u94.endOpacity,
        degree = degree_3 or u94.degree,
    }
end

local u98 = {
    truncate_arrows = true,
    squircles = true,
    gradient = true,
    component_assets = true,
    chat_bubble = true,
    icons = true,
}

local function isValidIconString(a1) -- Line: 552; upvalues: u98 (val); types: a1: string
    local v1 = a1:split("/")

    if v1 and #v1 > 1 and u98[v1[1]] then
        return true
    end

    return false
end

local function parseIcon(a1, a2, a3, a4) -- Line: 565; upvalues: GetImageData (val), Images (val)
    local v1 = nil

    if if typeof(a1) ~= "table"
        or typeof(a1.ImageRectOffset) ~= "Vector2" or typeof(a1.Image) ~= "string" then
        false
    else
        not (typeof(a1.ImageRectSize) ~= "Vector2") then
        return a1
    end

    if typeof(a1) == "string" then
        local success, err = pcall(function() -- Line: 575; upvalues: GetImageData (upval), a1 (val), Images (upval)
            return GetImageData(a1) or Images[a1]
        end)

        if not success or not err then
            error({parserName = "parseIcon", message = ("No icon found for %*"):format(a1)})
        end
    end

    if not v1 then
        error({parserName = "parseIcon", message = ("Bad input for icon: %*"):format(a1)})
    end

    return v1
end

local function isCallableTable(a1) -- Line: 608
    if typeof(a1) == "table" then
        local v1 = getmetatable(a1)

        if v1 and type(v1.__call) == "function" then
            return true
        end
    end

    return false
end

local function parseCallback(a1, a2, a3, a4)
    -- Line: 619
    -- upvalues: getSduiActionHandlerRegistry (val), executeAction (val), SduiErrors (val)
    local actionType, v1, v2
    local v3 = typeof(a1)
    local u49 = nil

    if v3 == "function" then
        return a1
    end

    if typeof(a1) ~= "table" then
        v1 = false
    else
        v2 = getmetatable(a1)
        v1 = if not v2 then false else not (type(v2.__call) ~= "function")
    end

    if v1 then
        a1.analyticsContext = a3
        a1.sduiContext = a2

        return a1
    end

    if typeof(a1) ~= "table" or typeof(a1.actionType) ~= "string" then
        v1 = false
    else
        v2 = getSduiActionHandlerRegistry().getActionHandlerConfig(a1.actionType)
        v1 = false

        if v2 ~= nil then
            v1 = true

            if v2.handler == nil then
                v1 = v2.telemetryHandler ~= nil
            end
        end
    end

    if v1 then
        u49 = a1
    end

    if u49 then
        v1 = {analyticsContext = a3, sduiContext = a2}
        local v4 = {
            __call = function(a1, a2) -- Line: 644; upvalues: executeAction (upval), u49 (ref); types: a2: userdata?
                return executeAction(u49, a1.analyticsContext, a1.sduiContext, a2)
            end,
        }

        setmetatable(v1, v4)

        return v1
    end

    if typeof(a1) ~= "table" then
        actionType = "unknown"
    else
        actionType = a1.actionType

        if not actionType then
            actionType = "unknown"
        end
    end

    error({
        parserName = "parseCallback",
        message = ("Could not find action for: %* actionType: %*"):format(a1, actionType),
        overrideValue = function() -- Line: 656; upvalues: a2 (val), SduiErrors (upval), actionType (val)
            a2.dependencies.logger.reportCounter(
                SduiErrors.SduiCounterName.ExecutedInvalidAction,
                {name = actionType}
            )
        end,
    })
end

local function parseUiComponent(a1, a2, a3, a4)
    -- Line: 715
    -- upvalues: SduiBuilderProcessingPhase (val), SduiBuilder (val), getSduiComponentWrapper (val), React (val)
    local v1, v2

    if a4 ~= SduiBuilderProcessingPhase.Eager then
        local success_2, err_2 = pcall(function()
            -- Line: 743
            -- upvalues: a1 (val), getSduiComponentWrapper (upval), React (upval), a2 (val), a3 (val)
            if typeof(a1) == "table" then
                return React.createElement(
                    getSduiComponentWrapper(a1),
                    {
                        componentConfig = a1,
                        sduiContext = a2,
                        parentAnalyticsContext = a3,
                        debugName = ("parsedUiComponent-%*"):format(a1.componentType),
                    }
                )
            end

            error((("Invalid input type %*"):format((typeof(a1)))))
        end)
        v1 = success_2
        v2 = err_2
    else
        local success, err = pcall(function()
            -- Line: 725
            -- upvalues: a1 (val), SduiBuilder (upval), a2 (val), a3 (val)
            if typeof(a1) ~= "table" then
                error((("Invalid input type %*"):format((typeof(a1)))))
            end

            local v1, v2 = SduiBuilder.tryCreateEagerProcessedComponentConfig(a1, a2, "parseUiComponent", a3)

            if v1 then
                return v2
            end

            error("Unable to parse componentConfig during Eager phase")
        end)
        v1 = success
        v2 = err
    end

    if v1 and v2 then
        return v2
    end

    error({parserName = "parseUiComponent", message = if typeof(v2) ~= "string" then nil else v2})
end

local function parseVector2(a1, a2, a3, a4) -- Line: 770
    local u6 = typeof(a1)

    if u6 == "Vector2" then
        return a1
    end

    local success, err = pcall(function() -- Line: 781; upvalues: u6 (val), a1 (val)
        if u6 == "string" then
            local v1 = string.split(a1, ",")

            if #v1 == 2 then
                return Vector2.new(tonumber(v1[1]) or 0, tonumber(v1[2]) or 0)
            end

            error("Not enough components in string to parse Vector2")

            return
        end

        if u6 ~= "table" then
            error((("Invalid input type for parseVector2: %*"):format(u6)))
            return
        end

        if #a1 == 2 then
            return Vector2.new(tonumber(a1[1]) or 0, tonumber(a1[2]) or 0)
        end

        error("Not enough components in table to parse Vector2")
    end)

    if success and err then
        return err
    end

    error({parserName = "parseVector2", message = if typeof(err) ~= "string" then nil else err})
end

local function parseNumber(a1, a2, a3, a4) -- Line: 809; upvalues: parseFoundationTokenHelper (val)
    local v1 = typeof(a1)

    if v1 == "number" then
        return a1
    end

    if v1 ~= "string" then
        error({parserName = "parseNumber", message = ("Invalid input type for parseNumber: %*"):format(v1)})
        return
    end

    local success, err = pcall(function() -- Line: 819; upvalues: a1 (val)
        return (tonumber(a1))
    end)

    if not success or err == nil then
        local success_2, err_2 = pcall(function()
            -- Line: 825
            -- upvalues: a1 (val), a2 (val), a3 (val), a4 (val), parseFoundationTokenHelper (upval)
            return (parseFoundationTokenHelper(a1, "number", "parseNumberToken", a2))
        end)
        success = success_2
        err = err_2
    end

    if success and err then
        return err
    end

    error({
        parserName = "parseNumber",
        message = if typeof(err) ~= "string" then ("Failed to parse string %* to number"):format(a1) else err,
    })
end

local function parseInteger(a1, a2, a3, a4) -- Line: 845
    local v1 = typeof(a1)

    if v1 == "number" then
        return a1
    end

    if v1 ~= "string" then
        error({
            parserName = "parseInteger",
            message = ("Invalid input type for parseInteger: %*"):format(v1),
        })
        return
    end

    local success, err = pcall(function() -- Line: 855; upvalues: a1 (val)
        return (tonumber(a1))
    end)

    if success and err then
        if a1 ~= tostring((math.round(err))) then
            error({
                parserName = "parseInteger",
                message = if typeof(err) ~= "string" then
                    ("Unexpected output %* does not match input %*."):format(err, a1)
                else
                    err,
            })
        end

        return err
    end

    error({
        parserName = "parseInteger",
        message = if typeof(err) ~= "string" then ("Failed to parse string %* to number"):format(a1) else err,
    })
end

local function parseBoolean(a1, a2, a3, a4) -- Line: 883
    local v1 = typeof(a1)

    if v1 == "boolean" then
        return a1
    end

    if v1 == "number" then
        if a1 == 1 then
            return true
        end

        if a1 == 0 then
            return false
        end

        error({parserName = "parseBoolean", message = ("Failed to parse number %* to boolean"):format(a1)})

        return
    end

    if v1 ~= "string" then
        error({
            parserName = "parseBoolean",
            message = ("Invalid input type for parseBoolean: %*"):format(v1),
        })
        return
    end

    local v2 = string.lower(a1)

    if v2 ~= "t" and v2 ~= "true" then
        if v2 ~= "f" and v2 ~= "false" then
            error({
                parserName = "parseBoolean",
                message = ("Failed to parse string %* to boolean"):format(a1),
            })
            return
        end

        return false
    end

    return true
end

local function parseString(a1, a2, a3, a4) -- Line: 921
    local v1 = typeof(a1)

    if v1 == "string" then
        return a1
    end

    if v1 ~= "number" and v1 ~= "boolean" then
        error({parserName = "parseString", message = ("Invalid input type for parseString: %*"):format(v1)})
        return
    end

    return (tostring(a1))
end

local function parseImageString(a1, a2, a3, a4) -- Line: 942; upvalues: SduiResponsiveHelpers (val)
    local v1
    local v2 = typeof(a1)

    if v2 ~= "string" then
        error({
            parserName = "parseImageString",
            message = ("Invalid input type for parseImageString: %*"):format(v2),
        })
    end

    local v3 = a1:split("://")
    local v4 = false

    if #v3 > 1 then
        v4 = v3[1] == "rbxthumb"
    end

    if not v4 then
        return a1
    end

    local v5 = {}
    local v6 = v3[2]:split("&")
    local v7 = nil
    local v8 = nil

    for i, j in v6, v7, v8 do
        v1 = j:split("=")

        if #v1 == 2 then
            v5[v1[1]] = v1[2]
        end
    end

    if v5.mw ~= nil and v5.mh ~= nil then
        local v9
        v6 = tonumber(v5.w)
        v7 = tonumber(v5.h)
        v8 = tonumber(v5.mw)
        local v10 = tonumber(v5.mh)

        if v6 == nil
            or v7 == nil
            or v8 == nil
            or v10 == nil
            or v5.type == nil
            or v5.id == nil then
            error({
                parserName = "parseImageString",
                message = ("Invalid params for rbxthumb in parseImageString: %*"):format(a1),
            })
        end

        assert(v6, "inputWidth must exist")
        assert(v7, "inputHeight must exist")
        assert(v8, "inputWidth must exist")
        assert(v10, "inputHeight must exist")

        v9, v1 = SduiResponsiveHelpers.adaptThumbnailDimensions(v6, v7, v8, v10, v5.type)
        local v11 = ("rbxthumb://type=%*&id=%*&w=%*&h=%*"):format(v5.type, v5.id, v9, v1)
        v5.w = nil
        v5.h = nil
        v5.mw = nil
        v5.mh = nil
        v5.id = nil
        v5.type = nil

        for k, n in v5 do
            v11 = v11 .. string.format("&%s=%s", k, n)
        end

        return v11
    end

    return a1
end

local function parseImageSetOrImage(a1, a2, a3, a4)
    -- Line: 1018
    -- upvalues: u98 (val), parseIcon (val), parseImageString (val)
    local v1 = typeof(a1)

    if v1 == "table" then
        return a1
    end

    if v1 ~= "string" then
        error({
            parserName = "parseImageSetOrImage",
            message = ("Invalid input type for parseImageSetOrImage: %*"):format(v1),
        })
    end

    local v2 = a1:split("/")

    if if not v2 then false else if not (#v2 > 1) then false else not not u98[v2[1]] then
        return (parseIcon(a1, a2, a3, a4))
    end

    return (parseImageString(a1, a2, a3, a4))
end

local function isValidFocusNavActions(a1) -- Line: 1040; upvalues: FocusNavigationEventNameEnum (val)
    if typeof(a1) ~= "table" then
        return false
    end

    local v1 = nil
    local v2 = nil
    local keys = a1.keys

    if keys then
        if typeof(keys) ~= "table" then
            return false
        end

        for i, j in keys do
            if typeof(i) ~= "EnumItem" or FocusNavigationEventNameEnum[j] == nil then
                return false
            end

            v1 = true
        end
    end

    local events = a1.events

    if events then
        if typeof(events) ~= "table" then
            return false
        end

        for k, n in events do
            if FocusNavigationEventNameEnum[k] == nil
                or typeof(n) ~= "table"
                or typeof(n.handler) ~= "function" then
                return false
            end

            v2 = true
        end
    end

    return v1 or v2 or false
end

local function parseFocusNavActions(a1, a2, a3, a4)
    -- Line: 1098
    -- upvalues: isValidFocusNavActions (val), FocusNavigationEventNameEnum (val), u79 (val)
    -- upvalues: parseLuaTableEnumHelper (val), u83 (val), parseEngineEnumHelper (val), InputHandlers (val)
    -- upvalues: parseCallback (val)
    if isValidFocusNavActions(a1) then
        return a1
    end

    local u9 = typeof(a1)

    if u9 ~= "table" then
        error({
            parserName = "parseFocusNavActions",
            message = ("Invalid input type for parseFocusNavActions: %*"):format(u9),
        })
    end

    assert(typeof(a1) == "table", "input must be table")

    local success, err = pcall(function()
        -- Line: 1117
        -- upvalues: FocusNavigationEventNameEnum (upval), u79 (upval), parseLuaTableEnumHelper (upval), a1 (val)
        -- upvalues: u9 (val), u83 (upval), parseEngineEnumHelper (upval), a2 (val), a3 (val), a4 (val)
        -- upvalues: InputHandlers (upval), parseCallback (upval)
        local v1, v2
        local u0 = FocusNavigationEventNameEnum

        if u79[u0] == nil then
            v2 = u79
            local u4 = {}

            for i, j in u0 do
                u4[j] = true
            end

            local u15 = "string"

            v2[u0] = function(a1, a2, a3, a4)
                -- Line: 200
                -- upvalues: parseLuaTableEnumHelper (upval), u15 (val), u0 (val), u4 (val)
                return parseLuaTableEnumHelper(a1, u15, u0, u4)
            end
        end

        local v3 = u79[u0]
        local v4 = nil
        v2 = nil
        local keys = a1.keys

        if keys then
            if typeof(keys) ~= "table" then
                error({
                    parserName = "parseFocusNavActions",
                    message = ("Invalid input type for keys: %*"):format(u9),
                })
            end

            assert(typeof(keys) == "table", "keys must be table")

            local KeyCode = Enum.KeyCode

            if u83[KeyCode] == nil then
                u83[KeyCode] = function(a1, a2, a3, a4)
                    -- Line: 245
                    -- upvalues: parseEngineEnumHelper (upval), KeyCode (val)
                    return parseEngineEnumHelper(a1, KeyCode)
                end
            end

            local v5 = u83[KeyCode]
            local v6 = nil
            local v7 = nil

            for k, n in keys, v6, v7 do
                v1 = nil

                if typeof(k) == "string" then
                    keys[k] = nil
                    v1 = v5(k, a2, a3, a4)
                end

                keys[v1] = (v3(n, a2, a3, a4))
                v4 = true
            end
        end

        local events = a1.events

        if events then
            if typeof(events) ~= "table" then
                error({
                    parserName = "parseFocusNavActions",
                    message = ("Invalid input type for events: %*"):format(u9),
                })
            end

            assert(typeof(events) == "table", "events must be table")

            for m, i5 in events do
                if typeof(i5) == "table" and typeof(i5.handler) ~= "function" then
                    events[m] = nil
                    v1 = v3(m, a2, a3, a4)
                    events[v1] = {
                        handler = InputHandlers.onRelease(parseCallback(i5, a2, a3, a4)),
                    }
                    v2 = true
                end
            end
        end

        if not v4 and not v2 then
            error("Invalid format. keys or events required")
        end

        return {keys = keys, events = events}
    end)

    if success and err then
        return err
    end

    if typeof(err) ~= "table" then
        error({
            parserName = "parseFocusNavActions",
            message = if typeof(err) ~= "string" then "Failed to parse focus nav event" else err,
        })
        return
    end

    err.parserName = "parseFocusNavActions"
    err.overrideValue = nil

    error(err)
end

local u116 = {}

return {
    parseBooleanProp_ = parseBoolean,
    parseCallbackProp_ = parseCallback,
    parseColor3Prop_ = parseColor3,
    parseGradientProp_ = parseGradient,
    parseIconProp_ = parseIcon,
    parseImageStringProp_ = parseImageString,
    parseIntegerProp_ = parseInteger,
    parseLazyCallbackProp_ = function(a1, a2, a3, a4) -- Line: 666
        return a1
    end,
    parseLazyUiComponentProp_ = function(a1, a2, a3, a4) -- Line: 676; upvalues: SduiBuilderProcessingPhase (val), SduiBuilder (val)
        if a4 ~= SduiBuilderProcessingPhase.Eager then
            return a1
        end

        local success, err = pcall(function()
            -- Line: 684
            -- upvalues: a1 (val), SduiBuilder (upval), a2 (val), a3 (val)
            if typeof(a1) ~= "table" then
                error((("Invalid input type %*"):format((typeof(a1)))))
            end

            local v1, v2 = SduiBuilder.tryCreateEagerProcessedComponentConfig(a1, a2, "parseUiComponent", a3)

            if v1 then
                return v2
            end

            error("Unable to parse componentConfig during Eager phase")
        end)

        if success and err then
            return err
        end

        error({
            parserName = "parseLazyUiComponent",
            message = if typeof(err) ~= "string" then nil else err,
        })
    end,
    parseNumberProp_ = parseNumber,
    parseStringProp_ = parseString,
    parseUDimProp_ = parseUDim,
    parseUDim2Prop_ = parseUDim2,
    parseUiComponentProp_ = parseUiComponent,
    parseVector2Prop_ = parseVector2,
    parseNumberTokenProp_ = parseNumberToken,
    parseTypographyTokenProp_ = parseTypographyToken,
    parseColorTokenProp_ = parseColorToken,
    parseFontFromTypographyTokenProp_ = parseFontFromTypographyToken,
    parseFocusNavActionsProp_ = parseFocusNavActions,
    parseImageSetOrImageProp_ = parseImageSetOrImage,
    getArrayMetatableParser = function(a1) -- Line: 1198; upvalues: u116 (val)
        if u116[a1] == nil then
            local v1 = {
                __index = function(a1_2, a2) -- Line: 1201; upvalues: a1 (val)
                    if type(a2) == "number" then
                        return a1
                    end

                    return nil
                end,
            }
            u116[a1] = (setmetatable(
                {},
                v1
            ))
        end

        return u116[a1]
    end,
    getEngineEnumParser = function(a1) -- Line: 255; upvalues: u83 (val), parseEngineEnumHelper (val); types: a1: userdata
        if u83[a1] == nil then
            u83[a1] = function(a1_2, a2, a3, a4) -- Line: 245; upvalues: parseEngineEnumHelper (upval), a1 (val)
                return parseEngineEnumHelper(a1_2, a1)
            end
        end

        return u83[a1]
    end,
    getLuaTableEnumParser = function(a1, a2) -- Line: 210; upvalues: u79 (val), parseLuaTableEnumHelper (val); types: a1: table, a2: string
        if u79[a1] == nil then
            local u5 = {}

            for i, j in a1 do
                u5[j] = true
            end

            u79[a1] = function(a1_2, a2_2, a3, a4)
                -- Line: 200
                -- upvalues: parseLuaTableEnumHelper (upval), a2 (val), a1 (val), u5 (val)
                return parseLuaTableEnumHelper(a1_2, a2, a1, u5)
            end
        end

        return u79[a1]
    end,
    isValidActionConfig = function(a1, a2) -- Line: 596; upvalues: getSduiActionHandlerRegistry (val)
        if typeof(a1) == "table" and typeof(a1.actionType) == "string" then
            local v1 = getSduiActionHandlerRegistry().getActionHandlerConfig(a1.actionType)
            local v2 = false

            if v1 ~= nil then
                v2 = true

                if v1.handler == nil then
                    v2 = v1.telemetryHandler ~= nil
                end
            end

            return v2
        end

        return false
    end,
    isValidImageSet = function(a1) -- Line: 530
        if typeof(a1) == "table"
            and typeof(a1.ImageRectOffset) == "Vector2"
            and typeof(a1.Image) == "string"
            and typeof(a1.ImageRectSize) == "Vector2" then
            return true
        end

        return false
    end,
    isValidGradient = isValidGradient,
    isValidFocusNavActions = isValidFocusNavActions,
    safeParseBoolean = function(a1, a2, a3, a4)
        -- Line: 45
        -- upvalues: parseBoolean (val), Cryo (val), SduiParseHelpers (val), SduiErrorType (val)
        local success, err = pcall(function()
            -- Line: 46
            -- upvalues: parseBoolean (upval), a1 (val), a2 (val), a3 (val), a4 (val)
            return parseBoolean(a1, a2, a3, a4)
        end)

        if success then
            return err
        end

        a2.dependencies.logger.reportError(
            SduiErrorType.FailedToParse,
            Cryo.Dictionary.join(
                if typeof(err) == "table" then
                    err
                else
                    if typeof(err) ~= "string" then {} else {message = err},
                {value = SduiParseHelpers.stringifyValue(a1)}
            ),
            a2.appPage
        )

        if typeof(err) == "table" then
            return err.overrideValue
        end

        return nil
    end,
    safeParseCallback = function(a1, a2, a3, a4)
        -- Line: 45
        -- upvalues: parseCallback (val), Cryo (val), SduiParseHelpers (val), SduiErrorType (val)
        local success, err = pcall(function()
            -- Line: 46
            -- upvalues: parseCallback (upval), a1 (val), a2 (val), a3 (val), a4 (val)
            return parseCallback(a1, a2, a3, a4)
        end)

        if success then
            return err
        end

        a2.dependencies.logger.reportError(
            SduiErrorType.FailedToParse,
            Cryo.Dictionary.join(
                if typeof(err) == "table" then
                    err
                else
                    if typeof(err) ~= "string" then {} else {message = err},
                {value = SduiParseHelpers.stringifyValue(a1)}
            ),
            a2.appPage
        )

        if typeof(err) == "table" then
            return err.overrideValue
        end

        return nil
    end,
    safeParseColor3 = function(a1, a2, a3, a4)
        -- Line: 45
        -- upvalues: parseColor3 (val), Cryo (val), SduiParseHelpers (val), SduiErrorType (val)
        local success, err = pcall(function()
            -- Line: 46
            -- upvalues: parseColor3 (upval), a1 (val), a2 (val), a3 (val), a4 (val)
            return parseColor3(a1, a2, a3, a4)
        end)

        if success then
            return err
        end

        a2.dependencies.logger.reportError(
            SduiErrorType.FailedToParse,
            Cryo.Dictionary.join(
                if typeof(err) == "table" then
                    err
                else
                    if typeof(err) ~= "string" then {} else {message = err},
                {value = SduiParseHelpers.stringifyValue(a1)}
            ),
            a2.appPage
        )

        if typeof(err) == "table" then
            return err.overrideValue
        end

        return nil
    end,
    safeParseGradient = function(a1, a2, a3, a4)
        -- Line: 45
        -- upvalues: parseGradient (val), Cryo (val), SduiParseHelpers (val), SduiErrorType (val)
        local success, err = pcall(function()
            -- Line: 46
            -- upvalues: parseGradient (upval), a1 (val), a2 (val), a3 (val), a4 (val)
            return parseGradient(a1, a2, a3, a4)
        end)

        if success then
            return err
        end

        a2.dependencies.logger.reportError(
            SduiErrorType.FailedToParse,
            Cryo.Dictionary.join(
                if typeof(err) == "table" then
                    err
                else
                    if typeof(err) ~= "string" then {} else {message = err},
                {value = SduiParseHelpers.stringifyValue(a1)}
            ),
            a2.appPage
        )

        if typeof(err) == "table" then
            return err.overrideValue
        end

        return nil
    end,
    safeParseIcon = function(a1, a2, a3, a4)
        -- Line: 45
        -- upvalues: parseIcon (val), Cryo (val), SduiParseHelpers (val), SduiErrorType (val)
        local success, err = pcall(function()
            -- Line: 46
            -- upvalues: parseIcon (upval), a1 (val), a2 (val), a3 (val), a4 (val)
            return parseIcon(a1, a2, a3, a4)
        end)

        if success then
            return err
        end

        a2.dependencies.logger.reportError(
            SduiErrorType.FailedToParse,
            Cryo.Dictionary.join(
                if typeof(err) == "table" then
                    err
                else
                    if typeof(err) ~= "string" then {} else {message = err},
                {value = SduiParseHelpers.stringifyValue(a1)}
            ),
            a2.appPage
        )

        if typeof(err) == "table" then
            return err.overrideValue
        end

        return nil
    end,
    safeParseImageString = function(a1, a2, a3, a4)
        -- Line: 45
        -- upvalues: parseImageString (val), Cryo (val), SduiParseHelpers (val), SduiErrorType (val)
        local success, err = pcall(function()
            -- Line: 46
            -- upvalues: parseImageString (upval), a1 (val), a2 (val), a3 (val), a4 (val)
            return parseImageString(a1, a2, a3, a4)
        end)

        if success then
            return err
        end

        a2.dependencies.logger.reportError(
            SduiErrorType.FailedToParse,
            Cryo.Dictionary.join(
                if typeof(err) == "table" then
                    err
                else
                    if typeof(err) ~= "string" then {} else {message = err},
                {value = SduiParseHelpers.stringifyValue(a1)}
            ),
            a2.appPage
        )

        if typeof(err) == "table" then
            return err.overrideValue
        end

        return nil
    end,
    safeParseInteger = function(a1, a2, a3, a4)
        -- Line: 45
        -- upvalues: parseInteger (val), Cryo (val), SduiParseHelpers (val), SduiErrorType (val)
        local success, err = pcall(function()
            -- Line: 46
            -- upvalues: parseInteger (upval), a1 (val), a2 (val), a3 (val), a4 (val)
            return parseInteger(a1, a2, a3, a4)
        end)

        if success then
            return err
        end

        a2.dependencies.logger.reportError(
            SduiErrorType.FailedToParse,
            Cryo.Dictionary.join(
                if typeof(err) == "table" then
                    err
                else
                    if typeof(err) ~= "string" then {} else {message = err},
                {value = SduiParseHelpers.stringifyValue(a1)}
            ),
            a2.appPage
        )

        if typeof(err) == "table" then
            return err.overrideValue
        end

        return nil
    end,
    safeParseNumber = function(a1, a2, a3, a4)
        -- Line: 45
        -- upvalues: parseNumber (val), Cryo (val), SduiParseHelpers (val), SduiErrorType (val)
        local success, err = pcall(function()
            -- Line: 46
            -- upvalues: parseNumber (upval), a1 (val), a2 (val), a3 (val), a4 (val)
            return parseNumber(a1, a2, a3, a4)
        end)

        if success then
            return err
        end

        a2.dependencies.logger.reportError(
            SduiErrorType.FailedToParse,
            Cryo.Dictionary.join(
                if typeof(err) == "table" then
                    err
                else
                    if typeof(err) ~= "string" then {} else {message = err},
                {value = SduiParseHelpers.stringifyValue(a1)}
            ),
            a2.appPage
        )

        if typeof(err) == "table" then
            return err.overrideValue
        end

        return nil
    end,
    safeParseString = function(a1, a2, a3, a4)
        -- Line: 45
        -- upvalues: parseString (val), Cryo (val), SduiParseHelpers (val), SduiErrorType (val)
        local success, err = pcall(function()
            -- Line: 46
            -- upvalues: parseString (upval), a1 (val), a2 (val), a3 (val), a4 (val)
            return parseString(a1, a2, a3, a4)
        end)

        if success then
            return err
        end

        a2.dependencies.logger.reportError(
            SduiErrorType.FailedToParse,
            Cryo.Dictionary.join(
                if typeof(err) == "table" then
                    err
                else
                    if typeof(err) ~= "string" then {} else {message = err},
                {value = SduiParseHelpers.stringifyValue(a1)}
            ),
            a2.appPage
        )

        if typeof(err) == "table" then
            return err.overrideValue
        end

        return nil
    end,
    safeParseUDim = function(a1, a2, a3, a4)
        -- Line: 45
        -- upvalues: parseUDim (val), Cryo (val), SduiParseHelpers (val), SduiErrorType (val)
        local success, err = pcall(function()
            -- Line: 46
            -- upvalues: parseUDim (upval), a1 (val), a2 (val), a3 (val), a4 (val)
            return parseUDim(a1, a2, a3, a4)
        end)

        if success then
            return err
        end

        a2.dependencies.logger.reportError(
            SduiErrorType.FailedToParse,
            Cryo.Dictionary.join(
                if typeof(err) == "table" then
                    err
                else
                    if typeof(err) ~= "string" then {} else {message = err},
                {value = SduiParseHelpers.stringifyValue(a1)}
            ),
            a2.appPage
        )

        if typeof(err) == "table" then
            return err.overrideValue
        end

        return nil
    end,
    safeParseUDim2 = function(a1, a2, a3, a4)
        -- Line: 45
        -- upvalues: parseUDim2 (val), Cryo (val), SduiParseHelpers (val), SduiErrorType (val)
        local success, err = pcall(function()
            -- Line: 46
            -- upvalues: parseUDim2 (upval), a1 (val), a2 (val), a3 (val), a4 (val)
            return parseUDim2(a1, a2, a3, a4)
        end)

        if success then
            return err
        end

        a2.dependencies.logger.reportError(
            SduiErrorType.FailedToParse,
            Cryo.Dictionary.join(
                if typeof(err) == "table" then
                    err
                else
                    if typeof(err) ~= "string" then {} else {message = err},
                {value = SduiParseHelpers.stringifyValue(a1)}
            ),
            a2.appPage
        )

        if typeof(err) == "table" then
            return err.overrideValue
        end

        return nil
    end,
    safeParseUiComponent = function(a1, a2, a3, a4)
        -- Line: 45
        -- upvalues: parseUiComponent (val), Cryo (val), SduiParseHelpers (val), SduiErrorType (val)
        local success, err = pcall(function()
            -- Line: 46
            -- upvalues: parseUiComponent (upval), a1 (val), a2 (val), a3 (val), a4 (val)
            return parseUiComponent(a1, a2, a3, a4)
        end)

        if success then
            return err
        end

        a2.dependencies.logger.reportError(
            SduiErrorType.FailedToParse,
            Cryo.Dictionary.join(
                if typeof(err) == "table" then
                    err
                else
                    if typeof(err) ~= "string" then {} else {message = err},
                {value = SduiParseHelpers.stringifyValue(a1)}
            ),
            a2.appPage
        )

        if typeof(err) == "table" then
            return err.overrideValue
        end

        return nil
    end,
    safeParseVector2 = function(a1, a2, a3, a4)
        -- Line: 45
        -- upvalues: parseVector2 (val), Cryo (val), SduiParseHelpers (val), SduiErrorType (val)
        local success, err = pcall(function()
            -- Line: 46
            -- upvalues: parseVector2 (upval), a1 (val), a2 (val), a3 (val), a4 (val)
            return parseVector2(a1, a2, a3, a4)
        end)

        if success then
            return err
        end

        a2.dependencies.logger.reportError(
            SduiErrorType.FailedToParse,
            Cryo.Dictionary.join(
                if typeof(err) == "table" then
                    err
                else
                    if typeof(err) ~= "string" then {} else {message = err},
                {value = SduiParseHelpers.stringifyValue(a1)}
            ),
            a2.appPage
        )

        if typeof(err) == "table" then
            return err.overrideValue
        end

        return nil
    end,
    safeParseNumberToken = function(a1, a2, a3, a4)
        -- Line: 45
        -- upvalues: parseNumberToken (val), Cryo (val), SduiParseHelpers (val), SduiErrorType (val)
        local success, err = pcall(function()
            -- Line: 46
            -- upvalues: parseNumberToken (upval), a1 (val), a2 (val), a3 (val), a4 (val)
            return parseNumberToken(a1, a2, a3, a4)
        end)

        if success then
            return err
        end

        a2.dependencies.logger.reportError(
            SduiErrorType.FailedToParse,
            Cryo.Dictionary.join(
                if typeof(err) == "table" then
                    err
                else
                    if typeof(err) ~= "string" then {} else {message = err},
                {value = SduiParseHelpers.stringifyValue(a1)}
            ),
            a2.appPage
        )

        if typeof(err) == "table" then
            return err.overrideValue
        end

        return nil
    end,
    safeParseTypographyToken = function(a1, a2, a3, a4)
        -- Line: 45
        -- upvalues: parseTypographyToken (val), Cryo (val), SduiParseHelpers (val), SduiErrorType (val)
        local success, err = pcall(function()
            -- Line: 46
            -- upvalues: parseTypographyToken (upval), a1 (val), a2 (val), a3 (val), a4 (val)
            return parseTypographyToken(a1, a2, a3, a4)
        end)

        if success then
            return err
        end

        a2.dependencies.logger.reportError(
            SduiErrorType.FailedToParse,
            Cryo.Dictionary.join(
                if typeof(err) == "table" then
                    err
                else
                    if typeof(err) ~= "string" then {} else {message = err},
                {value = SduiParseHelpers.stringifyValue(a1)}
            ),
            a2.appPage
        )

        if typeof(err) == "table" then
            return err.overrideValue
        end

        return nil
    end,
    safeParseFontFromTypographyToken = function(a1, a2, a3, a4)
        -- Line: 45
        -- upvalues: parseFontFromTypographyToken (val), Cryo (val), SduiParseHelpers (val), SduiErrorType (val)
        local success, err = pcall(function()
            -- Line: 46
            -- upvalues: parseFontFromTypographyToken (upval), a1 (val), a2 (val), a3 (val), a4 (val)
            return parseFontFromTypographyToken(a1, a2, a3, a4)
        end)

        if success then
            return err
        end

        a2.dependencies.logger.reportError(
            SduiErrorType.FailedToParse,
            Cryo.Dictionary.join(
                if typeof(err) == "table" then
                    err
                else
                    if typeof(err) ~= "string" then {} else {message = err},
                {value = SduiParseHelpers.stringifyValue(a1)}
            ),
            a2.appPage
        )

        if typeof(err) == "table" then
            return err.overrideValue
        end

        return nil
    end,
    safeParseColorToken = function(a1, a2, a3, a4)
        -- Line: 45
        -- upvalues: parseColorToken (val), Cryo (val), SduiParseHelpers (val), SduiErrorType (val)
        local success, err = pcall(function()
            -- Line: 46
            -- upvalues: parseColorToken (upval), a1 (val), a2 (val), a3 (val), a4 (val)
            return parseColorToken(a1, a2, a3, a4)
        end)

        if success then
            return err
        end

        a2.dependencies.logger.reportError(
            SduiErrorType.FailedToParse,
            Cryo.Dictionary.join(
                if typeof(err) == "table" then
                    err
                else
                    if typeof(err) ~= "string" then {} else {message = err},
                {value = SduiParseHelpers.stringifyValue(a1)}
            ),
            a2.appPage
        )

        if typeof(err) == "table" then
            return err.overrideValue
        end

        return nil
    end,
    safeParseFocusNavActions = function(a1, a2, a3, a4)
        -- Line: 45
        -- upvalues: parseFocusNavActions (val), Cryo (val), SduiParseHelpers (val), SduiErrorType (val)
        local success, err = pcall(function()
            -- Line: 46
            -- upvalues: parseFocusNavActions (upval), a1 (val), a2 (val), a3 (val), a4 (val)
            return parseFocusNavActions(a1, a2, a3, a4)
        end)

        if success then
            return err
        end

        a2.dependencies.logger.reportError(
            SduiErrorType.FailedToParse,
            Cryo.Dictionary.join(
                if typeof(err) == "table" then
                    err
                else
                    if typeof(err) ~= "string" then {} else {message = err},
                {value = SduiParseHelpers.stringifyValue(a1)}
            ),
            a2.appPage
        )

        if typeof(err) == "table" then
            return err.overrideValue
        end

        return nil
    end,
    safeParseImageSetOrImageProp_ = function(a1, a2, a3, a4)
        -- Line: 45
        -- upvalues: parseImageSetOrImage (val), Cryo (val), SduiParseHelpers (val), SduiErrorType (val)
        local success, err = pcall(function()
            -- Line: 46
            -- upvalues: parseImageSetOrImage (upval), a1 (val), a2 (val), a3 (val), a4 (val)
            return parseImageSetOrImage(a1, a2, a3, a4)
        end)

        if success then
            return err
        end

        a2.dependencies.logger.reportError(
            SduiErrorType.FailedToParse,
            Cryo.Dictionary.join(
                if typeof(err) == "table" then
                    err
                else
                    if typeof(err) ~= "string" then {} else {message = err},
                {value = SduiParseHelpers.stringifyValue(a1)}
            ),
            a2.appPage
        )

        if typeof(err) == "table" then
            return err.overrideValue
        end

        return nil
    end,
}