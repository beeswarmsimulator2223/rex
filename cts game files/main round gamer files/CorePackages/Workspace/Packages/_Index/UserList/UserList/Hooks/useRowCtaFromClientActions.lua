-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.UserList.UserList.Hooks.useRowCtaFromClientActions
-- Decompile time: 5.59 ms

local UserList = script:FindFirstAncestor("UserList")
local Parent = UserList.Parent
local React = require(Parent.React)

require(UserList.Common.Types)

local Constants = require(UserList.Common.Constants)
local ClientCtaRegistry = require(UserList.Cta.ClientCtaRegistry)
local useFriendingHandlers = require(UserList.Hooks.useFriendingHandlers)

local function u25() -- Line: 26
end

return function(a1)
    -- Line: 28
    -- upvalues: useFriendingHandlers (val), React (val), ClientCtaRegistry (val), u25 (val), Constants (val)
    -- types: a1: table
    local u5 = useFriendingHandlers({showToast = a1.showToast, friendshipOriginSourceType = a1.friendshipOriginSourceType})
    local userId = a1.userId
    local v1, u11 = React.useState({})
    local u15 = React.useRef({})
    local u19 = React.useRef(true)

    React.useEffect(
        function() -- Line: 38; upvalues: u19 (val)
            u19.current = true
            return function() -- Line: 40; upvalues: u19 (upval)
                u19.current = false
            end
        end,
        {}
    )

    local u25_2 = v1[userId]
    local primaryClientAction = a1.primaryClientAction
    local secondaryClientAction = a1.secondaryClientAction
    local onClientActionSuccess = a1.onClientActionSuccess

    return React.useMemo(
        function()
            -- Line: 51
            -- upvalues: u11 (val), ClientCtaRegistry (upval), u5 (val), u15 (val), userId (val)
            -- upvalues: onClientActionSuccess (val), u19 (val), u25_2 (val), u25 (upval), Constants (upval)
            -- upvalues: primaryClientAction (val), secondaryClientAction (val)
            local function setInFlightAction(a1, a2) -- Line: 52; upvalues: u11 (upval); types: a1: string
                u11(function(a1_2) -- Line: 53; upvalues: a1 (val), a2 (val)
                    local v1 = table.clone(a1_2)
                    v1[a1] = a2

                    return v1
                end)
            end

            local function runAction(a1)
                -- Line: 60
                -- upvalues: ClientCtaRegistry (upval), u5 (upval), u15 (upval), userId (upval), u11 (upval)
                -- upvalues: onClientActionSuccess (upval), u19 (upval)
                local handlerKey = ClientCtaRegistry[a1].handlerKey
                local v1 = if not handlerKey then nil else u5[handlerKey]

                if not u15.current[userId] and v1 then
                    local u12 = userId
                    u15.current[u12] = true

                    u11(function(a1_2) -- Line: 53; upvalues: u12 (val), a1 (val)
                        local v1 = table.clone(a1_2)
                        v1[u12] = a1

                        return v1
                    end)

                    ;(v1(
                        u12,
                        function() -- Line: 69; upvalues: onClientActionSuccess (upval), a1 (val)
                            if onClientActionSuccess then
                                onClientActionSuccess(a1)
                            end
                        end
                    )):finally(function() -- Line: 73; upvalues: u15 (upval), u12 (val), u19 (upval), u11 (upval)
                        u15.current[u12] = nil

                        if u19.current then
                            local u6 = u12
                            local v1 = u11
                            local u8 = nil

                            v1(function(a1) -- Line: 53; upvalues: u6 (val), u8 (val)
                                local v1 = table.clone(a1)
                                v1[u6] = u8

                                return v1
                            end)
                        end
                    end)
                end
            end

            local function buildCta(a1)
                -- Line: 81
                -- upvalues: ClientCtaRegistry (upval), u25_2 (upval), u25 (upval), runAction (val), Constants (upval)
                local v1 = if not a1 then nil else ClientCtaRegistry[a1]

                if a1 ~= nil and v1 ~= nil then
                    local v2 = false

                    if u25_2 ~= nil then
                        v2 = u25_2 ~= a1
                    end

                    local v3 = {type = v1.buttonType, icon = v1.icon}
                    v3.onActivated = if not v1.isDisabled then
                        function() -- Line: 92; upvalues: runAction (upval), a1 (val)
                            runAction(a1)
                        end
                    else
                        u25
                    v3.isDisabled = if v1.isDisabled then true else if not v2 then nil else true
                    v3.isLoading = if u25_2 ~= a1 then nil else true
                    v3.minWidth = Constants.DEFAULT_PRIMARY_CTA_MIN_WIDTH
                    v3.maxWidth = Constants.DEFAULT_PRIMARY_CTA_MAX_WIDTH

                    return v3
                end

                return nil
            end

            return {
                primaryCta = buildCta(primaryClientAction),
                secondaryCta = buildCta(secondaryClientAction),
            }
        end,
        {
            userId,
            u25_2,
            primaryClientAction,
            secondaryClientAction,
            onClientActionSuccess,
            u5,
        }
    )
end