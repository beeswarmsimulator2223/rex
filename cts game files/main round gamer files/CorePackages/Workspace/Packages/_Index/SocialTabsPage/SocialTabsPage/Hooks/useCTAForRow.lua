-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialTabsPage.SocialTabsPage.Hooks.useCTAForRow
-- Decompile time: 2.68 ms

local SocialTabsPage = script:FindFirstAncestor("SocialTabsPage")
local Parent = SocialTabsPage.Parent
local React = require(Parent.React)
local useSignalState = (require(Parent.SignalsReact)).useSignalState
local DataStatus = (require(Parent.DataHydration)).DataStatus
local ButtonTypes = require(Parent.UserList).Enums.ButtonTypes
local mapProfileCTAToRowCTA = require(SocialTabsPage.Utils.mapProfileCTAToRowCTA)

require(SocialTabsPage.Common.Types)

local function u30() -- Line: 27
    return nil
end

return function(a1, a2, a3, a4)
    -- Line: 31
    -- upvalues: u30 (val), useSignalState (val), React (val), DataStatus (val), mapProfileCTAToRowCTA (val)
    -- upvalues: ButtonTypes (val)
    -- types: a3: string, a4: table?
    local data = if not a1 then u30 else a1.data
    local status = if not a1 then u30 else a1.status
    local u13 = useSignalState(data)
    local u17 = useSignalState(status)

    return React.useMemo(
        function()
            -- Line: 43
            -- upvalues: u17 (val), DataStatus (upval), mapProfileCTAToRowCTA (upval), u13 (val), a2 (val), a3 (val)
            -- upvalues: ButtonTypes (upval), a4 (val)
            if u17 == DataStatus.NotReady then
                return nil
            end

            local v1 = mapProfileCTAToRowCTA(u13, a2, a3)

            if v1 and v1.type == ButtonTypes.Join and a4 then
                local onActivated = v1.onActivated
                return {
                    type = v1.type,
                    onActivated = function() -- Line: 54; upvalues: onActivated (val), a4 (upval)
                        if onActivated then
                            onActivated()
                        end

                        a4.joinExperience()
                    end,
                    isDisabled = not a4.isInExperience,
                    isLoading = a4.isLoading,
                }
            end

            return v1
        end,
        {u13, u17, a2, a3, a4}
    )
end