-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.GameLocalization.GameLocalization
-- Decompile time: 5.31 ms

local Parent = script:FindFirstAncestor("ExpChat").Parent
local React = require(Parent.React)
local Dictionary = require(Parent.llama).Dictionary

local function getConnect(a1) -- Line: 6; upvalues: Dictionary (val), React (val)
    return function(a1_2) -- Line: 7; upvalues: Dictionary (upval), React (upval), a1 (val)
        local function transformedMapper(a1, a2) -- Line: 8; upvalues: Dictionary (upval), a1_2 (val)
            return Dictionary.map(
                a1_2(a2),
                function(a1_2, a2) -- Line: 9; upvalues: a1 (val); types: a1_2: string
                    local success, err = pcall(function() -- Line: 10; upvalues: a1 (upval), a1_2 (val)
                        return a1:TranslateGameText(game, a1_2)
                    end)

                    if success then
                        return err
                    end

                    return ""
                end
            )
        end

        return function(a1_2)
            -- Line: 22
            -- upvalues: React (upval), a1 (upval), Dictionary (upval), transformedMapper (val)
            local v1 = React.Component:extend("Connected-" .. (tostring(a1_2)))

            function v1.render(a1_3)
                -- Line: 25
                -- upvalues: React (upval), a1 (upval), a1_2 (val), Dictionary (upval), transformedMapper (upval)
                return React.createElement(
                    a1.Consumer,
                    {
                        render = function(a1)
                            -- Line: 27
                            -- upvalues: React (upval), a1_2 (upval), Dictionary (upval), a1_3 (val)
                            -- upvalues: transformedMapper (upval)
                            return React.createElement(a1_2, Dictionary.join(a1_3.props, transformedMapper(a1, a1_3.props)))
                        end,
                    }
                )
            end

            return v1
        end
    end
end

return function(a1) -- Line: 41; upvalues: React (val), Dictionary (val)
    local u4 = React.createContext(a1)
    return {
        Consumer = u4.Consumer,
        Provider = u4.Provider,
        connect = function(a1) -- Line: 7; upvalues: Dictionary (upval), React (upval), u4 (val)
            local function transformedMapper(a1_2, a2) -- Line: 8; upvalues: Dictionary (upval), a1 (val)
                return Dictionary.map(
                    a1(a2),
                    function(a1, a2) -- Line: 9; upvalues: a1_2 (val); types: a1: string
                        local success, err = pcall(function() -- Line: 10; upvalues: a1_2 (upval), a1 (val)
                            return a1_2:TranslateGameText(game, a1)
                        end)

                        if success then
                            return err
                        end

                        return ""
                    end
                )
            end

            return function(a1)
                -- Line: 22
                -- upvalues: React (upval), u4 (upval), Dictionary (upval), transformedMapper (val)
                local v1 = React.Component:extend("Connected-" .. (tostring(a1)))

                function v1.render(a1_2)
                    -- Line: 25
                    -- upvalues: React (upval), u4 (upval), a1 (val), Dictionary (upval), transformedMapper (upval)
                    return React.createElement(
                        u4.Consumer,
                        {
                            render = function(a1_3)
                                -- Line: 27
                                -- upvalues: React (upval), a1 (upval), Dictionary (upval), a1_2 (val)
                                -- upvalues: transformedMapper (upval)
                                return React.createElement(a1, Dictionary.join(a1_2.props, transformedMapper(a1_3, a1_2.props)))
                            end,
                        }
                    )
                end

                return v1
            end
        end,
    }
end