-- author "sancho thevisionary"

local ESX = exports["es_extended"]:getSharedObject()
local spawnCam = nil
local lastCoords = nil

-- Comprehensive Vector Mapping System for your server
local SpawnPoints = {
    -- Custom Business Sector (Matches your top_flight bossMenu coordinates)
    ['top_flight'] = { label = "Top Flight Security HQ", coords = vec3(1135.00, -770.99, 57.78), heading = 40.0 },
    
    -- Baseline City Sectors
    ['airport']    = { label = "Los Santos International Airport", coords = vec3(-1037.24, -2738.07, 20.17), heading = 328.5 },
    ['train']      = { label = "Legion Square Metro Station", coords = vec3(-211.24, -1023.01, 30.14), heading = 250.0 },
    ['pier']       = { label = "Del Perro Amusement Pier", coords = vec3(-1691.61, -1430.12, 5.01), heading = 142.1 },
    ['vinewood']   = { label = "Vinewood Hills Observatory", coords = vec3(-438.41, 1075.31, 325.80), heading = 160.0 },
    ['davis']      = { label = "Davis South Central Complex", coords = vec3(117.43, -1792.05, 29.01), heading = 320.0 },
    
    -- Blaine County Sectors
    ['sandy']      = { label = "Sandy Shores Motel Hub", coords = vec3(1159.22, 2715.42, 38.01), heading = 175.0 },
    ['grapeseed']  = { label = "Grapeseed Desert Airfield", coords = vec3(2123.34, 4782.11, 41.05), heading = 24.0 },
    ['paleto']     = { label = "Paleto Bay Wilderness Blvd", coords = vec3(-438.45, 6005.12, 31.49), heading = 44.5 },
    ['chiliad']    = { label = "Mount Chiliad Summit Grid", coords = vec3(425.12, 5612.44, 766.50), heading = 270.0 }
}

-- Safe Initialization Interceptor Thread
Citizen.CreateThread(function()
    while GetResourceState('spawnmanager') ~= 'started' do
        Citizen.Wait(100)
    end
    exports.spawnmanager:setAutoSpawn(false)
end)

function CreateOrbitCamera(targetCoords)
    if spawnCam then DestroyCam(spawnCam, false) end
    -- Standardized camera altitude layout offsets
    spawnCam = CreateCamWithParams("DEFAULT_SCRIPTED_CAMERA", targetCoords.x, targetCoords.y, targetCoords.z + 280.0, -70.0, 0.0, 0.0, 60.0, false, 0)
    SetCamActive(spawnCam, true)
    RenderScriptCams(true, false, 0, true, true)
end

RegisterNetEvent('esx:playerLoaded', function(xPlayer)
    local ped = PlayerPedId()
    
    if xPlayer and xPlayer.coords then
        lastCoords = vec3(xPlayer.coords.x, xPlayer.coords.y, xPlayer.coords.z)
    else
        lastCoords = GetEntityCoords(ped)
    end

    SetEntityVisible(ped, false, false)
    FreezeEntityPosition(ped, true)
    SetEntityCoords(ped, 0.0, 0.0, 500.0, false, false, false, false)
    
    DoScreenFadeIn(500)
    Citizen.Wait(500)
    
    SetNuiFocus(true, true)
    CreateOrbitCamera(lastCoords)
    SendNUIMessage({ action = "openSpawnMenu" })
end)

RegisterNUICallback('previewLocation', function(data, cb)
    if data.location == 'last_loc' then
        if lastCoords then CreateOrbitCamera(lastCoords) end
    else
        local target = SpawnPoints[data.location]
        if target then CreateOrbitCamera(target.coords) end
    end
    cb({ success = true })
end)

RegisterNUICallback('confirmSpawnSelection', function(data, cb)
    local destination = nil
    local heading = 0.0

    if data.location == 'last_loc' then
        destination = lastCoords or vec3(-211.24, -1023.01, 30.14)
        heading = 0.0
    else
        local target = SpawnPoints[data.location]
        if target then
            destination = target.coords
            heading = target.heading
        end
    end

    if not destination then cb({ success = false }) return end

    SetNuiFocus(false, false)
    SendNUIMessage({ action = "closeSpawnMenu" })
    
    DoScreenFadeOut(800)
    Citizen.Wait(1000)

    local ped = PlayerPedId()
    SetEntityCoords(ped, destination.x, destination.y, destination.z, false, false, false, false)
    SetEntityHeading(ped, heading)
    
    SetEntityVisible(ped, true, false)
    FreezeEntityPosition(ped, false)

    RenderScriptCams(false, true, 1500, true, true)
    DestroyCam(spawnCam, false)
    spawnCam = nil

    Citizen.Wait(500)
    DoScreenFadeIn(1200)
    
    ESX.ShowNotification('~g~Welcome back. Arrival signature synchronized.~s~')
    cb({ success = true })
end)

RegisterCommand('testspawn', function()
    local ped = PlayerPedId()
    lastCoords = GetEntityCoords(ped)
    TriggerEvent('esx:playerLoaded', { coords = { x = lastCoords.x, y = lastCoords.y, z = lastCoords.z } })
end, false)
