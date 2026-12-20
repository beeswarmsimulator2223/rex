-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiCoreSystem.SduiCoreSystem.parseProps
-- Decompile time: 10.03 ms

local parseProps
local SduiCoreSystem = script:FindFirstAncestor("SduiCoreSystem")
local Parent = SduiCoreSystem.Parent
local Cryo = require(Parent.Cryo)
local React = require(Parent.React)
local SduiBuilderTypes = require(SduiCoreSystem.SduiBuilderTypes)

require(SduiCoreSystem.SduiComponentType)
require(SduiCoreSystem.SduiConfigTypes)

local SduiErrorType = (require(SduiCoreSystem.SduiErrors)).SduiErrorType
local SduiParseHelpers = require(SduiCoreSystem.SduiParseHelpers)
local SduiBuilderProcessingPhase = SduiBuilderTypes.SduiBuilderProcessingPhase
local ServerBindingPropMap = (require(Parent.SduiCompat)).ServerBindingPropMap

function parseProps(a1, a2, a3, a4, a5, a6, a7)
    -- Line: 32
    -- upvalues: SduiBuilderProcessingPhase (val), ServerBindingPropMap (val), parseProps (val), React (val)
    -- upvalues: SduiErrorType (val), Cryo (val), SduiParseHelpers (val)
    -- types: a2: table, a3: string
    local err, success

    if not a2 then
        return
    end

    assert(a2, "props must exist")

    local v1 = a6 or a4.componentDefinitions:getPropParsers(a1)

    if not v1 then
        return
    end

    assert(v1, "componentInterface must exist")

    local v2 = nil
    local v3 = nil
    local v4 = a2

    for i, j in a2, v2, v3 do
        local u34 = v1[i]

        if u34 then
            if a7 ~= SduiBuilderProcessingPhase.Render
                or a4.componentDefinitions:doesParserRequireRenderContext(u34) then
                success, err = pcall(function()
                    -- Line: 66
                    -- upvalues: u34 (val), j (val), ServerBindingPropMap (upval), parseProps (upval), a1 (val)
                    -- upvalues: a3 (val), a4 (val), a5 (val), a7 (val), React (upval)
                    local v1

                    if typeof(u34) ~= "table" then
                        if j == "NULL_PROP" then
                            return React.None
                        end

                        return u34(j, a4, a5, a7)
                    end

                    if typeof(j) ~= "table" then
                        error({
                            message = ("Invalid input %* for prop. Expected table"):format((typeof(j))),
                        })
                    end

                    local v2 = nil
                    local v3 = nil
                    local v4 = nil

                    for i, j2 in j, v3, v4 do
                        v1 = ServerBindingPropMap[i]

                        if v1 then
                            v2 = v2 or {}
                            v2[i] = v1
                        end
                    end

                    if v2 then
                        for k, n in v2 do
                            j[n] = j[k]
                        end
                    end

                    parseProps(a1, j, a3, a4, a5, u34, a7)

                    return j
                end)

                if not success then
                    a4.dependencies.logger.reportError(
                        SduiErrorType.FailedToParseProp,
                        Cryo.Dictionary.union(
                            {
                                name = a3,
                                componentType = a1,
                                propName = i,
                                value = SduiParseHelpers.stringifyValue(j),
                            },
                            if typeof(err) == "table" then
                                err
                            else
                                if typeof(err) ~= "string" then {} else {message = err}
                        ),
                        a4.appPage
                    )

                    if typeof(err) == "table" then
                        if not err.overrideValue then
                            v4[i] = nil
                        else
                            v4[i] = err.overrideValue
                        end
                    end
                elseif err ~= React.None then
                    v4[i] = err
                else
                    v4[i] = nil
                end
            end
        end
    end
end

return parseProps