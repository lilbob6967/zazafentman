local RunService = game:GetService("RunService")
local Players = game:GetService("Players")
local VirtualInputManager = game:GetService("VirtualInputManager")

-- Configuration
local Config = {
    EnableAutoBlock = true,
    DetectionDistance = 20,
    ReactionTime = 0.0, -- seconds
    BlockHoldTime = 0.185, -- seconds

    EnableChaseBlock = true,
    ChaseDetectionDistance = 30,

    EnableAutoPunishAnim = true,
    EnableAutoPunishSound = true,

    BlockKey = Enum.KeyCode.F
}

-- Hardcoded IDs from file
local WATCH_IDS = {
    ["rbxassetid://127851700400958"] = true, ["rbxassetid://72548435296350"] = true,
    ["rbxassetid://84547415708554"] = true, ["rbxassetid://95295463826732"] = true,
    ["rbxassetid://105077924973072"] = true, ["rbxassetid://124862357369335"] = true,
    ["rbxassetid://81630213087988"] = true, ["rbxassetid://110146909061402"] = true,
    ["rbxassetid://123414935051274"] = true, ["rbxassetid://108636011034323"] = true,
    ["rbxassetid://105376952884290"] = true, ["rbxassetid://75425383606016"] = true,
    ["rbxassetid://75961842881209"] = true, ["rbxassetid://140487289646129"] = true,
    ["rbxassetid://72211631197834"] = true, ["rbxassetid://115220151812065"] = true,
    ["rbxassetid://114648729358082"] = true, ["rbxassetid://95002584969527"] = true,
    ["rbxassetid://90981055255583"] = true, ["rbxassetid://96185406489877"] = true,
    ["rbxassetid://119042572747325"] = true, ["rbxassetid://105287938257399"] = true,
    ["rbxassetid://94588892125071"] = true, ["rbxassetid://97868312130612"] = true,
    ["rbxassetid://140588454098230"] = true, ["rbxassetid://138826758216894"] = true,
    ["rbxassetid://75337033003776"] = true, ["rbxassetid://138489871864252"] = true,
    ["rbxassetid://109718372214725"] = true, ["rbxassetid://121800365664070"] = true,
    ["rbxassetid://96513213736303"] = true, ["rbxassetid://79037514387169"] = true,
    ["rbxassetid://126277739156443"] = true, ["rbxassetid://99710481887795"] = true,
    ["rbxassetid://121322029260156"] = true, ["rbxassetid://122655618588472"] = true,
    ["rbxassetid://71784337627181"] = true, ["rbxassetid://125120382787311"] = true,
    ["rbxassetid://98365018553171"] = true, ["rbxassetid://80150988150906"] = true,
    ["rbxassetid://86918383671100"] = true, ["rbxassetid://85887300265206"] = true,
    ["rbxassetid://79568627671998"] = true, ["rbxassetid://105870773841535"] = true,
    ["rbxassetid://130659585624615"] = true, ["rbxassetid://138626478088332"] = true,
    ["rbxassetid://96327114254575"] = true, ["rbxassetid://107029561762376"] = true,
    ["rbxassetid://117831239064143"] = true, ["rbxassetid://85068785050521"] = true,
    ["rbxassetid://79086910454958"] = true, ["rbxassetid://108027796023968"] = true,
    ["rbxassetid://99205259396653"] = true, ["rbxassetid://133936641185614"] = true,
    ["rbxassetid://122573730331631"] = true, ["rbxassetid://82400997593751"] = true,
    ["rbxassetid://118634493886688"] = true, ["rbxassetid://139280948741186"] = true,
    ["rbxassetid://109340494549365"] = true, ["rbxassetid://98577624776161"] = true,
    ["rbxassetid://106474043944206"] = true, ["rbxassetid://91990544700842"] = true,
    ["rbxassetid://107825127494342"] = true, ["rbxassetid://97504088532041"] = true,
    ["rbxassetid://104087365067491"] = true, ["rbxassetid://97215638330770"] = true,
    ["rbxassetid://100474683542881"] = true, ["rbxassetid://131279921755936"] = true,
    ["rbxassetid://123236749567737"] = true, ["rbxassetid://74550814125588"] = true,
    ["rbxassetid://114375152692460"] = true, ["rbxassetid://105878146832347"] = true,
    ["rbxassetid://133240987753043"] = true, ["rbxassetid://130806585141471"] = true,
    ["rbxassetid://131967150738931"] = true, ["rbxassetid://84442064935420"] = true,
    ["rbxassetid://139833047658617"] = true, ["rbxassetid://79271374075726"] = true,
    ["rbxassetid://84080901810314"] = true, ["rbxassetid://125689391910002"] = true,
    ["rbxassetid://98783064085844"] = true, ["rbxassetid://85148168523745"] = true,
    ["rbxassetid://108686045412945"] = true, ["rbxassetid://79718433989469"] = true,
    ["rbxassetid://80504019426174"] = true, ["rbxassetid://100835844904897"] = true,
    ["rbxassetid://101862938993177"] = true, ["rbxassetid://100919783371339"] = true,
    ["rbxassetid://77583711129628"] = true, ["rbxassetid://116910683335467"] = true,
    ["rbxassetid://108708446862011"] = true, ["rbxassetid://101283990868172"] = true,
    ["rbxassetid://74580112757879"] = true, ["rbxassetid://101107501526373"] = true,
    ["rbxassetid://108376755316792"] = true, ["rbxassetid://77284264481284"] = true,
    ["rbxassetid://84359513001979"] = true, ["rbxassetid://79436586236026"] = true,
    ["rbxassetid://102285403332509"] = true, ["rbxassetid://104137631480391"] = true,
    ["rbxassetid://114913455544468"] = true, ["rbxassetid://84602523265622"] = true,
    ["rbxassetid://102085681670810"] = true, ["rbxassetid://115446267797335"] = true,
    ["rbxassetid://133447840605824"] = true, ["rbxassetid://113963875117859"] = true,
    ["rbxassetid://106282708121342"] = true, ["rbxassetid://101681158700275"] = true,
    ["rbxassetid://114985590391235"] = true, ["rbxassetid://108449614447004"] = true,
    ["rbxassetid://122170399962557"] = true, ["rbxassetid://117638619792450"] = true,
    ["rbxassetid://111083699259354"] = true, ["rbxassetid://88849926869776"] = true,
    ["rbxassetid://89537672683114"] = true, ["rbxassetid://109598602517674"] = true
}

local CHASE_IDS = {
    ["rbxassetid://110978068388232"] = true, ["rbxassetid://104148378077935"] = true,
    ["rbxassetid://129392532939530"] = true, ["rbxassetid://99451940496871"] = true,
    ["rbxassetid://134461702265323"] = true, ["rbxassetid://81786875517933"] = true,
    ["rbxassetid://130013701390383"] = true, ["rbxassetid://130284226842903"] = true,
    ["rbxassetid://132855702748568"] = true, ["rbxassetid://120951759618134"] = true,
    ["rbxassetid://130135202362252"] = true, ["rbxassetid://140597320237985"] = true,
    ["rbxassetid://81708642912019"] = true, ["rbxassetid://122074769949629"] = true,
    ["rbxassetid://134917827147266"] = true
}

local PUNISH_IDS = {
    ["rbxassetid://80843134889167"]  = true,
    ["rbxassetid://90226048419187"]  = true,
    ["rbxassetid://111902759344637"] = true,
    ["rbxassetid://85382723645632"]  = true,
}

local PUNISH_SOUND_IDS = {
    ["4306994267"] = true,
    ["4306994664"] = true,
    ["4306994923"] = true,
}

-- State variables
local isBlocking = false
local blockPending = false
local blockFireAt = 0
local blockReleaseAt = 0

local isChasing = false
local activeAnims = {}

local punishActiveAnims = {}
local punishPending = false
local soundPunishPending = false

local function PressBlock()
    -- Uses VirtualInputManager to safely simulate keystrokes inside Studio or Executors
    VirtualInputManager:SendKeyEvent(true, Config.BlockKey, false, game)
end

local function ReleaseBlock()
    VirtualInputManager:SendKeyEvent(false, Config.BlockKey, false, game)
end

local function DoPunish()
    -- Release block and simulate M1 click
    ReleaseBlock()
    isBlocking = false
    isChasing = false
    
    VirtualInputManager:SendMouseButtonEvent(0, 0, 0, true, game, 1)
    task.spawn(function()
        task.wait(0.01)
        VirtualInputManager:SendMouseButtonEvent(0, 0, 0, false, game, 1)
    end)
end

local function ScanSoundsForPunish(character)
    if not character then return false end
    for _, desc in ipairs(character:GetDescendants()) do
        if desc:IsA("Sound") then
            local sid = tostring(desc.SoundId):match("%d+") or ""
            if sid ~= "" and PUNISH_SOUND_IDS[sid] then
                return true
            end
        end
    end
    return false
end

RunService.RenderStepped:Connect(function()
    local localPlayer = Players.LocalPlayer
    local lpChar = localPlayer and localPlayer.Character
    local lpRoot = lpChar and lpChar:FindFirstChild("HumanoidRootPart")
    
    if not lpRoot then return end
    
    local now = tick()
    
    -- Handle Auto Punish via Animation
    if Config.EnableAutoPunishAnim then
        local lpAnimator = lpChar:FindFirstChildOfClass("Humanoid") and lpChar.Humanoid:FindFirstChildOfClass("Animator")
        if lpAnimator then
            local currentlyPunishing = {}
            for _, track in ipairs(lpAnimator:GetPlayingAnimationTracks()) do
                if track.Animation and track.Animation.AnimationId then
                    local id = track.Animation.AnimationId
                    if PUNISH_IDS[id] then
                        currentlyPunishing[id] = true
                        if not punishActiveAnims[id] then
                            punishActiveAnims[id] = true
                            if not punishPending then
                                punishPending = true
                                DoPunish()
                            end
                        end
                    end
                end
            end
            
            for key in pairs(punishActiveAnims) do
                if not currentlyPunishing[key] then
                    punishActiveAnims[key] = nil
                    punishPending = false
                end
            end
        end
    end

    -- Handle Auto Punish via Sound Tracking
    if Config.EnableAutoPunishSound then
        local soundHit = ScanSoundsForPunish(lpChar)
        if soundHit then
            if not soundPunishPending then
                soundPunishPending = true
                DoPunish()
            end
        else
            soundPunishPending = false
        end
    end
    
    -- Normal block timing logic
    if blockPending and now >= blockFireAt then
        PressBlock()
        isBlocking = true
        blockPending = false
        blockReleaseAt = now + Config.BlockHoldTime
    end
    
    if isBlocking and now >= blockReleaseAt then
        ReleaseBlock()
        isBlocking = false
    end

    local currentlyPlaying = {}
    local chaseDetected = false
    
    -- Iterate workspace characters (Handles players & NPCs like dummies)
    local charactersFolder = workspace:FindFirstChild("Characters")
    local candidates = charactersFolder and charactersFolder:GetChildren() or workspace:GetChildren()
    
    for _, char in ipairs(candidates) do
        if char == lpChar then continue end
        
        local root = char:FindFirstChild("HumanoidRootPart")
        local hum = char:FindFirstChild("Humanoid")
        
        if root and hum and hum.Health > 0 then
            local dist = (root.Position - lpRoot.Position).Magnitude
            
            local animator = hum:FindFirstChildOfClass("Animator")
            if not animator then continue end
            
            -- Auto Block (Watch IDs)
            if Config.EnableAutoBlock and dist <= Config.DetectionDistance then
                for _, track in ipairs(animator:GetPlayingAnimationTracks()) do
                    if track.Animation and track.Animation.AnimationId then
                        local id = track.Animation.AnimationId
                        if WATCH_IDS[id] then
                            local key = char.Name .. id
                            currentlyPlaying[key] = true
                            
                            -- Trigger reaction if we haven't already for this animation play
                            if not activeAnims[key] then
                                activeAnims[key] = true
                                if not blockPending and not isBlocking then
                                    blockPending = true
                                    blockFireAt = now + Config.ReactionTime
                                end
                            end
                        end
                    end
                end
            end
            
            -- Chase Block (Chase IDs)
            if Config.EnableChaseBlock and dist <= Config.ChaseDetectionDistance then
                for _, track in ipairs(animator:GetPlayingAnimationTracks()) do
                    if track.Animation and track.Animation.AnimationId then
                        local id = track.Animation.AnimationId
                        if CHASE_IDS[id] then
                            chaseDetected = true
                        end
                    end
                end
            end
        end
    end
    
    -- Handle continuous blocking during chases
    if Config.EnableChaseBlock then
        if chaseDetected then
            if not isChasing then
                PressBlock()
                isChasing = true
            end
        else
            if isChasing then
                ReleaseBlock()
                isChasing = false
            end
        end
    end
    
    -- Cleanup anim state Tracker
    for key in pairs(activeAnims) do
        if not currentlyPlaying[key] then
            activeAnims[key] = nil
        end
    end
end)
