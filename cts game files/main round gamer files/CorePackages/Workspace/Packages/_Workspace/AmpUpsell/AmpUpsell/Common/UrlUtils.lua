-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AmpUpsell.AmpUpsell.Common.UrlUtils
-- Decompile time: 1.58 ms

local Parent = (script:FindFirstAncestor("AmpUpsell")).Parent
local UrlBase = require(Parent.UrlBuilder).UrlBase

return {
    buildAmpWizardUrl = function(a1, a2, a3, a4)
        -- Line: 17
        -- upvalues: UrlBase (val)
        -- types: a1: string, a2: string, a3: string?, a4: string?
        local v1 = (UrlBase.new("www")) .. "/amp-wizard?feature_name=" .. a1 .. "&namespace=" .. a2

        if a3 then
            v1 = v1 .. "&entry_point=" .. a3
        end

        if a4 then
            v1 = v1 .. "&returnpage=" .. a4
        end

        return v1
    end,
}