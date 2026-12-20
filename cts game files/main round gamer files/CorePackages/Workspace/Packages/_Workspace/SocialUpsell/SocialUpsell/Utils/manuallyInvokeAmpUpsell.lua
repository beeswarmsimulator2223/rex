-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SocialUpsell.SocialUpsell.Utils.manuallyInvokeAmpUpsell
-- Decompile time: 2.55 ms

local SocialUpsell = script:FindFirstAncestor("SocialUpsell")
local Parent = SocialUpsell.Parent
local AmpUpsell = require(Parent.AmpUpsell)
local Constants = require(SocialUpsell.Constants)
local InExpAmpWizardController = AmpUpsell.InExpAmpWizardController
local AccessResponseEnum = AmpUpsell.AmpEnums.AccessResponseEnum
local DEFAULT_FAE_ENTRY_POINT_EVENT_CTX = Constants.DEFAULT_FAE_ENTRY_POINT_EVENT_CTX
local FStringCommsFAEFeatureName = require(SocialUpsell.Flag.FStringCommsFAEFeatureName)
local FStringCommsFAENamespace = require(SocialUpsell.Flag.FStringCommsFAENamespace)

return function(a1, a2, a3)
    -- Line: 14
    -- upvalues: DEFAULT_FAE_ENTRY_POINT_EVENT_CTX (val), InExpAmpWizardController (val)
    -- upvalues: FStringCommsFAEFeatureName (val), AccessResponseEnum (val), FStringCommsFAENamespace (val)
    -- types: a1: string?, a2: function?, a3: function?
    return InExpAmpWizardController.OpenAmpWizardContainerInExp(
        FStringCommsFAEFeatureName,
        function(a1, a2_2) -- Line: 18; upvalues: AccessResponseEnum (upval), a2 (val), a3 (val)
            if a1 ~= AccessResponseEnum.Granted then
                if a3 then
                    a3()
                end

                return
            end

            if not a2 then
                return
            end

            a2()
        end,
        nil,
        a1 or DEFAULT_FAE_ENTRY_POINT_EVENT_CTX,
        nil,
        FStringCommsFAENamespace
    )
end