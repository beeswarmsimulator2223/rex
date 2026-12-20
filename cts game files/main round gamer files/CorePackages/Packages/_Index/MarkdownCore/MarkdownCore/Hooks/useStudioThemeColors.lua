-- Script path: game:GetService("CorePackages").Packages._Index.MarkdownCore.MarkdownCore.Hooks.useStudioThemeColors
-- Decompile time: 2.49 ms

local Parent = script:FindFirstAncestor("Hooks").Parent
local React = require(Parent.Parent.React)
local Theme = require(Parent.Utils.Highlighter.Theme)

require(Parent.Types)

local isCli = require(Parent.Utils.isCli)

return function() -- Line: 8; upvalues: React (val), Theme (val), isCli (val)
    local v1, u5 = React.useState(Theme.defaultColors)
    React.useEffect(
        function() -- Line: 11; upvalues: isCli (upval), Theme (upval), u5 (val)
            local function getTokens() -- Line: 12; upvalues: isCli (upval), Theme (upval)
                if isCli() then
                    return Theme.defaultColors
                end

                local success, err = pcall(function() -- Line: 17
                    return settings().Studio.Theme
                end)

                if not success then
                    return {}
                end

                return {
                    background = err:GetColor(Enum.StudioStyleGuideColor.ScriptBackground),
                    iden = err:GetColor(Enum.StudioStyleGuideColor.ScriptText),
                    keyword = err:GetColor(Enum.StudioStyleGuideColor.ScriptKeyword),
                    builtin = err:GetColor(Enum.StudioStyleGuideColor.ScriptBuiltInFunction),
                    string = err:GetColor(Enum.StudioStyleGuideColor.ScriptString),
                    number = err:GetColor(Enum.StudioStyleGuideColor.ScriptNumber),
                    comment = err:GetColor(Enum.StudioStyleGuideColor.ScriptComment),
                    operator = err:GetColor(Enum.StudioStyleGuideColor.ScriptOperator),
                    custom = err:GetColor(Enum.StudioStyleGuideColor.ScriptBool),
                }
            end

            u5((getTokens()))

            local success, err = pcall(function() -- Line: 40; upvalues: u5 (upval), getTokens (val)
                return (settings()).Studio.ThemeChanged:Connect(function()
                    -- Line: 41
                    -- upvalues: u5 (upval), getTokens (upval)
                    u5((getTokens()))
                end)
            end)

            return function() -- Line: 46; upvalues: success (val), err (val)
                if success and err then
                    err:Disconnect()
                end
            end
        end,
        {}
    )

    return v1
end