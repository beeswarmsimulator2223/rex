-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.UserList.UserList.Hooks.useCtaRenderRow
-- Decompile time: 4.17 ms

local UserList = script:FindFirstAncestor("UserList")
local Parent = UserList.Parent
local React = require(Parent.React)
local ProfileCtaService = require(Parent.ProfileCtaService)
local Enums = require(UserList.Common.Enums)

require(UserList.Common.Types)

local CtaRow = require(UserList.Cta.CtaRow)
local SurfaceJoinCtaRow = require(UserList.Cta.SurfaceJoinCtaRow)
local useCtaActionHandlers = require(script.Parent.useCtaActionHandlers)
local Constants = require(UserList.Common.Constants)
local FFlagUserListCanonicalCtaAnalytics = require(UserList.Flags.FFlagUserListCanonicalCtaAnalytics)
local FFlagUserListDefaultCtaWidths = require(Parent.SharedFlags).FFlagUserListDefaultCtaWidths
local FFlagUserListSurfaceExtensions = (require(Parent.SharedFlags)).FFlagUserListSurfaceExtensions
local ProfileCTAService = ProfileCtaService.ProfileCTAService
local u50 = {}

return function(a1, a2)
    -- Line: 29
    -- upvalues: React (val), ProfileCTAService (val), useCtaActionHandlers (val), FFlagUserListDefaultCtaWidths (val)
    -- upvalues: Constants (val), FFlagUserListSurfaceExtensions (val), SurfaceJoinCtaRow (val), CtaRow (val)
    -- upvalues: Enums (val), u50 (val), FFlagUserListCanonicalCtaAnalytics (val)
    React.useEffect(
        function() -- Line: 30; upvalues: ProfileCTAService (upval)
            local u2 = ProfileCTAService.connectRealTimeUpdates()
            return function() -- Line: 32; upvalues: u2 (val)
                u2.Disconnect()
            end
        end,
        {}
    )

    local u9 = useCtaActionHandlers(a1)
    local v1 = {a1}
    local u15 = React.useMemo(
        function() -- Line: 39; upvalues: FFlagUserListDefaultCtaWidths (upval), a1 (val), Constants (upval)
            if FFlagUserListDefaultCtaWidths and a1 then
                if a1.primaryCtaMinWidth ~= nil and a1.primaryCtaMaxWidth ~= nil then
                    return a1
                end

                local v1 = table.clone(a1)
                local primaryCtaMinWidth = a1.primaryCtaMinWidth
                    or Constants.DEFAULT_PRIMARY_CTA_MIN_WIDTH
                v1.primaryCtaMinWidth = primaryCtaMinWidth
                local primaryCtaMaxWidth = a1.primaryCtaMaxWidth
                    or Constants.DEFAULT_PRIMARY_CTA_MAX_WIDTH
                v1.primaryCtaMaxWidth = primaryCtaMaxWidth

                return v1
            end

            return a1
        end,
        v1
    )

    return React.useMemo(
        function()
            -- Line: 53
            -- upvalues: FFlagUserListSurfaceExtensions (upval), u15 (val), SurfaceJoinCtaRow (upval), CtaRow (upval)
            -- upvalues: Enums (upval), a2 (val), u50 (upval), React (upval), u9 (val)
            -- upvalues: FFlagUserListCanonicalCtaAnalytics (upval)
            local u5 = if not FFlagUserListSurfaceExtensions then
                CtaRow
            else
                if not u15 then CtaRow else if not u15.join then CtaRow else SurfaceJoinCtaRow
            return function(a1, a2_2, a3)
                -- Line: 64
                -- upvalues: Enums (upval), a2 (upval), u50 (upval), React (upval), u5 (val), u9 (upval), u15 (upval)
                -- upvalues: FFlagUserListCanonicalCtaAnalytics (upval)
                -- types: a3: number
                if a2_2.type == Enums.EntityType.User then
                    return React.createElement(
                        u5,
                        {
                            createRow = a1,
                            entity = a2_2,
                            actionHandlers = u9,
                            ctaConfig = u15,
                            index = if not FFlagUserListCanonicalCtaAnalytics then
                                if not a2 then nil else a3
                            else
                                a3,
                            renderRow = a2,
                        }
                    )
                end

                if a2 then
                    return a2(a1, a2_2, a3)
                end

                return a1(u50)
            end
        end,
        {u9, u15, a2}
    )
end