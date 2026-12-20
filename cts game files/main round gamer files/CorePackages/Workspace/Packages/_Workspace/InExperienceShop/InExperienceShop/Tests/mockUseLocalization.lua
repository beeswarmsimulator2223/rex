-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceShop.InExperienceShop.Tests.mockUseLocalization
-- Decompile time: 1.37 ms

local Parent = script:FindFirstAncestor("InExperienceShop").Parent
local jest = require(Parent.Dev.JestGlobals).jest

return function() -- Line: 22; upvalues: jest (val), Parent (val)
    jest.mock(
        Parent.Localization,
        function() -- Line: 23
            return {
                Hooks = {
                    useLocalization = function(a1) -- Line: 26; types: a1: table
                        local v1 = {}

                        for i, j in a1 do
                            if typeof(j) ~= "table" then
                                v1[i] = j
                            else
                                v1[i] = j[1]
                            end
                        end

                        return v1
                    end,
                },
                NumberLocalization = {
                    localize = function(a1, a2) -- Line: 39; types: a1: string, a2: string
                        return a1
                    end,
                },
            }
        end
    )
end