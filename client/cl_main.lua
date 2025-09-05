local QBCore = exports['qb-core']:GetCoreObject()
local spawnedPed = nil

CreateThread(function()
    if config.Interaction.Ped.usePed then
        local model = config.Interaction.Ped.pedModel
        if model and model ~= "" then
            RequestModel(model)
            local timeout = 0
            while not HasModelLoaded(model) and timeout < 500 do
                Wait(10)
                timeout = timeout + 10
            end

            if HasModelLoaded(model) then
                spawnedPed = CreatePed(
                    0,
                    model,
                    config.Interaction.Ped.pedLocation.x,
                    config.Interaction.Ped.pedLocation.y,
                    config.Interaction.Ped.pedLocation.z,
                    config.Interaction.Ped.heading,
                    false,
                    true
                )

                SetEntityInvincible(spawnedPed, true)
                SetBlockingOfNonTemporaryEvents(spawnedPed, true)
                FreezeEntityPosition(spawnedPed, true)
                PlaceObjectOnGroundProperly(spawnedPed)

                exports.ox_target:addLocalEntity(spawnedPed, {
                    {
                        distance = config.Interaction.distance - 0.2,
                        name = 'cityhall_ped',
                        label = 'Open Cityhall',
                        icon = 'fa-solid fa-building',
                        onSelect = function()
                            TriggerEvent("vd-cityhall:client:OpenCityhall")
                        end
                    }
                })
                return
            else
                print("^1[ERROR]^7 Failed to load ped model, falling back to location")
            end
        else
            print("^1[ERROR]^7 No ped model specified, falling back to location")
        end
    end

    local coords = config.Interaction.location
    exports.ox_target:addSphereZone({
        coords = coords,
        radius = 0.5,
        debug = false,
        options = {
            {
                name = 'cityhall_location',
                label = 'Open Cityhall',
                icon = 'fa-solid fa-building',
                onSelect = function()
                    TriggerEvent("vd-cityhall:client:OpenCityhall")
                end
            }
        }
    })
end)

local isUIOpen = false

RegisterNetEvent("vd-cityhall:client:OpenCityhall", function()
    if not isUIOpen then
        OpenCityHallUI()
    end
end)

function OpenCityHallUI()
    if isUIOpen then return end
    
    isUIOpen = true
    SetNuiFocus(true, true)
    SendNUIMessage({
        type = 'openCityHall',
        jobs = config.Jobs
    })
end

function CloseCityHallUI()
    if not isUIOpen then return end
    
    isUIOpen = false
    SetNuiFocus(false, false)
    SendNUIMessage({
        type = 'closeCityHall'
    })
    
    SetNuiFocus(false, false)
    SetCursorLocation(0.5, 0.5)
    
    print("^2[CityHall]^7 UI closed, focus removed")
end

RegisterNUICallback('closeCityHall', function(data, cb)
    CloseCityHallUI()
    cb('ok')
end)

RegisterNUICallback('applyForJob', function(data, cb)
    local job = data.job
    if job and config.Jobs[job] then
        TriggerServerEvent("vd-cityhall:server:GetJob", job)
        QBCore.Functions.Notify('Application submitted successfully!', 'success')
        CloseCityHallUI()
    else
        QBCore.Functions.Notify('Invalid job selection!', 'error')
    end
    cb('ok')
end)

CreateThread(function()
    while true do
        Wait(0)
        if isUIOpen then
            if IsControlJustPressed(0, 322) then
                CloseCityHallUI()
            end
        else
            Wait(500)
        end
    end
end)

AddEventHandler('onResourceStop', function(resourceName)
    if GetCurrentResourceName() == resourceName then
        if isUIOpen then
            CloseCityHallUI()
        end
    end
end)

AddEventHandler('QBCore:Client:OnPlayerUnload', function()
    if isUIOpen then
        CloseCityHallUI()
    end
end)

RegisterCommand('closecityhall', function()
    if isUIOpen then
        CloseCityHallUI()
        QBCore.Functions.Notify('City Hall UI closed', 'success')
    else
        QBCore.Functions.Notify('City Hall UI is not open', 'error')
    end
end, false)
