-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.UserList.UserList.Hooks.useCtaWithAnalyticsActivated
-- Decompile time: 2.04 ms

local UserList = script:FindFirstAncestor("UserList")
local Parent = UserList.Parent
local React = require(Parent.React)

require(UserList.Common.Types)

local Enums = require(UserList.Common.Enums)
local reportCtaActivated = require(UserList.Analytics.reportCtaActivated)
local reportViewCta = require(UserList.Analytics.reportViewCta)
local FFlagUserListCanonicalCtaAnalytics = require(UserList.Flags.FFlagUserListCanonicalCtaAnalytics)
local FFlagUserListViewCtaAnalytics = require(UserList.Flags.FFlagUserListViewCtaAnalytics)

return function(a1, a2, a3, a4, a5, a6)
    -- Line: 12
    -- upvalues: React (val), FFlagUserListViewCtaAnalytics (val), FFlagUserListCanonicalCtaAnalytics (val), Enums (val)
    -- upvalues: reportViewCta (val), reportCtaActivated (val)
    -- types: a3: string?, a4: number?, a5: boolean?, a6: function?
    return React.useCallback(
        function()
            -- Line: 20
            -- upvalues: a1 (val), a5 (val), a6 (val), a3 (val), FFlagUserListViewCtaAnalytics (upval)
            -- upvalues: FFlagUserListCanonicalCtaAnalytics (upval), Enums (upval), reportViewCta (upval), a2 (val)
            -- upvalues: reportCtaActivated (upval), a4 (val)
            if a1 and a1.onActivated then
                if not a5 and a6 then
                    a6({buttonType = a1.type, userId = a3 or ""})
                end

                if if not a5 then FFlagUserListCanonicalCtaAnalytics else FFlagUserListViewCtaAnalytics then
                    if not a5 or a1.type ~= Enums.ButtonTypes.View then
                        reportCtaActivated(a2, a1.type, a3 or "", a4)
                    else
                        reportViewCta(a2)
                    end
                end

                a1.onActivated()
            end
        end,
        {a1, a2, a3, a4, a5, a6}
    )
end