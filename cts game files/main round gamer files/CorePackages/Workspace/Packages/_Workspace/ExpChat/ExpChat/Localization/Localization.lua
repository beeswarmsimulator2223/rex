-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.Localization.Localization
-- Decompile time: 7.02 ms

local Parent = script:FindFirstAncestor("ExpChat").Parent
local Roact = require(Parent.Roact)
local React = require(Parent.React)
local Dictionary = require(Parent.llama).Dictionary

local function mapStringToBeLocalized(a1, a2) -- Line: 9; types: a1: userdata
    if type(a2) == "table" then
        local success, err = pcall(function() -- Line: 11; upvalues: a1 (val), a2 (val)
            return a1:FormatByKey(a2[1], a2[2])
        end)

        if success then
            return err
        end

        return ""
    end

    if type(a2) ~= "string" then
        return ""
    end

    local success_2, err_2 = pcall(function() -- Line: 21; upvalues: a1 (val), a2 (val)
        return a1:FormatByKey(a2)
    end)

    if success_2 then
        return err_2
    end

    return ""
end

local function getConnect(a1) -- Line: 35; upvalues: Dictionary (val), mapStringToBeLocalized (val), Roact (val)
    return function(a1_2)
        -- Line: 36
        -- upvalues: Dictionary (upval), mapStringToBeLocalized (upval), Roact (upval), a1 (val)
        local function transformedMapper(a1, a2)
            -- Line: 37
            -- upvalues: Dictionary (upval), a1_2 (val), mapStringToBeLocalized (upval)
            -- types: a1: userdata
            return Dictionary.map(
                a1_2(a2),
                function(a1_2, a2) -- Line: 38; upvalues: mapStringToBeLocalized (upval), a1 (val)
                    return (mapStringToBeLocalized(a1, a1_2))
                end
            )
        end

        return function(a1_2)
            -- Line: 43
            -- upvalues: Roact (upval), a1 (upval), Dictionary (upval), transformedMapper (val)
            local v1 = Roact.Component:extend("Connected-" .. (tostring(a1_2)))

            function v1.render(a1_3)
                -- Line: 46
                -- upvalues: Roact (upval), a1 (upval), a1_2 (val), Dictionary (upval), transformedMapper (upval)
                return Roact.createElement(
                    a1.Consumer,
                    {
                        render = function(a1)
                            -- Line: 48
                            -- upvalues: Roact (upval), a1_2 (upval), Dictionary (upval), a1_3 (val)
                            -- upvalues: transformedMapper (upval)
                            -- types: a1: userdata
                            return Roact.createElement(a1_2, Dictionary.join(a1_3.props, transformedMapper(a1, a1_3.props)))
                        end,
                    }
                )
            end

            return v1
        end
    end
end

local function getUseLocalization(a1)
    -- Line: 62
    -- upvalues: React (val), Dictionary (val), mapStringToBeLocalized (val)
    return function(a1_2)
        -- Line: 63
        -- upvalues: React (upval), a1 (val), Dictionary (upval), mapStringToBeLocalized (upval)
        -- types: a1_2: table
        local u4 = React.useContext(a1)
        return Dictionary.map(
            a1_2,
            function(a1, a2) -- Line: 65; upvalues: mapStringToBeLocalized (upval), u4 (val)
                return (mapStringToBeLocalized(u4, a1))
            end
        )
    end
end

return function(a1)
    -- Line: 71
    -- upvalues: Roact (val), Dictionary (val), mapStringToBeLocalized (val), React (val)
    -- types: a1: userdata
    local u4 = Roact.createContext(a1)
    return {
        Consumer = u4.Consumer,
        Provider = u4.Provider,
        connect = function(a1)
            -- Line: 36
            -- upvalues: Dictionary (upval), mapStringToBeLocalized (upval), Roact (upval), u4 (val)
            local function transformedMapper(a1_2, a2)
                -- Line: 37
                -- upvalues: Dictionary (upval), a1 (val), mapStringToBeLocalized (upval)
                -- types: a1_2: userdata
                return Dictionary.map(
                    a1(a2),
                    function(a1, a2) -- Line: 38; upvalues: mapStringToBeLocalized (upval), a1_2 (val)
                        return (mapStringToBeLocalized(a1_2, a1))
                    end
                )
            end

            return function(a1)
                -- Line: 43
                -- upvalues: Roact (upval), u4 (upval), Dictionary (upval), transformedMapper (val)
                local v1 = Roact.Component:extend("Connected-" .. (tostring(a1)))

                function v1.render(a1_2)
                    -- Line: 46
                    -- upvalues: Roact (upval), u4 (upval), a1 (val), Dictionary (upval), transformedMapper (upval)
                    return Roact.createElement(
                        u4.Consumer,
                        {
                            render = function(a1_3)
                                -- Line: 48
                                -- upvalues: Roact (upval), a1 (upval), Dictionary (upval), a1_2 (val)
                                -- upvalues: transformedMapper (upval)
                                -- types: a1_3: userdata
                                return Roact.createElement(a1, Dictionary.join(a1_2.props, transformedMapper(a1_3, a1_2.props)))
                            end,
                        }
                    )
                end

                return v1
            end
        end,
        useLocalization = function(a1)
            -- Line: 63
            -- upvalues: React (upval), u4 (val), Dictionary (upval), mapStringToBeLocalized (upval)
            -- types: a1: table
            local u4_2 = React.useContext(u4)
            return Dictionary.map(
                a1,
                function(a1, a2) -- Line: 65; upvalues: mapStringToBeLocalized (upval), u4_2 (val)
                    return (mapStringToBeLocalized(u4_2, a1))
                end
            )
        end,
    }
end