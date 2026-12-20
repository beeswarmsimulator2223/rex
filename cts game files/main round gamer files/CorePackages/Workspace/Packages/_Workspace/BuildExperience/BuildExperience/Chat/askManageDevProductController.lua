-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Chat.askManageDevProductController
-- Decompile time: 30.97 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local CreatorAgentChat = require(Parent.DataHydration.CreatorAgentChat)
local FFlagBuildExperienceDevProductModerationReadback = require(BuildExperience.Flags.FFlagBuildExperienceDevProductModerationReadback)
local wasDeveloperProductTextModerated = require(BuildExperience.utils.wasDeveloperProductTextModerated)

require(script.Parent.chatTypes)

local chatConstants = require(script.Parent.chatConstants)
require(script.Parent.localToolOverlay)

local createManageDevProductStore = require(script.Parent.createManageDevProductStore)
local FFlagBuildExperienceDevProductRecovery = require(BuildExperience.Flags.FFlagBuildExperienceDevProductRecovery)
local FFlagBuildExperienceMonetizationFailureCauses = require(BuildExperience.Flags.FFlagBuildExperienceMonetizationFailureCauses)
local FFlagBuildExperienceRemoveDevProductPriceCap = require(Parent.SharedFlags).FFlagBuildExperienceRemoveDevProductPriceCap
local toolControllerUtils = require(script.Parent.toolControllerUtils)
local monetizationFailureCauses = require(BuildExperience.utils.monetizationFailureCauses)
local downloadGeneratedImageAsync = require(BuildExperience.utils.downloadGeneratedImageAsync)
local StudioManageDevProductTool = CreatorAgentChat.StudioManageDevProductTool
local debug = CreatorAgentChat.debug
local awaitRequestState = toolControllerUtils.awaitRequestState
local getToolCallOrder = toolControllerUtils.getToolCallOrder
local u68 = createManageDevProductStore()

local function awaitPromise(a1) -- Line: 94; upvalues: chatConstants (val)
    local u1 = nil
    local u26 = nil
    local u3 = false

    a1:andThen(
        function(a1) -- Line: 97; upvalues: u1 (ref), u3 (ref)
            u1 = a1
            u3 = true
        end,
        function(a1) -- Line: 100; upvalues: u26 (ref), u3 (ref)
            u26 = a1
            u3 = true
        end
    )

    local v1 = os.clock() + chatConstants.CAS_RPC_TIMEOUT_SECONDS

    while not u3 do
        if not (os.clock() < v1) then
            break
        end

        task.wait()
    end

    if not u3 then
        a1:cancel()

        u26 = "The request timed out and its outcome is unknown. List developer products before retrying."
    end

    return u1, u26
end

local function messageFromRejection(a1) -- Line: 117
    if typeof(a1) == "table" and typeof(a1.errorMessage) == "string" then
        return a1.errorMessage
    end

    if a1 == nil then
        return "The request timed out."
    end

    return (tostring(a1))
end

local function detailCodeForFailure(a1, a2) -- Line: 127; types: a1: string, a2: string
    local v1 = string.lower(a2)

    if string.find(v1, "outcome is unknown", 1, true) then
        return "outcome_unknown"
    end

    if string.find(v1, "universe", 1, true) and string.find(v1, "publish", 1, true) then
        return "universe_not_published"
    end

    return a1 .. "_failed"
end

local function describeImageFailure(a1) -- Line: 139; upvalues: monetizationFailureCauses (val); types: a1: string?
    if a1 ~= nil and not string.find(string.lower(a1), "outcome is unknown", 1, true) then
        if monetizationFailureCauses.classify(a1) ~= nil then
            return a1
        end

        return monetizationFailureCauses.MESSAGES.imageFailed
    end

    return monetizationFailureCauses.MESSAGES.imageTimedOut
end

local function awaitMutation(a1)
    -- Line: 149
    -- upvalues: awaitPromise (val), FFlagBuildExperienceDevProductModerationReadback (val)
    local v1, v2 = awaitPromise(a1)

    if v1 ~= nil then
        return v1, nil
    end

    local product = if typeof(v2) ~= "table" then nil else v2.product
    local responseCode = if typeof(v2) ~= "table" then nil else v2.responseCode
    local v3 = false

    if product == nil then
        v3 = responseCode == 429
    end

    local v4 = if not FFlagBuildExperienceDevProductModerationReadback then
        nil
    else
        if typeof(v2) ~= "table" then
            nil
        else
            if v2.outcome ~= "unverified" then nil else "readback_unverified"

    return product,
        if typeof(v2) ~= "table" then
            if v2 ~= nil then tostring(v2) else "The request timed out."
        else
            if typeof(v2.errorMessage) ~= "string" then
                if v2 ~= nil then tostring(v2) else "The request timed out."
            else
                v2.errorMessage, v3, v4
end

local function proposalFromFlow(a1, a2, a3)
    -- Line: 165
    -- upvalues: FFlagBuildExperienceDevProductRecovery (val), FFlagBuildExperienceMonetizationFailureCauses (val)
    -- upvalues: monetizationFailureCauses (val)
    -- types: a1: table, a2: boolean?, a3: boolean?
    local v1
    local v2 = {
        toolCallId = a1.toolCallId,
        callOrder = a1.callOrder,
        action = a1.action,
        name = a1.name,
        description = a1.description,
        priceInRobux = a1.priceInRobux,
        productId = a1.productId,
        imageAssetId = a1.imageAssetId,
        isApproved = a2,
        isRejected = a3,
    }
    v2.isPending = if not FFlagBuildExperienceDevProductRecovery then nil else a1.isPending

    if not FFlagBuildExperienceDevProductRecovery then
        v1 = nil
    else
        v1 = false

        if a1.resultError ~= nil then
            v1 = not a3
        end
    end

    v2.hasError = v1
    v2.errorCause = if not FFlagBuildExperienceDevProductRecovery then
        nil
    else
        if not FFlagBuildExperienceMonetizationFailureCauses then
            nil
        else
            if a1.resultError == nil then
                nil
            else
                if a3 then
                    nil
                else
                    monetizationFailureCauses.classify(a1.resultError)
                        or (if not a1.canRetry then nil else "rateLimited")
    v2.canRetry = if not FFlagBuildExperienceDevProductRecovery then nil else a1.canRetry and not a3

    return v2
end

local function moderationError(a1, a2)
    -- Line: 193
    -- upvalues: FFlagBuildExperienceDevProductModerationReadback (val), wasDeveloperProductTextModerated (val)
    -- upvalues: FFlagBuildExperienceMonetizationFailureCauses (val), monetizationFailureCauses (val)
    -- types: a1: table
    local v1, v2, v3

    if a1.action ~= "create" and a1.action ~= "update" then
        return nil
    end

    if not FFlagBuildExperienceDevProductModerationReadback then
        v3 = false

        if a1.name ~= nil then
            v3 = false

            if a2.name ~= nil then
                v3 = a2.name ~= a1.name
            end
        end

        v1 = v3
        v3 = false

        if a1.description ~= nil then
            v3 = false

            if a1.description ~= "" then
                v3 = false

                if a2.description ~= nil then
                    v3 = a2.description ~= a1.description
                end
            end
        end

        v2 = v3
    else
        v1 = wasDeveloperProductTextModerated(a1.name, a2.name)
        v2 = wasDeveloperProductTextModerated(a1.description, a2.description)
    end

    if not v1 and not v2 then
        return nil
    end

    v3 = if not FFlagBuildExperienceMonetizationFailureCauses then
        monetizationFailureCauses.MESSAGES.moderated
            .. " Product %s already exists; do not create another. Ask the creator for plainer wording and update this product."
    else
        monetizationFailureCauses.MESSAGES.moderated
            .. " Do not create another product; product %s already exists. Ask the creator for plainer wording and update this product."
    local productId = a2.productId or a1.productId or "unknown"

    return v3:format((tostring(productId)))
end

return function(a1, a2, a3, a4, a5)
    -- Line: 224
    -- upvalues: StudioManageDevProductTool (val), u68 (val), monetizationFailureCauses (val)
    -- upvalues: FFlagBuildExperienceRemoveDevProductPriceCap (val), awaitMutation (val)
    -- upvalues: downloadGeneratedImageAsync (val), FFlagBuildExperienceDevProductRecovery (val)
    -- upvalues: FFlagBuildExperienceMonetizationFailureCauses (val), describeImageFailure (val)
    -- upvalues: FFlagBuildExperienceDevProductModerationReadback (val), toolControllerUtils (val)
    -- upvalues: proposalFromFlow (val), debug (val), awaitRequestState (val), chatConstants (val)
    -- upvalues: moderationError (val), detailCodeForFailure (val), getToolCallOrder (val)
    -- types: a2: table, a5: table?
    local u6 = a5

    if not u6 then
        u6 = StudioManageDevProductTool
    end

    local u7 = u68
    local u8 = nil
    local u9 = {}
    local u10 = nil

    local function performMutation(a1)
        -- Line: 239
        -- upvalues: monetizationFailureCauses (upval), FFlagBuildExperienceRemoveDevProductPriceCap (upval)
        -- upvalues: awaitMutation (upval), downloadGeneratedImageAsync (upval)
        -- upvalues: FFlagBuildExperienceDevProductRecovery (upval)
        -- upvalues: FFlagBuildExperienceMonetizationFailureCauses (upval), describeImageFailure (upval), u7 (val)
        -- upvalues: FFlagBuildExperienceDevProductModerationReadback (upval)
        -- types: a1: table
        local v1, v2, v3
        local universeId = a1.universeId

        if universeId == nil then
            return nil, monetizationFailureCauses.MESSAGES.noUniverse
        end

        if not FFlagBuildExperienceRemoveDevProductPriceCap and a1.priceInRobux ~= nil then
            if not (a1.priceInRobux < 1) and not (100 < a1.priceInRobux) then
                if a1.action ~= "create" then
                    if a1.productId == nil then
                        return nil, "A productId is required for this action."
                    end

                    if a1.action == "update" then
                        return awaitMutation(
                            u7.update(
                                universeId,
                                a1.productId,
                                {
                                    name = a1.name,
                                    description = a1.description,
                                    priceInRobux = a1.priceInRobux,
                                },
                                FFlagBuildExperienceDevProductModerationReadback
                            )
                        )
                    end

                    if a1.action == "activate" then
                        return awaitMutation(u7.activate(universeId, a1.productId))
                    end

                    if a1.action == "deactivate" then
                        return awaitMutation(u7.deactivate(universeId, a1.productId))
                    end

                    return nil, ("Unsupported action '%s'."):format(a1.action)
                end

                if a1.name ~= nil and a1.name ~= "" and a1.priceInRobux ~= nil then
                    if a1.imageAssetId ~= nil then
                        v2, v3 = awaitMutation(downloadGeneratedImageAsync(a1.imageAssetId))
                        v1 = v3

                        if v2 == nil then
                            if not FFlagBuildExperienceDevProductRecovery then
                                return nil, v1
                            end

                            if FFlagBuildExperienceMonetizationFailureCauses then
                                return nil,
                                    (("The product image could not be loaded. No product was created. %*"):format((describeImageFailure(v1)))),
                                    true
                            end

                            return nil, "The product image could not be loaded. No product was created.", true
                        end
                    end

                    return awaitMutation(
                        u7.create(
                            universeId,
                            {
                                name = a1.name,
                                description = a1.description,
                                priceInRobux = a1.priceInRobux,
                                imageFile = nil,
                            }
                        )
                    )
                end

                return nil, "A name and price are required to create a developer product."
            end

            return nil, "Developer-product prices must be between 1 and 100 Robux."
        end

        if a1.action ~= "create" then
            if a1.productId == nil then
                return nil, "A productId is required for this action."
            end

            if a1.action == "update" then
                return awaitMutation(
                    u7.update(
                        universeId,
                        a1.productId,
                        {
                            name = a1.name,
                            description = a1.description,
                            priceInRobux = a1.priceInRobux,
                        },
                        FFlagBuildExperienceDevProductModerationReadback
                    )
                )
            end

            if a1.action == "activate" then
                return awaitMutation(u7.activate(universeId, a1.productId))
            end

            if a1.action == "deactivate" then
                return awaitMutation(u7.deactivate(universeId, a1.productId))
            end

            return nil, ("Unsupported action '%s'."):format(a1.action)
        end

        if a1.name ~= nil and a1.name ~= "" and a1.priceInRobux ~= nil then
            if a1.imageAssetId ~= nil then
                v2, v3 = awaitMutation(downloadGeneratedImageAsync(a1.imageAssetId))
                v1 = v3

                if v2 == nil then
                    if not FFlagBuildExperienceDevProductRecovery then
                        return nil, v1
                    end

                    if FFlagBuildExperienceMonetizationFailureCauses then
                        return nil,
                            (("The product image could not be loaded. No product was created. %*"):format((describeImageFailure(v1)))),
                            true
                    end

                    return nil, "The product image could not be loaded. No product was created.", true
                end
            end

            return awaitMutation(
                u7.create(
                    universeId,
                    {
                        name = a1.name,
                        description = a1.description,
                        priceInRobux = a1.priceInRobux,
                        imageFile = nil,
                    }
                )
            )
        end

        return nil, "A name and price are required to create a developer product."
    end

    local function clearMutationCard(a1) -- Line: 296; upvalues: a3 (val); types: a1: table
        a3.removeDevProductTool(a1.toolCallId)
        a3.removeDevProductAction(a1.toolCallId)
    end

    local function recoverFailedSubmission(a1, a2_2, a3_2)
        -- Line: 301
        -- upvalues: FFlagBuildExperienceDevProductRecovery (upval), u8 (ref), a3 (val)
        -- upvalues: FFlagBuildExperienceMonetizationFailureCauses (upval), toolControllerUtils (upval), a2 (val)
        -- upvalues: proposalFromFlow (upval), a4 (val)
        -- types: a1: table, a2_2: string?, a3_2: number?
        if FFlagBuildExperienceDevProductRecovery and u8 ~= a1 then
            a3.removeDevProductAction(a1.toolCallId)
            return
        end

        if FFlagBuildExperienceDevProductRecovery
            and FFlagBuildExperienceMonetizationFailureCauses
            and a1.attempted
            and toolControllerUtils.isConversationGone(a3_2) then
            a1.isPending = false
            a1.canRetry = false
            a2[a1.toolCallId] = true

            a3.markSubmitted(a1.toolCallId)
            a3.setDevProductTool((proposalFromFlow(a1, true, false)))
            a3.removeDevProductAction(a1.toolCallId)

            u8 = nil

            if a4 ~= nil then
                a4(a2_2, a3_2)
            end

            return
        end

        a1.submitted = false

        if a4 == nil then
            return
        end

        a3.setDevProductTool((proposalFromFlow(a1, false, false)))
        a4(a2_2, a3_2)
    end

    local function submitResult(a1_2, a2_2, a3_2, a4)
        -- Line: 335
        -- upvalues: a1 (val), debug (upval), recoverFailedSubmission (val), awaitRequestState (upval)
        -- upvalues: chatConstants (upval), a2 (val), a3 (val), u8 (ref)
        -- types: a1_2: table, a2_2: table, a3_2: boolean, a4: string?
        local v1 = a1.submitActiveToolResult(a2_2, a3_2, a1_2.turnId, a1_2.referenceId)

        if v1 == nil then
            debug.log(
                "warn",
                "manage_developer_product tool_result submit aborted (no active session)",
                {toolCallId = a1_2.toolCallId}
            )

            recoverFailedSubmission(a1_2, a4, nil)

            return
        end

        local v2 = awaitRequestState(v1.state, os.clock() + chatConstants.CAS_RPC_TIMEOUT_SECONDS)

        if v2.status ~= "succeeded" then
            recoverFailedSubmission(a1_2, a4, v2.errorCode)

            debug.log(
                "warn",
                "manage_developer_product tool_result submit failed",
                {
                    sessionId = a1_2.sessionId,
                    toolCallId = a1_2.toolCallId,
                    turnId = a1_2.turnId,
                    referenceId = a1_2.referenceId,
                    action = a1_2.action,
                    state = debug.formatRequestState(v2),
                }
            )

            return
        end

        a2[a1_2.toolCallId] = true
        a3.markSubmitted(a1_2.toolCallId)
        a3.removeDevProductAction(a1_2.toolCallId)

        if u8 == a1_2 then
            u8 = nil
        end
    end

    local function submitApproval(a1)
        -- Line: 374
        -- upvalues: performMutation (val), moderationError (upval), detailCodeForFailure (upval)
        -- upvalues: FFlagBuildExperienceDevProductRecovery (upval), u8 (ref), a3 (val), proposalFromFlow (upval)
        -- upvalues: u6 (val), submitResult (val)
        -- types: a1: table
        local result, resultDetailCode, resultError, v1, v2, v3, v4, v5

        if a1.attempted then
            result = a1.result
            resultError = a1.resultError
            resultDetailCode = a1.resultDetailCode

            if FFlagBuildExperienceDevProductRecovery then
                a1.isPending = false
                a1.canRetry = false

                if a3.getOptimisticLocalTools(false).devProductByToolCallId[a1.toolCallId] ~= nil then
                    a3.setDevProductTool((proposalFromFlow(a1, true, false)))
                end
            end

            if result == nil or resultError ~= nil then
                v1 = u6.formatResultContent({
                    status = "error",
                    action = a1.action,
                    detailCode = resultDetailCode,
                    message = resultError or "The developer product change failed.",
                    product = result,
                })
                v2 = true
            else
                v3, v4 = u6.formatResultContent({status = "ok", action = a1.action, product = result})
                v1 = v3
                v2 = v4
            end

            submitResult(a1, v1, v2, nil)

            return
        end

        a1.attempted = true
        v2, v3, v4, v5 = performMutation(a1)
        result = v2
        resultError = v3
        resultDetailCode = v5

        if result ~= nil and resultError == nil and (moderationError(a1, result)) ~= nil then
            resultDetailCode = "name_moderated"
        end

        a1.result = result
        a1.resultError = resultError

        if resultError ~= nil and resultDetailCode == nil then
            resultDetailCode = detailCodeForFailure(a1.action, resultError)
        end

        a1.resultDetailCode = resultDetailCode

        if FFlagBuildExperienceDevProductRecovery
            and resultError ~= nil
            and v4
            and a1.action == "create"
            and u8 == a1 then
            a1.attempted = false
            a1.submitted = false
            a1.isPending = false
            a1.canRetry = true

            a3.setDevProductTool((proposalFromFlow(a1, false, false)))

            return
        end

        if FFlagBuildExperienceDevProductRecovery then
            a1.isPending = false
            a1.canRetry = false

            if a3.getOptimisticLocalTools(false).devProductByToolCallId[a1.toolCallId] ~= nil then
                a3.setDevProductTool((proposalFromFlow(a1, true, false)))
            end
        end

        if result == nil or resultError ~= nil then
            v1 = u6.formatResultContent({
                status = "error",
                action = a1.action,
                detailCode = resultDetailCode,
                message = resultError or "The developer product change failed.",
                product = result,
            })
            v2 = true
        else
            v3, v4 = u6.formatResultContent({status = "ok", action = a1.action, product = result})
            v1 = v3
            v2 = v4
        end

        submitResult(a1, v1, v2, nil)
    end

    local function submitRejection(a1, a2)
        -- Line: 440
        -- upvalues: a3 (val), proposalFromFlow (upval), submitApproval (val), u6 (val), submitResult (val)
        -- types: a1: table, a2: string?
        if not a1.attempted then
            submitResult(a1, u6.formatRejectionContent(a1.action, a2), false, a2)
            return
        end

        a3.setDevProductTool((proposalFromFlow(a1, true, false)))
        submitApproval(a1)
    end

    local function u25()
        -- Line: 453
        -- upvalues: u8 (ref), FFlagBuildExperienceDevProductRecovery (upval), a3 (val), proposalFromFlow (upval)
        -- upvalues: submitApproval (val)
        local u0 = u8

        if u0 ~= nil and not u0.submitted then
            u0.submitted = true

            if FFlagBuildExperienceDevProductRecovery then
                u0.isPending = true
                u0.canRetry = false
            end

            a3.setDevProductTool((proposalFromFlow(u0, true, false)))

            task.spawn(function() -- Line: 464; upvalues: submitApproval (upval), u0 (val)
                submitApproval(u0)
            end)
        end
    end

    local function u27() -- Line: 470; upvalues: u8 (ref), a3 (val), proposalFromFlow (upval), submitRejection (val)
        local u0 = u8

        if u0 ~= nil and not u0.submitted then
            u0.submitted = true
            a3.setDevProductTool((proposalFromFlow(u0, false, true)))

            task.spawn(function() -- Line: 477; upvalues: submitRejection (upval), u0 (val)
                submitRejection(u0, nil)
            end)
        end
    end

    local function runListRequest(a1_2, a2_2, a3, a4)
        -- Line: 484
        -- upvalues: a1 (val), monetizationFailureCauses (upval), awaitMutation (upval), u7 (val), u6 (val), u9 (val)
        -- upvalues: a2 (val), awaitRequestState (upval), chatConstants (upval), debug (upval)
        -- types: a1_2: string, a2_2: number?, a3: string?, a4: string
        local noUniverse, v1, v2, v3, v4
        local universeId = a1.universeId
        local v5 = nil

        if universeId ~= nil then
            v2, v3 = awaitMutation(u7.list(universeId))
            v5 = v2
            noUniverse = v3
        else
            noUniverse = monetizationFailureCauses.MESSAGES.noUniverse
        end

        if v5 == nil then
            v2 = u6.formatResultContent({
                status = "error",
                action = "list",
                detailCode = "list_failed",
                message = noUniverse or "Could not list developer products.",
            })
            v3 = true
        else
            v4, v1 = u6.formatResultContent({
                status = "ok",
                action = "list",
                count = #v5.developerProducts,
                products = v5.developerProducts,
                nextPageToken = v5.nextPageToken,
                truncated = v5.nextPageToken ~= nil,
            })
            v2 = v4
            v3 = v1
        end

        v4 = a1.submitActiveToolResult(v2, v3, a2_2, a3)
        u9[a1_2] = nil

        if v4 == nil then
            a2[a1_2] = nil
            return
        end

        v1 = awaitRequestState(v4.state, os.clock() + chatConstants.CAS_RPC_TIMEOUT_SECONDS)

        if v1.status ~= "succeeded" then
            a2[a1_2] = nil

            if v1.status == "pending" then
                v4.dispose()
            end

            debug.log(
                "warn",
                "manage_developer_product list submit failed",
                {sessionId = a4, toolCallId = a1_2, state = debug.formatRequestState(v1)}
            )
        end
    end

    local function clearMutationFlow() -- Line: 534; upvalues: u8 (ref), a3 (val), u10 (ref)
        local v1 = u8

        if v1 ~= nil then
            a3.removeDevProductTool(v1.toolCallId)
            a3.removeDevProductAction(v1.toolCallId)
        end

        u8 = nil
        u10 = nil
    end

    return {
        syncManageDevProductRequests = function(a1_2)
            -- Line: 543
            -- upvalues: u6 (val), a2 (val), u8 (ref), a3 (val), u10 (ref), u9 (val)
            -- upvalues: FFlagBuildExperienceDevProductRecovery (upval), a1 (val), awaitRequestState (upval)
            -- upvalues: chatConstants (upval), runListRequest (val), getToolCallOrder (upval), proposalFromFlow (upval)
            -- upvalues: u25 (ref), u27 (ref), debug (upval)
            local u25_2, u26, v1
            local u5, u6_2, u7, u8_2 = u6.findManageDevProductRequestInTurnState(a1_2, a2)

            if u5 == nil then
                v1 = u8

                if v1 ~= nil then
                    a3.removeDevProductTool(v1.toolCallId)
                    a3.removeDevProductAction(v1.toolCallId)
                end

                u8 = nil
                u10 = nil

                return false
            end

            v1, u25_2, u26 = u6.parseManageDevProductInput(u6_2)

            if v1 == nil then
                if u9[u5] then
                    return true
                end

                u9[u5] = true
                task.spawn(function()
                    -- Line: 560
                    -- upvalues: u25_2 (val), FFlagBuildExperienceDevProductRecovery (upval), u6_2 (val), u6 (upval)
                    -- upvalues: u26 (val), a1 (upval), u7 (val), u8_2 (val), u9 (upval), u5 (val)
                    -- upvalues: awaitRequestState (upval), chatConstants (upval), a2 (upval)
                    local v1 = false

                    if u25_2 == nil then
                        v1 = FFlagBuildExperienceDevProductRecovery

                        if v1 then
                            v1 = false

                            if typeof(u6_2) == "table" then
                                v1 = false

                                if typeof(u6_2.action) == "string" then
                                    v1 = false

                                    if string.lower(u6_2.action) == "update" then
                                        v1 = u6_2.imageAssetId ~= nil
                                    end
                                end
                            end
                        end
                    end

                    local v2 = if u6.resolveRequestKind == nil then
                        nil
                    else
                        u6.resolveRequestKind(u6_2)
                    local v3 = u6.formatResultContent({
                        status = "error",
                        kind = v2,
                        action = if not v1 then "unknown" else "update",
                        detailCode = if not v1 then u26 or "invalid_arguments" else "unsupported_image_update",
                        message = if not v1 then
                            u25_2 or "The developer-product request was malformed."
                        else
                            "Editing an existing developer product's image is not supported. No product was changed. Do not claim the image was updated or create a replacement product.",
                    })
                    local v4 = a1.submitActiveToolResult(v3, true, u7, u8_2)
                    u9[u5] = nil

                    if v4 == nil then
                        return
                    end

                    local v5 = awaitRequestState(v4.state, os.clock() + chatConstants.CAS_RPC_TIMEOUT_SECONDS)

                    if v5.status == "succeeded" then
                        a2[u5] = true
                        return
                    end

                    if v5.status == "pending" then
                        v4.dispose()
                    end
                end)

                return true
            end

            if u6.getActionKind(v1.action) == "read" then
                if u9[u5] then
                    return true
                end

                a2[u5] = true
                u9[u5] = true

                task.spawn(function()
                    -- Line: 602
                    -- upvalues: runListRequest (upval), u5 (val), u7 (val), u8_2 (val), a1_2 (val)
                    runListRequest(u5, u7, u8_2, a1_2.sessionId)
                end)

                return true
            end

            if u5 ~= u10 then
                u10 = u5
                local v2 = {
                    submitted = false,
                    attempted = false,
                    sessionId = a1_2.sessionId,
                    toolCallId = u5,
                    callOrder = getToolCallOrder(a1_2, u5),
                    turnId = u7,
                    referenceId = u8_2,
                    universeId = a1.universeId,
                    action = v1.action,
                    name = v1.name,
                    description = v1.description,
                    priceInRobux = v1.priceInRobux,
                    productId = v1.productId,
                    imageAssetId = v1.imageAssetId,
                }
                u8 = v2

                a3.setDevProductTool((proposalFromFlow(v2, false, false)))
                a3.setDevProductAction(u5, u25, u27)

                debug.log(
                    "info",
                    "manage_developer_product proposal displayed",
                    {toolCallId = u5, turnId = u7, referenceId = u8_2, action = v1.action}
                )
            end

            return true
        end,
        stopPending = function() -- Line: 653; upvalues: u9 (val), a2 (val), u8 (ref), a3 (val), u10 (ref)
            local v1 = false

            for i in u9 do
                u9[i] = nil
                a2[i] = nil
                v1 = true
            end

            local v2 = u8

            if v2 ~= nil and not v2.submitted then
                v2.submitted = true
                a3.removeDevProductTool(v2.toolCallId)
                a3.removeDevProductAction(v2.toolCallId)

                u8 = nil
                u10 = nil
                v1 = true
            end

            return v1
        end,
        trySubmitComposerText = function(a1)
            -- Line: 640
            -- upvalues: u8 (ref), a3 (val), proposalFromFlow (upval), submitRejection (val)
            -- types: a1: string
            local u1 = u8

            if u1 ~= nil and not u1.submitted then
                u1.submitted = true
                a3.setDevProductTool((proposalFromFlow(u1, false, true)))

                task.spawn(function() -- Line: 647; upvalues: submitRejection (upval), u1 (val), a1 (val)
                    submitRejection(u1, a1)
                end)

                return true
            end

            return false
        end,
    }
end