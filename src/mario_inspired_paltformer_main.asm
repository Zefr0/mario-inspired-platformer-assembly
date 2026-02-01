INCLUDE Irvine32.inc
INCLUDELIB winmm.lib

; Screen Dimensions
SCREEN_WIDTH                EQU 200
SCREEN_HEIGHT               EQU 50
SCREEN_BUFFER_SIZE          EQU 10000

; Game State Constants
GAME_STATE_MENU             EQU 0
GAME_STATE_PLAYING          EQU 1
GAME_STATE_PAUSED           EQU 2 
GAME_STATE_GAME_OVER        EQU 3 
GAME_STATE_EXIT             EQU 4 
GAME_STATE_LEVEL_COMPLETE   EQU 5 
GAME_STATE_INSTRUCTIONS     EQU 6
GAME_STATE_MODE_SELECT      EQU 7   
GAME_STATE_HIGHSCORES       EQU 8
GAME_STATE_GAME_COMPLETE    EQU 9 

CURRENT_LEVEL           EQU 1            
MAX_LEVELS              EQU 2            

; Bowser Constants
BOWSER_WIDTH            EQU 2
BOWSER_HEIGHT           EQU 2
TILE_TYPE_BOWSER        EQU 11
TILE_BOWSER_CHAR        EQU 'B'
COLOR_BOWSER            EQU FOREGROUND_GREEN OR FOREGROUND_INTENSITY OR BACKGROUND_GREEN

; Lava Constants
TILE_TYPE_LAVA          EQU 12
TILE_LAVA_CHAR          EQU '~'
COLOR_LAVA              EQU FOREGROUND_RED OR FOREGROUND_INTENSITY OR BACKGROUND_RED

; Input Constants
VK_1        EQU 031h
VK_2        EQU 032h
VK_3        EQU 033h
VK_P        EQU 050h
VK_ESC      EQU 01Bh
VK_SHIFT    EQU 010h       
CHEAT_DURATION      EQU 300        ; 5 seconds (60 frames * 5)
COLOR_CHEAT_BG      EQU BACKGROUND_RED OR BACKGROUND_BLUE OR BACKGROUND_INTENSITY

; Cloud Constants
COLOR_CLOUD         EQU FOREGROUND_RED OR FOREGROUND_GREEN OR FOREGROUND_BLUE OR FOREGROUND_INTENSITY OR BACKGROUND_RED OR BACKGROUND_GREEN OR BACKGROUND_BLUE OR BACKGROUND_INTENSITY
TILE_TYPE_CLOUD     EQU 10
TILE_CLOUD_CHAR     EQU '{'

FLAG_BONUS_POINTS   EQU 1000
TIME_MULTIPLIER     EQU 50

; Sound Constants
SND_SYNC            EQU 0000h  
SND_ASYNC           EQU 0001h  
SND_NODEFAULT       EQU 0002h  
SND_LOOP            EQU 0008h  
SND_FILENAME        EQU 00020000h 

COLOR_CASTLE_GROUND     EQU FOREGROUND_RED OR FOREGROUND_GREEN OR FOREGROUND_BLUE OR BACKGROUND_RED OR BACKGROUND_GREEN OR BACKGROUND_BLUE
COLOR_CASTLE_BG         EQU 0  

PlaySoundA PROTO STDCALL :PTR BYTE, :DWORD, :DWORD
mciSendStringA PROTO STDCALL :PTR BYTE, :PTR BYTE, :DWORD, :DWORD
mciGetErrorStringA PROTO STDCALL :DWORD, :PTR BYTE, :DWORD  
MessageBoxA        PROTO STDCALL :DWORD, :PTR BYTE, :PTR BYTE, :DWORD 

COLOR_MENU_TEXT             EQU FOREGROUND_RED OR FOREGROUND_GREEN OR FOREGROUND_BLUE OR FOREGROUND_INTENSITY OR COLOR_SKY_BG

; Tile Type Constants
TILE_TYPE_EMPTY             EQU 0
TILE_TYPE_GROUND            EQU 1
TILE_TYPE_BRICK             EQU 2
TILE_TYPE_QUESTION          EQU 3
TILE_TYPE_PIPE_TOP          EQU 4
TILE_TYPE_PIPE_BODY         EQU 5
TILE_TYPE_COIN              EQU 6
TILE_TYPE_GOOMBA            EQU 7
TILE_TYPE_FLAGPOLE          EQU 8
TILE_TYPE_MAGNET            EQU 9
TILE_MAGNET                 EQU 'P'  
COLOR_MAGNET                EQU FOREGROUND_RED OR FOREGROUND_BLUE OR FOREGROUND_INTENSITY OR COLOR_SKY_BG
MAGNET_DURATION             EQU 300  
MAGNET_RANGE                EQU 5    

; Goomba Constants
MAX_GOOMBAS                 EQU 10
GOOMBA_WALK_SPEED           EQU 1
GOOMBA_WIDTH                EQU 1
GOOMBA_HEIGHT               EQU 1
GOOMBA_ACTIVE               EQU 1
GOOMBA_INACTIVE             EQU 0
TILE_GOOMBA                 EQU 'G'
TILE_FLAGPOLE               EQU 'F'

GetAsyncKeyState PROTO, vKey:DWORD

VK_LEFT     EQU 025h
VK_UP       EQU 026h
VK_RIGHT    EQU 027h
VK_SPACE    EQU 020h
VK_A        EQU 041h
VK_D        EQU 044h
VK_W        EQU 057h

; ASCII Tile Characters
TILE_EMPTY                  EQU ' '
TILE_GROUND                 EQU '#'
TILE_BRICK                  EQU '='
TILE_QUESTION               EQU '?'
TILE_PIPE_TOP               EQU '['
TILE_PIPE_BODY              EQU '|'
TILE_COIN                   EQU 'o'
TILE_FLAGPOLE_CHAR          EQU 0B3h  
TILE_KNOB_CHAR              EQU 'O'

; Color Constants
FOREGROUND_BLUE             EQU 0001h
FOREGROUND_GREEN            EQU 0002h
FOREGROUND_RED              EQU 0004h
FOREGROUND_INTENSITY        EQU 0008h
BACKGROUND_BLUE             EQU 0010h
BACKGROUND_GREEN            EQU 0020h
BACKGROUND_RED              EQU 0040h
BACKGROUND_INTENSITY        EQU 0080h

COLOR_WHITE_ON_BLACK        EQU FOREGROUND_RED OR FOREGROUND_GREEN OR FOREGROUND_BLUE
COLOR_RED_ON_BLACK          EQU FOREGROUND_RED OR FOREGROUND_INTENSITY
COLOR_YELLOW_ON_BLACK       EQU FOREGROUND_RED OR FOREGROUND_GREEN OR FOREGROUND_INTENSITY
COLOR_GREEN_GROUND          EQU FOREGROUND_GREEN OR FOREGROUND_INTENSITY OR BACKGROUND_GREEN
COLOR_BRICK                 EQU BACKGROUND_RED OR BACKGROUND_GREEN OR FOREGROUND_BLACK
COLOR_SKY_BG                EQU BACKGROUND_BLUE OR BACKGROUND_INTENSITY
COLOR_QUESTION_BLOCK        EQU BACKGROUND_RED OR BACKGROUND_GREEN OR BACKGROUND_INTENSITY OR FOREGROUND_BLACK
FOREGROUND_BLACK            EQU 0h 
COLOR_MARIO                 EQU FOREGROUND_GREEN OR FOREGROUND_INTENSITY OR COLOR_SKY_BG
COLOR_COIN_SKY              EQU FOREGROUND_RED OR FOREGROUND_GREEN OR FOREGROUND_INTENSITY OR COLOR_SKY_BG
COLOR_PIPE                  EQU BACKGROUND_GREEN OR FOREGROUND_BLACK
COLOR_GOOMBA                EQU BACKGROUND_RED OR FOREGROUND_INTENSITY OR COLOR_SKY_BG
COLOR_FLAGPOLE              EQU BACKGROUND_GREEN OR FOREGROUND_GREEN OR FOREGROUND_INTENSITY 
COLOR_INSTRUCTION_TEXT      EQU FOREGROUND_RED OR FOREGROUND_GREEN OR FOREGROUND_BLUE OR FOREGROUND_INTENSITY

; Bowser Movement
BOWSER_WALK_SPEED       EQU 1
BOWSER_PATROL_RANGE     EQU 8       

; Fireball Constants
MAX_FIREBALLS           EQU 5
FIREBALL_SPEED          EQU 2
FIREBALL_WIDTH          EQU 1
FIREBALL_HEIGHT         EQU 1
TILE_TYPE_FIREBALL      EQU 13
TILE_FIREBALL_CHAR      EQU '*'
COLOR_FIREBALL          EQU FOREGROUND_RED OR FOREGROUND_INTENSITY OR BACKGROUND_RED OR BACKGROUND_INTENSITY
COLOR_TITLE_GOLD        EQU FOREGROUND_RED OR FOREGROUND_INTENSITY OR BACKGROUND_RED OR BACKGROUND_GREEN OR BACKGROUND_INTENSITY

MARIO_SMALL                 EQU 'M'

   

; Physics Constants
GRAVITY                     EQU 1
MAX_FALL_SPEED              EQU 10
JUMP_INITIAL_VEL            EQU -7
WALK_SPEED                  EQU 1
JUMP_FRAMES                 EQU 12
MARIO_START_X               EQU 5
MARIO_START_Y               EQU 48
MARIO_WIDTH                 EQU 1
MARIO_HEIGHT                EQU 1
GROUND_LEVEL                EQU 20 

.data
    
    gameState            DWORD GAME_STATE_MENU

    menuTitle1  BYTE "SUPER MARIO BROS", 0
    menuOpt1    BYTE "1. Start Game", 0
    menuOpt2    BYTE "2. High Scores", 0
    menuOpt3    BYTE "3. Exit", 0
    menuRoll    BYTE "24I-0809", 0

    modeTitle       BYTE "SELECT MODE", 0
    modeOpt1        BYTE "1. New Game", 0
    modeOpt2        BYTE "2. Continue", 0
    modeMsg         BYTE "(Save created when exiting to menu)", 0
    
    ; File Handling
    saveFilename    BYTE "savedata.txt", 0
    fileHandle      DWORD ?
    INVALID_HANDLE  DWORD -1

    currentLevel        DWORD 1             
    bowserX             DWORD 0             
    bowserY             DWORD 0

    soundMenu       BYTE "menu.wav", 0
    soundLevel      BYTE "level1.wav", 0
    soundGameOver   BYTE "gameover.wav", 0
    soundWin        BYTE "win.wav", 0
    soundJump       BYTE "jump.wav", 0
    soundStomp      BYTE "stomp.wav", 0  
    soundNote1      BYTE "do.wav", 0
    coinSound       BYTE "coin.wav", 0

    mciCloseAll     BYTE "close all", 0
    mciOpenMenu     BYTE 'open "C:\Users\DELL\Desktop\work\uni\coal\proj\project v2\project final\Debug\menu.mp3" alias bgm type mpegvideo', 0
    mciOpenLevel    BYTE 'open "C:\Users\DELL\Desktop\work\uni\coal\proj\project v2\project final\Debug\level1.mp3" alias bgm type mpegvideo', 0
    mciOpenJump     BYTE 'open "C:\Users\DELL\Desktop\work\uni\coal\proj\project v2\project final\Debug\jump.wav" alias sfx type waveaudio', 0
    mciOpenStomp    BYTE 'open "C:\Users\DELL\Desktop\work\uni\coal\proj\project v2\project final\Debug\stomp.wav" alias sfx type waveaudio', 0
    mciOpenCoin     BYTE 'open "C:\Users\DELL\Desktop\work\uni\coal\proj\project v2\project final\Debug\coin.wav" alias sfx type waveaudio', 0
    mciOpenGameOver BYTE 'open "C:\Users\DELL\Desktop\work\uni\coal\proj\project v2\project final\Debug\gameover.wav" alias sfx type waveaudio', 0
    mciOpenWin      BYTE 'open "C:\Users\DELL\Desktop\work\uni\coal\proj\project v2\project final\Debug\win.wav" alias sfx type waveaudio', 0
    mciOpenPause    BYTE 'open "C:\Users\DELL\Desktop\work\uni\coal\proj\project v2\project final\Debug\pause.wav" alias sfx type waveaudio', 0
    mciOpenTimeStop BYTE 'open "C:\Users\DELL\Desktop\work\uni\coal\proj\project v2\project final\Debug\timestop.mp3" alias timeStopSfx type mpegvideo', 0
    mciPlayTimeStop BYTE "play timeStopSfx from 0", 0
    mciOpenNote1 BYTE 'open "C:\Users\DELL\Desktop\work\uni\coal\proj\project v2\project final\Debug\do.wav" alias note1 type waveaudio', 0
    mciPlayNote1 BYTE "play note1 from 0", 0
    mciOpenBoss BYTE 'open "C:\Users\DELL\Desktop\work\uni\coal\proj\project v2\project final\Debug\boss.mp3" alias bossBgm type mpegvideo', 0

    mciPlayBoss BYTE "play bossBgm repeat", 0
    mciStopBoss BYTE "stop bossBgm", 0
    mciCloseBoss BYTE "close bossBgm", 0

    mciOpenDeath BYTE 'open "C:\Users\DELL\Desktop\work\uni\coal\proj\project v2\project final\Debug\death.wav" alias deathSfx type waveaudio', 0
    mciPlayDeath BYTE "play deathSfx from 0 wait", 0 
    mciOpenNote2 BYTE 'open "C:\Users\DELL\Desktop\work\uni\coal\proj\project v2\project final\Debug\re.wav" alias note2 type waveaudio', 0
    mciPlayNote2 BYTE "play note2 from 0", 0
    mciOpenNote3 BYTE 'open "C:\Users\DELL\Desktop\work\uni\coal\proj\project v2\project final\Debug\mi.wav" alias note3 type waveaudio', 0
    mciPlayNote3 BYTE "play note3 from 0", 0
    mciOpenNote4 BYTE 'open "C:\Users\DELL\Desktop\work\uni\coal\proj\project v2\project final\Debug\fa.wav" alias note4 type waveaudio', 0
    mciPlayNote4 BYTE "play note4 from 0", 0
    mciOpenNote5 BYTE 'open "C:\Users\DELL\Desktop\work\uni\coal\proj\project v2\project final\Debug\so.wav" alias note5 type waveaudio', 0
    mciPlayNote5 BYTE "play note5 from 0", 0

    coinNoteTracker DWORD 0

    strFinalScore       BYTE "YOUR SCORE: ", 0

    mciPlayOnce     BYTE "play sfx", 0
    mciCloseSFX     BYTE "close sfx", 0
    mciPlayRepeat   BYTE "play bgm repeat", 0
    mciStop         BYTE "stop bgm", 0
    mciCloseBGM     BYTE "close bgm", 0

    mciReturnBuffer BYTE 128 DUP(0)

    timeStopActive      BYTE 0        ; 0 = Normal, 1 = Frozen
    timeStopTimer       DWORD 0       ; Duration counter

    titleLine1 BYTE "  ____  _   _ ____  _____ ____  __  __    _    ____  ___ ___   ____  ____   ___  ____  ", 0
    titleLine2 BYTE " / ___|| | | |  _ \| ____|  _ \|  \/  |  / \  |  _ \|_ _/ _ \ | __ )|  _ \ / _ \/ ___| ", 0
    titleLine3 BYTE " \___ \| | | | |_) |  _| | |_) | |\/| | / _ \ | |_) || | | | ||  _ \| |_) | | | \___ \ ", 0
    titleLine4 BYTE "  ___) | |_| |  __/| |___|  _ <| |  | |/ ___ \|  _ < | | |_| || |_) |  _ <| |_| |___) |", 0
    titleLine5 BYTE " |____/ \___/|_|   |_____|_| \_\_|  |_/_/   \_\_| \_\___\___/ |____/|_| \_\\___/|____/ ", 0

    instrTitle      BYTE "HOW TO PLAY", 0
    instrLine1      BYTE "CONTROLS:", 0
    instrLine2      BYTE "  MOVE:   A / D  or  Left / Right Arrows", 0
    instrLine3      BYTE "  JUMP:   W / SPACE  or  Up Arrow", 0
    instrLine4      BYTE "  PAUSE:  P  or  ESC", 0
    instrObj        BYTE "OBJECTIVE: Collect Coins, Crush Goombas, Reach the Flag!", 0
    instrPrompt     BYTE "Press SPACE to Begin...", 0

    pauseTitle  BYTE "GAME PAUSED", 0
    pauseOpt1   BYTE "1. Resume", 0
    pauseOpt2   BYTE "2. Exit to Menu", 0

    lastTick            DWORD 0      
    timerAccumulator    DWORD 0      

    magnetActive        BYTE 0       
    magnetTimer         DWORD 0      

    ; High Score System
    highscoreFilename   BYTE "highscore.txt", 0
    highscoreBuffer     DWORD 5 DUP(0)        
    tempScore           DWORD ?                

    hsTitle         BYTE "HIGH SCORES", 0
    hsPrompt        BYTE "Press SPACE to return to menu", 0

    hsArt1          BYTE " _   _ _        _       ____                         ", 0
    hsArt2          BYTE "| | | (_) __ _| |__   / ___|  ___ ___  _ __ ___  ___ ", 0
    hsArt3          BYTE "| |_| | |/ _` | '_ \  \___ \ / __/ _ \| '__/ _ \/ __|", 0
    hsArt4          BYTE "|  _  | | (_| | | | |  ___) | (_| (_) | | |  __/\__ \", 0
    hsArt5          BYTE "|_| |_|_|\__, |_| |_| |____/ \___\___/|_|  \___||___/", 0
    hsArt6          BYTE "         |___/                                       ", 0

    hsNum1          BYTE "1. ", 0
    hsNum2          BYTE "2. ", 0
    hsNum3          BYTE "3. ", 0
    hsNum4          BYTE "4. ", 0
    hsNum5          BYTE "5. ", 0

    goTitle     BYTE "GAME OVER", 0
    goMsg       BYTE "Press SPACE to Return to Menu", 0
    
    goArt1      BYTE "  ____    _    __  __ _____    _____     _______ ____  _ _ ", 0
    goArt2      BYTE " / ___|  / \  |  \/  | ____|  / _ \ \   / / ____|  _ \| | |", 0
    goArt3      BYTE "| |  _  / _ \ | |\/| |  _|   | | | \ \ / /|  _| | |_) | | |", 0
    goArt4      BYTE "| |_| |/ ___ \| |  | | |___  | |_| |\ V / | |___|  _ <|_|_|", 0
    goArt5      BYTE " \____/_/   \_\_|  |_|_____|  \___/  \_/  |_____|_| \_(_|_)", 0

    winTitle    BYTE "LEVEL COMPLETE", 0
    winMsg      BYTE "Press SPACE to Continue", 0
    
    winArt1     BYTE " _     _______     _______ _                         ", 0
    winArt2     BYTE "| |   | ____\ \   / / ____| |                        ", 0
    winArt3     BYTE "| |   |  _|  \ \ / /|  _| | |                        ", 0
    winArt4     BYTE "| |___| |___  \ V / | |___| |___                     ", 0
    winArt5     BYTE "|_____|_____|_ \_/ _|_____|_____|___ _____ _____ _ _ ", 0
    winArt6     BYTE " / ___/ _ \|  \/  |  _ \| |   | ____|_   _| ____| | |", 0
    winArt7     BYTE "| |  | | | | |\/| | |_) | |   |  _|   | | |  _| | | |", 0
    winArt8     BYTE "| |__| |_| | |  | |  __/| |___| |___  | | | |___|_|_|", 0
    winArt9     BYTE " \____\___/|_|  |_|_|   |_____|_____| |_| |_____(_|_)", 0



     gcTitle     BYTE "CONGRATULATIONS", 0
    gcMsg       BYTE "Press SPACE to Return to Menu", 0
    
    gcArt1      BYTE "  ____    _    __  __ _____                            ", 0
    gcArt2      BYTE " / ___|  / \  |  \/  | ____|                           ", 0
    gcArt3      BYTE "| |  _  / _ \ | |\/| |  _|                             ", 0
    gcArt4      BYTE "| |_| |/ ___ \| |  | | |___                            ", 0
    gcArt5      BYTE " \____/_/_  \_\_|_ |_|_____|   _____ _____ _____ _ _ _ ", 0
    gcArt6      BYTE " / ___/ _ \|  \/  |  _ \| |   | ____|_   _| ____| | | |", 0
    gcArt7      BYTE "| |  | | | | |\/| | |_) | |   |  _|   | | |  _| | | | |", 0
    gcArt8      BYTE "| |__| |_| | |  | |  __/| |___| |___  | | | |___|_|_|_|", 0
    gcArt9      BYTE " \____\___/|_|  |_|_|   |_____|_____| |_| |_____(_|_|_)", 0

    marioX              DWORD MARIO_START_X
    marioY              DWORD MARIO_START_Y
    marioVelX           SDWORD 0
    marioVelY           SDWORD 0
    frameCounter DWORD 0

    ; Bowser AI Data
    bowserVelX              SDWORD 1            
    bowserPatrolLeft        DWORD 0             
    bowserPatrolRight       DWORD 0             
    bowserFireballTimer     DWORD 0             
    FIREBALL_COOLDOWN       EQU 180             

    fireballArray           BYTE (MAX_FIREBALLS * 9) DUP(0)
    fireballCount           DWORD 0
    lastUsedColor DWORD 0FFFFFFFFh
    
    marioLeft           BYTE 0
    marioRight          BYTE 0
    marioJump           BYTE 0
    marioOnGround       BYTE 0
    
    screenBuffer        BYTE SCREEN_BUFFER_SIZE DUP(?)
    tempRowBuffer       BYTE 201 DUP(0)
    
    level1Map           BYTE SCREEN_BUFFER_SIZE DUP(0)
    goombaArray LABEL BYTE
    BYTE (MAX_GOOMBAS * 10) DUP(0)

    goombaCount DWORD 0
    hudText             BYTE "MARIO", 0
    lastFrameBuffer BYTE SCREEN_BUFFER_SIZE DUP(0FFh)
    currentConsoleColor DWORD 0FFFFFFFFh

    consoleHandle DWORD 0
    cursorInfoStruct LABEL BYTE
        dwSize      DWORD 100 
        bVisible    DWORD 0   
    STD_OUTPUT_HANDLE EQU -11 

    strScore    BYTE "SCORE: ", 0
    strCoins    BYTE "COINS: ", 0
    strWorld    BYTE "WORLD: ", 0
    strTime     BYTE "TIME: ", 0
    strLives    BYTE "LIVES: ", 0

    valScore    DWORD 0
    valCoins    DWORD 0
    valWorld    DWORD 1
    valTime     DWORD 400
    valLives    DWORD 3

.code

main PROC
    call InitializeConsole
    call InitializeEngine
    call InitializeRendering
    call LoadSequenceSounds
    call InitializeLevels
    call InitializePhysics
    call InitializePhysics
    call InitializeGoombas
    call PlayMenuMusic
    
    GameLoop:
    ; State Machine Logic
    mov eax, gameState
    cmp eax, GAME_STATE_MENU
    je StateMenu
    cmp eax, GAME_STATE_MODE_SELECT           
    je StateModeSelect
    cmp eax, GAME_STATE_HIGHSCORES        
    je StateHighScores
    cmp eax, GAME_STATE_INSTRUCTIONS   
    je StateInstructions
    cmp eax, GAME_STATE_PLAYING
    je StatePlaying
    cmp eax, GAME_STATE_PAUSED
    je StatePaused
    cmp eax, GAME_STATE_GAME_OVER
    je StateGameOver
    cmp eax, GAME_STATE_LEVEL_COMPLETE
    je StateLevelComplete
    cmp eax, GAME_STATE_GAME_COMPLETE
    je StateGameComplete
    cmp eax, GAME_STATE_EXIT
    je QuitGame
    jmp StateMenu 

    ; Menu Logic
    StateMenu:
    call ProcessMenuInput
    call RenderMainMenu
    jmp LoopBottom

    StateInstructions:
    call ProcessInstructionsInput
    call RenderInstructions
    jmp LoopBottom

    ; Game Logic
    StatePlaying:
    call ProcessInput
    call UpdateGame
    call UpdatePhysics
    call RenderGame
    jmp LoopBottom

    ; Pause Logic
    StatePaused:
    call ProcessPauseInput
    call RenderPauseMenu
    jmp LoopBottom

    StateGameOver:
        call ProcessGameOverInput
        call RenderGameOver
        jmp LoopBottom
    StateLevelComplete:
        call ProcessLevelCompleteInput
        call RenderLevelComplete
        jmp LoopBottom

    StateGameComplete:
        call ProcessGameCompleteInput
        call RenderGameComplete
        jmp LoopBottom
    StateModeSelect:
    call ProcessModeSelectInput
    call RenderModeSelect
    jmp LoopBottom

    StateHighScores:                     
    call ProcessHighScoreInput
    call RenderHighScores
    jmp LoopBottom

    LoopBottom:
        mov eax, 16
        call Delay ; Target ~60 FPS
        jmp GameLoop
    
    QuitGame:
    exit
main ENDP

InitializeConsole PROC
    call Clrscr
    INVOKE GetStdHandle, STD_OUTPUT_HANDLE
    mov consoleHandle, eax
    INVOKE SetConsoleCursorInfo, consoleHandle, ADDR cursorInfoStruct
    ret
InitializeConsole ENDP

SetConsoleColor PROC
    cmp eax, lastUsedColor
    je SkipColorChange
    mov lastUsedColor, eax
    pushad
    mov ecx, eax 
    INVOKE SetConsoleTextAttribute, consoleHandle, cx      
    popad
    SkipColorChange:
    ret
SetConsoleColor ENDP

ProcessMenuInput PROC
    INVOKE GetAsyncKeyState, VK_1
    test eax, 8000h
    jnz SelectStart
    INVOKE GetAsyncKeyState, VK_2
    test eax, 8000h
    jnz SelectHighScores 

    INVOKE GetAsyncKeyState, VK_3
    test eax, 8000h
    jnz SelectExit
    ret

    SelectStart:
    mov gameState, GAME_STATE_MODE_SELECT
    
    ; Force Redraw
    mov edi, OFFSET lastFrameBuffer
    mov ecx, SCREEN_BUFFER_SIZE
    mov al, 0FFh
    rep stosb
    ret

    SelectHighScores:                        
    mov gameState, GAME_STATE_HIGHSCORES
    call LoadHighScores                  
    
    mov edi, OFFSET lastFrameBuffer
    mov ecx, SCREEN_BUFFER_SIZE
    mov al, 0FFh
    rep stosb
    
    mov eax, 300                         
    call Delay
    ret

    SelectExit:
    mov gameState, GAME_STATE_EXIT
    ret
ProcessMenuInput ENDP

ProcessInstructionsInput PROC
    INVOKE GetAsyncKeyState, VK_SPACE
    test eax, 8000h
    jnz StartActualGame
    ret

    StartActualGame:
    mov gameState, GAME_STATE_PLAYING
    call PlayLevelMusic
    mov edi, OFFSET lastFrameBuffer
    mov ecx, SCREEN_BUFFER_SIZE
    mov al, 0FFh
    rep stosb
    mov eax, 300
    call Delay
    ret
ProcessInstructionsInput ENDP

RenderInstructions PROC
    call ClearScreenBuffer
    mov ebx, 10             ; Row
    mov edx, 95             ; Col
    mov esi, OFFSET instrTitle
    call WriteStringDescriptionToBuffer
    mov ebx, 14
    mov edx, 80
    mov esi, OFFSET instrLine1
    call WriteStringDescriptionToBuffer
    mov ebx, 16
    mov edx, 80
    mov esi, OFFSET instrLine2
    call WriteStringDescriptionToBuffer
    mov ebx, 18
    mov edx, 80
    mov esi, OFFSET instrLine3
    call WriteStringDescriptionToBuffer
    mov ebx, 20
    mov edx, 80
    mov esi, OFFSET instrLine4
    call WriteStringDescriptionToBuffer
    mov ebx, 24
    mov edx, 70             
    mov esi, OFFSET instrObj
    call WriteStringDescriptionToBuffer
    mov ebx, 30
    mov edx, 90
    mov esi, OFFSET instrPrompt
    call WriteStringDescriptionToBuffer
    call FlushScreenBuffer
    ret
RenderInstructions ENDP

RenderMainMenu PROC
    call ClearScreenBuffer
    call RenderLevel
    mov ebx, 5      ; Row 5
    mov edx, 56     ; Col 56
    mov esi, OFFSET titleLine1
    call WriteStringDescriptionToBuffer
    mov ebx, 6
    mov edx, 56
    mov esi, OFFSET titleLine2
    call WriteStringDescriptionToBuffer
    mov ebx, 7
    mov edx, 56
    mov esi, OFFSET titleLine3
    call WriteStringDescriptionToBuffer
    mov ebx, 8
    mov edx, 56
    mov esi, OFFSET titleLine4
    call WriteStringDescriptionToBuffer
    mov ebx, 9
    mov edx, 56
    mov esi, OFFSET titleLine5
    call WriteStringDescriptionToBuffer
    mov ebx, 20
    mov edx, 90
    mov esi, OFFSET menuOpt1
    call WriteStringDescriptionToBuffer
    mov ebx, 22
    mov edx, 90
    mov esi, OFFSET menuOpt2
    call WriteStringDescriptionToBuffer
    mov ebx, 24
    mov edx, 90
    mov esi, OFFSET menuOpt3
    call WriteStringDescriptionToBuffer
    mov ebx, 28
    mov edx, 90
    mov esi, OFFSET menuRoll
    call WriteStringDescriptionToBuffer
    call FlushScreenBuffer
    ret
RenderMainMenu ENDP

WriteStringDescriptionToBuffer PROC
    push eax
    push ecx
    push edi
    
    mov eax, ebx        ; Row
    imul eax, SCREEN_WIDTH
    add eax, edx        ; + Col
    
    mov edi, OFFSET screenBuffer
    add edi, eax        ; EDI = Buffer location

    WriteLoop:
    mov al, [esi]       
    cmp al, 0           
    je DoneWriting
    mov [edi], al       
    inc esi
    inc edi
    jmp WriteLoop

    DoneWriting:
    pop edi
    pop ecx
    pop eax
    ret
WriteStringDescriptionToBuffer ENDP

InitializeEngine PROC
    ret
InitializeEngine ENDP

InitializePhysics PROC
    mov marioVelY, 0
    mov marioVelX, 0
    mov BYTE PTR marioOnGround, 0
    
    ; Check Spawn collision
    mov eax, marioX
    mov ebx, marioY
    mov ecx, MARIO_WIDTH
    mov edx, MARIO_HEIGHT
    call CheckBoxCollision
    
    test eax, eax
    jz InitPhysicsDone
    
    FindFreeSpace:
        dec marioY
        mov eax, marioX
        mov ebx, marioY
        mov ecx, MARIO_WIDTH
        mov edx, MARIO_HEIGHT
        call CheckBoxCollision
        test eax, eax
        jnz FindFreeSpace
    
    InitPhysicsDone:
    ret
InitializePhysics ENDP

InitializeRendering PROC
    call ClearScreenBuffer
    ret
InitializeRendering ENDP

RenderTopHUD PROC
    pushad
    mov eax, COLOR_WHITE_ON_BLACK 
    call SetConsoleColor
    mov lastUsedColor, eax

    ; Score
    mov dh, 0            ; Row 0
    mov dl, 2            ; Column 2
    call Gotoxy
    mov edx, OFFSET strScore
    call WriteString
    mov eax, valScore
    call WriteDec

    ; Coins
    mov dh, 0
    mov dl, 25           
    call Gotoxy
    mov edx, OFFSET strCoins
    call WriteString
    mov eax, valCoins
    call WriteDec

    ; World
    mov dh, 0
    mov dl, 45           
    call Gotoxy
    mov edx, OFFSET strWorld
    call WriteString
    mov eax, valWorld
    call WriteDec

    ; Time
    mov dh, 0
    mov dl, 65           
    call Gotoxy
    mov edx, OFFSET strTime
    call WriteString
    mov eax, valTime
    call WriteDec

    ; Lives
    mov dh, 0
    mov dl, 85           
    call Gotoxy
    mov edx, OFFSET strLives
    call WriteString
    mov eax, valLives
    call WriteDec

    popad
    ret
RenderTopHUD ENDP

LoadSequenceSounds PROC
    INVOKE mciSendStringA, OFFSET mciOpenNote1, NULL, 0, NULL
    INVOKE mciSendStringA, OFFSET mciOpenNote2, NULL, 0, NULL
    INVOKE mciSendStringA, OFFSET mciOpenNote3, NULL, 0, NULL
    INVOKE mciSendStringA, OFFSET mciOpenNote4, NULL, 0, NULL
    INVOKE mciSendStringA, OFFSET mciOpenNote5, NULL, 0, NULL
    INVOKE mciSendStringA, OFFSET mciOpenDeath, NULL, 0, NULL
    INVOKE mciSendStringA, OFFSET mciOpenTimeStop, NULL, 0, NULL
    INVOKE mciSendStringA, OFFSET mciOpenBoss, NULL, 0, NULL
    ret
LoadSequenceSounds ENDP

InitializeLevels PROC
    ; Clear Map
    mov edi, OFFSET level1Map
    mov ecx, SCREEN_BUFFER_SIZE
    mov al, TILE_TYPE_EMPTY
    rep stosb
    
    ; Draw Ground (Row 49)
    mov edi, OFFSET level1Map
    mov eax, 49             
    mov ebx, SCREEN_WIDTH
    mul ebx
    add edi, eax             
    mov ecx, SCREEN_WIDTH    
    mov al, TILE_TYPE_GROUND
    rep stosb

    ; Cloud 1 
    mov edi, OFFSET level1Map
    mov eax, 10             
    imul eax, SCREEN_WIDTH
    add eax, 10             
    mov BYTE PTR [edi + eax], TILE_TYPE_CLOUD
    mov BYTE PTR [edi + eax + 1], TILE_TYPE_CLOUD
    mov BYTE PTR [edi + eax + 2], TILE_TYPE_CLOUD
    add eax, SCREEN_WIDTH    
    mov BYTE PTR [edi + eax - 1], TILE_TYPE_CLOUD
    mov BYTE PTR [edi + eax], TILE_TYPE_CLOUD
    mov BYTE PTR [edi + eax + 1], TILE_TYPE_CLOUD
    mov BYTE PTR [edi + eax + 2], TILE_TYPE_CLOUD
    mov BYTE PTR [edi + eax + 3], TILE_TYPE_CLOUD

    ; Cloud 2
    mov edi, OFFSET level1Map
    mov eax, 15             
    imul eax, SCREEN_WIDTH
    add eax, 80             
    mov BYTE PTR [edi + eax], TILE_TYPE_CLOUD
    mov BYTE PTR [edi + eax + 1], TILE_TYPE_CLOUD
    mov BYTE PTR [edi + eax + 2], TILE_TYPE_CLOUD
    add eax, SCREEN_WIDTH
    mov BYTE PTR [edi + eax - 1], TILE_TYPE_CLOUD
    mov BYTE PTR [edi + eax], TILE_TYPE_CLOUD
    mov BYTE PTR [edi + eax + 1], TILE_TYPE_CLOUD
    mov BYTE PTR [edi + eax + 2], TILE_TYPE_CLOUD
    mov BYTE PTR [edi + eax + 3], TILE_TYPE_CLOUD

    ; Cloud 3
    mov edi, OFFSET level1Map
    mov eax, 10              
    imul eax, SCREEN_WIDTH
    add eax, 150             
    mov BYTE PTR [edi + eax], TILE_TYPE_CLOUD
    mov BYTE PTR [edi + eax + 1], TILE_TYPE_CLOUD
    mov BYTE PTR [edi + eax + 2], TILE_TYPE_CLOUD
    add eax, SCREEN_WIDTH
    mov BYTE PTR [edi + eax - 1], TILE_TYPE_CLOUD
    mov BYTE PTR [edi + eax], TILE_TYPE_CLOUD
    mov BYTE PTR [edi + eax + 1], TILE_TYPE_CLOUD
    mov BYTE PTR [edi + eax + 2], TILE_TYPE_CLOUD
    mov BYTE PTR [edi + eax + 3], TILE_TYPE_CLOUD

    ; Pipe 1 (X=25)
    mov edi, OFFSET level1Map
    mov eax, 48
    imul eax, SCREEN_WIDTH
    add eax, 25             
    mov BYTE PTR [edi + eax], TILE_TYPE_PIPE_BODY
    mov BYTE PTR [edi + eax + 1], TILE_TYPE_PIPE_BODY
    mov edi, OFFSET level1Map
    mov eax, 47
    imul eax, SCREEN_WIDTH
    add eax, 25
    mov BYTE PTR [edi + eax], TILE_TYPE_PIPE_TOP
    mov BYTE PTR [edi + eax + 1], TILE_TYPE_PIPE_TOP

    ; Platform 1 (X=40, Y=35)
    mov edi, OFFSET level1Map
    mov eax, 35             
    imul eax, SCREEN_WIDTH
    add eax, 40             
    add edi, eax            
    mov ecx, 12
    mov al, TILE_TYPE_BRICK
    rep stosb
    sub edi, 12             
    mov BYTE PTR [edi + 5], TILE_TYPE_QUESTION

    ; Pipe 2 (X=80)
    mov ecx, 2              
    mov ebx, 48             
    Pipe2Loop:
    mov edi, OFFSET level1Map
    mov eax, ebx
    imul eax, SCREEN_WIDTH
    add eax, 80             
    mov BYTE PTR [edi + eax], TILE_TYPE_PIPE_BODY
    mov BYTE PTR [edi + eax + 1], TILE_TYPE_PIPE_BODY
    dec ebx
    loop Pipe2Loop
    mov edi, OFFSET level1Map
    mov eax, 46
    imul eax, SCREEN_WIDTH
    add eax, 80
    mov BYTE PTR [edi + eax], TILE_TYPE_PIPE_TOP
    mov BYTE PTR [edi + eax + 1], TILE_TYPE_PIPE_TOP

    ; Platform 2 (X=100, Y=25)
    mov edi, OFFSET level1Map
    mov eax, 25             
    imul eax, SCREEN_WIDTH
    add eax, 100            
    add edi, eax
    mov ecx, 10
    mov al, TILE_TYPE_BRICK
    rep stosb
    sub edi, 10
    mov BYTE PTR [edi + 4], TILE_TYPE_QUESTION

    ; Mountain (X=150)
    mov ebx, 0              
    StairLoop:
    mov edi, OFFSET level1Map
    mov eax, 48
    sub eax, ebx
    imul eax, SCREEN_WIDTH
    add eax, 150
    add eax, ebx
    add edi, eax            
    mov ecx, 5
    sub ecx, ebx
    mov al, TILE_TYPE_GROUND 
    rep stosb
    inc ebx
    cmp ebx, 5
    jl StairLoop

    ; Coins
    mov edi, OFFSET level1Map
    mov eax, 42
    imul eax, SCREEN_WIDTH
    add eax, 45
    mov BYTE PTR [edi + eax], TILE_TYPE_COIN
    mov eax, 43
    imul eax, SCREEN_WIDTH
    add eax, 154
    mov BYTE PTR [edi + eax], TILE_TYPE_COIN

    ; Magnet
    mov edi, OFFSET level1Map
    mov eax, 30                     
    imul eax, SCREEN_WIDTH
    add eax, 46                     
    mov BYTE PTR [edi + eax], TILE_TYPE_MAGNET

    ; Flagpole (X=190)
    mov ecx, 8              
    mov ebx, 48             
    FlagLoop:
    mov edi, OFFSET level1Map
    mov eax, ebx
    imul eax, SCREEN_WIDTH
    add eax, 190            
    mov BYTE PTR [edi + eax], TILE_TYPE_FLAGPOLE 
    dec ebx
    loop FlagLoop
    mov edi, OFFSET level1Map
    mov eax, 40
    imul eax, SCREEN_WIDTH
    add eax, 190
    mov BYTE PTR [edi + eax], TILE_TYPE_FLAGPOLE 
    ret
InitializeLevels ENDP

InitializeGoombas PROC
    mov goombaCount, 0
    
    ; Goomba 1
    mov edi, OFFSET goombaArray
    mov DWORD PTR [edi], 30          
    mov DWORD PTR [edi+4], 48        
    mov BYTE PTR [edi+8], 1          
    mov BYTE PTR [edi+9], GOOMBA_ACTIVE
    inc goombaCount
    
    ; Goomba 2
    add edi, 10
    mov DWORD PTR [edi], 100
    mov DWORD PTR [edi+4], 48
    mov BYTE PTR [edi+8], -1         
    mov BYTE PTR [edi+9], GOOMBA_ACTIVE
    inc goombaCount
    
    ret
InitializeGoombas ENDP

ProcessInput PROC
    INVOKE GetAsyncKeyState, VK_P
    test eax, 8000h
    jnz DoPause
    INVOKE GetAsyncKeyState, VK_ESC
    test eax, 8000h
    jnz DoPause
    jmp ContinueInput

    DoPause:
    mov gameState, GAME_STATE_PAUSED
    call StopMusic
    call playPauseSound
    ret

    ContinueInput:
    ; Cheat Check
    INVOKE GetAsyncKeyState, VK_SHIFT
    test eax, 8000h
    jz CheckMovement            
    
    cmp BYTE PTR timeStopActive, 1
    je RefillCheatTimer         
    
    mov BYTE PTR timeStopActive, 1
    call PlayTimeStopSound
    
    push edi
    push ecx
    push eax
    mov edi, OFFSET lastFrameBuffer
    mov ecx, SCREEN_BUFFER_SIZE
    mov al, 0FFh
    rep stosb
    pop eax
    pop ecx
    pop edi

    RefillCheatTimer:
    mov timeStopTimer, CHEAT_DURATION

    CheckMovement:
    mov BYTE PTR marioLeft, 0
    mov BYTE PTR marioRight, 0
    
    INVOKE GetAsyncKeyState, VK_D
    test eax, 8000h            
    jnz MoveRight
    INVOKE GetAsyncKeyState, VK_RIGHT
    test eax, 8000h
    jnz MoveRight
    jmp CheckLeft              

    MoveRight:
    mov BYTE PTR marioRight, 1
    jmp CheckJump              

    CheckLeft:
    INVOKE GetAsyncKeyState, VK_A
    test eax, 8000h
    jnz MoveLeft
    INVOKE GetAsyncKeyState, VK_LEFT
    test eax, 8000h
    jnz MoveLeft
    jmp CheckJump

    MoveLeft:
    mov BYTE PTR marioLeft, 1

    CheckJump:
    cmp BYTE PTR marioJump, 1
    je DoneInput              

    INVOKE GetAsyncKeyState, VK_SPACE
    test eax, 8000h
    jnz DoJump
    INVOKE GetAsyncKeyState, VK_W
    test eax, 8000h
    jnz DoJump
    INVOKE GetAsyncKeyState, VK_UP
    test eax, 8000h
    jnz DoJump
    jmp DoneInput

    DoJump:
    mov BYTE PTR marioJump, 1
    call PlayJumpSound

    DoneInput:
    ret
ProcessInput ENDP

ClearInputState PROC
    mov BYTE PTR marioJump, 0
    ret
ClearInputState ENDP

PlayMenuMusic PROC
    INVOKE mciSendStringA, OFFSET mciStop, NULL, 0, NULL
    INVOKE mciSendStringA, OFFSET mciCloseBGM, NULL, 0, NULL
    INVOKE mciSendStringA, OFFSET mciOpenMenu, OFFSET mciReturnBuffer, 128, NULL
    test eax, eax
    jz MenuOpenSuccess
    push eax
    INVOKE mciGetErrorStringA, eax, OFFSET mciReturnBuffer, 128
    INVOKE MessageBoxA, 0, OFFSET mciReturnBuffer, OFFSET menuTitle1, 0
    pop eax
    ret
    
    MenuOpenSuccess:
    INVOKE mciSendStringA, OFFSET mciPlayRepeat, NULL, 0, NULL
    ret
PlayMenuMusic ENDP

PlayLevelMusic PROC
    call StopMusic
    mov eax, currentLevel
    cmp eax, 2
    je PlayBossTheme

    INVOKE mciSendStringA, OFFSET mciCloseBGM, NULL, 0, NULL
    INVOKE mciSendStringA, OFFSET mciOpenLevel, NULL, 0, NULL
    INVOKE mciSendStringA, OFFSET mciPlayRepeat, NULL, 0, NULL
    ret

    PlayBossTheme:
    INVOKE mciSendStringA, OFFSET mciCloseBGM, NULL, 0, NULL
    INVOKE mciSendStringA, OFFSET mciPlayBoss, NULL, 0, NULL
    ret
PlayLevelMusic ENDP

PlayGameOverSound PROC
    INVOKE mciSendStringA, OFFSET mciCloseSFX, NULL, 0, NULL
    INVOKE mciSendStringA, OFFSET mciOpenGameOver , NULL, 0, NULL
    INVOKE mciSendStringA, OFFSET mciPlayOnce, NULL, 0, NULL
    ret
PlayGameOverSound ENDP

PlayWinSound PROC
    INVOKE mciSendStringA, OFFSET mciCloseSFX, NULL, 0, NULL
    INVOKE mciSendStringA, OFFSET mciOpenWin, NULL, 0, NULL
    INVOKE mciSendStringA, OFFSET mciPlayOnce, NULL, 0, NULL
    ret
PlayWinSound ENDP

PlayJumpSound PROC
    INVOKE mciSendStringA, OFFSET mciCloseSFX, NULL, 0, NULL
    INVOKE mciSendStringA, OFFSET mciOpenJump, NULL, 0, NULL
    INVOKE mciSendStringA, OFFSET mciPlayOnce, NULL, 0, NULL
    ret
PlayJumpSound ENDP

PlayStompSound PROC
    INVOKE mciSendStringA, OFFSET mciCloseSFX, NULL, 0, NULL
    INVOKE mciSendStringA, OFFSET mciOpenStomp, NULL, 0, NULL
    INVOKE mciSendStringA, OFFSET mciPlayOnce, NULL, 0, NULL
    ret
PlayStompSound ENDP

PlayPauseSound PROC
    INVOKE mciSendStringA, OFFSET mciCloseSFX, NULL, 0, NULL
    INVOKE mciSendStringA, OFFSET mciOpenPause, NULL, 0, NULL
    INVOKE mciSendStringA, OFFSET mciPlayOnce, NULL, 0, NULL
    ret
PlayPauseSound ENDP

PlayTimeStopSound PROC
    INVOKE mciSendStringA, OFFSET mciPlayTimeStop, NULL, 0, NULL
    ret
PlayTimeStopSound ENDP

PlayCoinSequence PROC
    push eax
    mov eax, coinNoteTracker
    
    cmp eax, 0
    je PlayNote1
    cmp eax, 1
    je PlayNote2
    cmp eax, 2
    je PlayNote3
    cmp eax, 3
    je PlayNote4
    cmp eax, 4
    je PlayNote5

    mov coinNoteTracker, 0
    jmp PlayNote1

    PlayNote1: 
    INVOKE mciSendStringA, OFFSET mciPlayNote1, NULL, 0, NULL
    inc coinNoteTracker
    jmp DoneCoinSeq

    PlayNote2: 
    INVOKE mciSendStringA, OFFSET mciPlayNote2, NULL, 0, NULL
    inc coinNoteTracker
    jmp DoneCoinSeq

    PlayNote3: 
    INVOKE mciSendStringA, OFFSET mciPlayNote3, NULL, 0, NULL
    inc coinNoteTracker
    jmp DoneCoinSeq

    PlayNote4: 
    INVOKE mciSendStringA, OFFSET mciPlayNote4, NULL, 0, NULL
    inc coinNoteTracker
    jmp DoneCoinSeq

    PlayNote5: 
    INVOKE mciSendStringA, OFFSET mciPlayNote5, NULL, 0, NULL
    mov coinNoteTracker, 0 
    jmp DoneCoinSeq

    DoneCoinSeq:
    pop eax
    ret
PlayCoinSequence ENDP

StopMusic PROC
    INVOKE mciSendStringA, OFFSET mciStop, NULL, 0, NULL
    INVOKE mciSendStringA, OFFSET mciStopBoss, NULL, 0, NULL
    ret
StopMusic ENDP

UpdateGame PROC
    call UpdateMario

    cmp BYTE PTR timeStopActive, 1
    jne NormalGameUpdate

    dec timeStopTimer
    cmp timeStopTimer, 0
    jg SkipGameLogic         
    
    mov BYTE PTR timeStopActive, 0
    
    push edi
    push ecx
    push eax
    mov edi, OFFSET lastFrameBuffer
    mov ecx, SCREEN_BUFFER_SIZE
    mov al, 0FFh
    rep stosb
    pop eax
    pop ecx
    pop edi
    
    jmp NormalGameUpdate

    NormalGameUpdate:
    call UpdateGoombas
    call UpdateTimer
    call UpdateBowser           
    SkipGameLogic:
    call UpdateMagnet
    ret
UpdateGame ENDP

UpdatePhysics PROC
    push eax
    
    cmp BYTE PTR marioJump, 1
    jne NoJump
    cmp BYTE PTR marioOnGround, 1
    jne NoJump
    mov marioVelY, JUMP_INITIAL_VEL
    mov BYTE PTR marioOnGround, 0
    NoJump:
    
    mov eax, marioVelY
    add eax, GRAVITY
    cmp eax, MAX_FALL_SPEED
    jle GravityOK
    mov eax, MAX_FALL_SPEED
    GravityOK:
    mov marioVelY, eax
    
    call ApplyHorizontalMovement
    call ApplyVerticalMovement
    call CheckGroundBelow

    call CheckMarioGoombaCollision
    call CheckMarioBowserCollision       
    call CheckMarioFireballCollision     
    
    call ClearInputState
    
    pop eax
    ret
UpdatePhysics ENDP

UpdateMario PROC
    ret
UpdateMario ENDP

UpdateGoombas PROC
    LOCAL goombaIndex:DWORD, goombaX:DWORD, goombaY:DWORD
    LOCAL goombaVelX:SDWORD, newX:DWORD

    mov eax, frameCounter
    and eax, 3                     
    jnz SkipGoombaUpdate  
    
    mov goombaIndex, 0
    mov edi, OFFSET goombaArray
    
    UpdateGoombaLoop:
    mov eax, goombaIndex
    cmp eax, goombaCount
    jge DoneUpdatingGoombas
    
    mov al, BYTE PTR [edi+9]
    cmp al, GOOMBA_ACTIVE
    jne NextGoomba
    
    mov eax, DWORD PTR [edi]       
    mov goombaX, eax
    mov eax, DWORD PTR [edi+4]     
    mov goombaY, eax
    movsx eax, BYTE PTR [edi+8]    
    mov goombaVelX, eax
    
    mov eax, goombaX
    add eax, goombaVelX
    mov newX, eax
    
    push edi
    mov eax, newX
    mov ebx, goombaY
    mov ecx, GOOMBA_WIDTH
    mov edx, GOOMBA_HEIGHT
    call CheckBoxCollision
    pop edi
    
    test eax, eax
    jnz GoombaHitWall
    
    mov eax, newX
    mov DWORD PTR [edi], eax
    jmp NextGoomba
    
    GoombaHitWall:
    mov al, BYTE PTR [edi+8]
    neg al
    mov BYTE PTR [edi+8], al
    
    NextGoomba:
    add edi, 10
    inc goombaIndex
    jmp UpdateGoombaLoop
    
    DoneUpdatingGoombas:
    SkipGoombaUpdate:
    ret
UpdateGoombas ENDP

UpdateTimer PROC
    inc timerAccumulator
    
    cmp timerAccumulator, 60
    jl TimerDone
    
    mov timerAccumulator, 0      
    
    cmp valTime, 0
    jle TimerExpired            
    
    dec valTime
    
    cmp valTime, 0
    jg TimerDone
    
    TimerExpired:
    mov valLives, 0
    call MarioDeath
    
    TimerDone:
    ret
UpdateTimer ENDP

CheckMarioGoombaCollision PROC
    LOCAL goombaIndex:DWORD, goombaX:DWORD, goombaY:DWORD
    
    mov goombaIndex, 0
    mov esi, OFFSET goombaArray
    
    CheckGoombaLoop:
    mov eax, goombaIndex
    cmp eax, goombaCount
    jge DoneCheckingGoombas
    
    mov al, BYTE PTR [esi+9]
    cmp al, GOOMBA_ACTIVE
    jne NextGoombaCheck
    
    mov eax, DWORD PTR [esi]
    mov goombaX, eax
    mov eax, DWORD PTR [esi+4]
    mov goombaY, eax
    
    mov eax, marioX
    cmp eax, goombaX
    jne TryCollision
    
    mov eax, marioY
    cmp eax, goombaY
    jne TryCollision
    jmp CollisionDetected    
    
    TryCollision:
    mov eax, marioX
    sub eax, goombaX
    jge AbsX
    neg eax
    AbsX:
    cmp eax, 1
    jg NextGoombaCheck
    
    mov eax, marioY
    sub eax, goombaY
    jge AbsY
    neg eax
    AbsY:
    cmp eax, 1
    jg NextGoombaCheck
    
    CollisionDetected:
    mov eax, marioY
    mov ebx, goombaY
    
     add ebx, 2      
    cmp eax, ebx
    jge SideCollision
    
    mov eax, marioVelY
    cmp eax, 0
    jle SideCollision
    
    mov BYTE PTR [esi+9], GOOMBA_INACTIVE
    mov eax, valScore
    add eax, 100
    mov valScore, eax
    call PlayStompSound
    
    mov marioVelY, -5
    jmp NextGoombaCheck
    
    SideCollision:
    call MarioDeath
    jmp DoneCheckingGoombas
    
    NextGoombaCheck:
    add esi, 10
    inc goombaIndex
    jmp CheckGoombaLoop
    
    DoneCheckingGoombas:
    ret
CheckMarioGoombaCollision ENDP

MarioDeath PROC
    call StopMusic
    mov BYTE PTR timeStopActive, 0
    mov timeStopTimer, 0
    mov coinNoteTracker, 0

    dec valLives
    
    mov eax, valLives
    cmp eax, 0
    jle GameOverTransition

    INVOKE mciSendStringA, OFFSET mciPlayDeath, NULL, 0, NULL
    
    mov eax, 1500
    call Delay

    mov eax, currentLevel
    cmp eax, 2
    je RespawnLevel2

    RespawnLevel1:
    call InitializeLevels
    call InitializeGoombas
    jmp ResetPlayerStats

    RespawnLevel2:
    call InitializeLevel2
    
    mov goombaCount, 0
    
    push edi
    push ecx
    push eax
    mov edi, OFFSET goombaArray
    mov ecx, 100
    mov al, 0
    rep stosb
    pop eax
    pop ecx
    pop edi

    ResetPlayerStats:
    mov valTime, 400            
    mov valScore, 0             
    
    mov marioX, MARIO_START_X   
    mov marioY, MARIO_START_Y   
    
    mov marioVelX, 0
    mov marioVelY, 0
    mov BYTE PTR marioOnGround, 0
    mov BYTE PTR marioJump, 0
    
    mov BYTE PTR marioLeft, 0
    mov BYTE PTR marioRight, 0

    call PlayLevelMusic

    mov edi, OFFSET lastFrameBuffer
    mov ecx, SCREEN_BUFFER_SIZE
    mov al, 0FFh
    rep stosb
    
    ret

    GameOverTransition:
    call PlayGameOverSound
    mov gameState, GAME_STATE_GAME_OVER
    mov edi, OFFSET lastFrameBuffer
    mov ecx, SCREEN_BUFFER_SIZE
    mov al, 0FFh
    rep stosb
    ret
MarioDeath ENDP

ProcessGameOverInput PROC
    INVOKE GetAsyncKeyState, VK_SPACE
    test eax, 8000h
    jnz ReturnToMenu
    ret

    ReturnToMenu:
    mov eax, currentLevel
    cmp eax, 2
    je ReturnFromLevel2
    
    mov gameState, GAME_STATE_MENU
    call PlayMenuMusic
    
    mov edi, OFFSET lastFrameBuffer
    mov ecx, SCREEN_BUFFER_SIZE
    mov al, 0FFh
    rep stosb
    
    mov eax, 500
    call Delay
    ret

    ReturnFromLevel2:
    mov currentLevel, 1
    mov valWorld, 1
    
    call InitializeLevels
    
    push eax
    push ecx
    push edx
    
    mov eax, COLOR_SKY_BG
    call SetConsoleColor
    
    mov dh, 0
    FullClearLoop:
    cmp dh, SCREEN_HEIGHT
    jge DoneFullClear
    
    mov dl, 0
    call Gotoxy
    
    mov ecx, SCREEN_WIDTH
    ClearColumnLoop:
    mov al, ' '
    call WriteChar
    loop ClearColumnLoop
    
    inc dh
    jmp FullClearLoop
    
    DoneFullClear:
    pop edx
    pop ecx
    pop eax
    
    mov gameState, GAME_STATE_MENU
    call PlayMenuMusic
    
    mov edi, OFFSET lastFrameBuffer
    mov ecx, SCREEN_BUFFER_SIZE
    mov al, 0FFh
    rep stosb
    
    call ClearScreenBuffer
    call RenderMainMenu
    
    mov eax, 500
    call Delay
    ret
ProcessGameOverInput ENDP

RenderGameOver PROC
    call ClearScreenBuffer
    mov ebx, 20         ; Row
    mov edx, 68         ; Col
    mov esi, OFFSET goArt1
    call WriteStringDescriptionToBuffer
    mov ebx, 21
    mov edx, 68
    mov esi, OFFSET goArt2
    call WriteStringDescriptionToBuffer
    mov ebx, 22
    mov edx, 68
    mov esi, OFFSET goArt3
    call WriteStringDescriptionToBuffer
    mov ebx, 23
    mov edx, 68
    mov esi, OFFSET goArt4
    call WriteStringDescriptionToBuffer
    mov ebx, 24
    mov edx, 68
    mov esi, OFFSET goArt5
    call WriteStringDescriptionToBuffer
    mov ebx, 30         ; Row
    mov edx, 82         ; Col
    mov esi, OFFSET goMsg
    call WriteStringDescriptionToBuffer
    call FlushScreenBuffer
    ret
RenderGameOver ENDP

ApplyHorizontalMovement PROC
    LOCAL newX:DWORD, velocity:SDWORD

    mov eax, frameCounter
    inc eax
    mov frameCounter, eax
    test eax, 1
    jnz NoHorizontalInput   

    mov velocity, 0
    cmp BYTE PTR marioLeft, 1
    jne CheckRightInput
    mov velocity, -1
    jmp ApplyHorizontal
    
    CheckRightInput:
    cmp BYTE PTR marioRight, 1
    jne NoHorizontalInput
    mov velocity, 1
    
    ApplyHorizontal:
    mov eax, marioX
    add eax, velocity
    mov newX, eax
    
    cmp eax, 0
    jl NoHorizontalInput
    cmp eax, SCREEN_WIDTH
    jge NoHorizontalInput
    
    mov eax, newX
    mov ebx, marioY
    mov ecx, MARIO_WIDTH
    mov edx, MARIO_HEIGHT
    call CheckBoxCollision
    
    test eax, eax
    jnz NoHorizontalInput
    
    mov eax, newX
    mov marioX, eax
    
    NoHorizontalInput:
    ret
ApplyHorizontalMovement ENDP

ApplyVerticalMovement PROC
    LOCAL newY:DWORD, step:SDWORD, stepsToMove:SDWORD

    mov eax, marioVelY
    cmp eax, 0
    je DoneVertical
    
    jl MovingUp
    mov step, 1             
    mov stepsToMove, eax
    jmp StartVerticalLoop
    
    MovingUp:
    mov step, -1            
    neg eax
    mov stepsToMove, eax
    
    StartVerticalLoop:
    cmp stepsToMove, 0
    jle DoneVertical
    
    mov eax, marioY
    add eax, step
    mov newY, eax
    
    cmp eax, 0
    jl HitTop
    cmp eax, SCREEN_HEIGHT
    jge HitBottom
    
    mov eax, marioX
    mov ebx, newY
    mov ecx, MARIO_WIDTH
    mov edx, MARIO_HEIGHT
    call CheckBoxCollision
    
    test eax, eax
    jnz VerticalCollision
    
    mov eax, newY
    mov marioY, eax
    
    dec stepsToMove
    jmp StartVerticalLoop
    
    VerticalCollision:
    mov eax, step
    cmp eax, 0
    jg LandOnGround
    
    call CheckQuestionBlockAbove
    mov marioVelY, 0
    jmp DoneVertical
    
    LandOnGround:
    mov marioVelY, 0
    mov BYTE PTR marioOnGround, 1
    jmp DoneVertical
    
    HitTop:
    mov marioY, 0
    mov marioVelY, 0
    jmp DoneVertical
    
    HitBottom:
    mov eax, SCREEN_HEIGHT
    dec eax
    mov marioY, eax
    mov marioVelY, 0
    mov BYTE PTR marioOnGround, 1
    
    DoneVertical:
    ret
ApplyVerticalMovement ENDP

CheckQuestionBlockAbove PROC
    LOCAL checkY:DWORD, checkX:DWORD, tileIndex:DWORD
    
    mov eax, marioY
    dec eax                        
    mov checkY, eax
    
    cmp eax, 0
    jl NoQuestionBlock
    
    mov eax, marioX
    mov checkX, eax
    mov ebx, checkY
    
    call GetTileAtCoord
    
    cmp al, TILE_TYPE_QUESTION
    jne NoQuestionBlock
    
    mov eax, checkY
    mov edx, SCREEN_WIDTH
    mul edx
    add eax, checkX
    mov tileIndex, eax
    
    mov edi, OFFSET level1Map
    mov eax, tileIndex
    mov BYTE PTR [edi + eax], TILE_TYPE_BRICK
    
    inc valCoins
    mov eax, valScore
    add eax, 300
    mov valScore, eax
    call PlayCoinSequence
    
    NoQuestionBlock:
    ret
CheckQuestionBlockAbove ENDP

CheckGroundBelow PROC
    LOCAL checkY:DWORD
    
    mov eax, marioY
    inc eax
    mov checkY, eax
    
    cmp eax, SCREEN_HEIGHT
    jge NotOnGround
    
    mov eax, marioX
    mov ebx, checkY
    mov ecx, MARIO_WIDTH
    mov edx, MARIO_HEIGHT
    call CheckBoxCollision
    
    test eax, eax
    jz NotOnGround
    
    mov BYTE PTR marioOnGround, 1
    ret
    
    NotOnGround:
    cmp marioVelY, 0
    jle StillOnGround 
    mov BYTE PTR marioOnGround, 0
    StillOnGround:
    ret
CheckGroundBelow ENDP

GetTileAtCoord PROC
    push ebx
    push edx
    
    cmp eax, 0
    jl OutOfBounds
    cmp eax, SCREEN_WIDTH
    jge OutOfBounds
    cmp ebx, 0
    jl OutOfBounds
    cmp ebx, SCREEN_HEIGHT
    jge OutOfBounds
    
    push eax
    mov eax, ebx
    mov edx, SCREEN_WIDTH
    mul edx
    pop edx             
    add eax, edx        
    
    mov esi, OFFSET level1Map
    mov al, BYTE PTR [esi + eax]
    test al, al         
    
    pop edx
    pop ebx
    ret
    
    OutOfBounds:
    mov al, TILE_TYPE_EMPTY
    xor al, al          
    pop edx
    pop ebx
    ret
GetTileAtCoord ENDP

IsTileSolid PROC
    cmp al, TILE_TYPE_GROUND
    je IsSolid
    cmp al, TILE_TYPE_BRICK
    je IsSolid
    cmp al, TILE_TYPE_QUESTION
    je IsSolid
    cmp al, TILE_TYPE_PIPE_TOP
    je IsSolid
    cmp al, TILE_TYPE_PIPE_BODY
    je IsSolid
    cmp al, TILE_TYPE_BOWSER
    je IsSolid
    cmp al, TILE_TYPE_GOOMBA
    je NotSolid
    cmp al, TILE_TYPE_FLAGPOLE
    je NotSolid
    cmp al, TILE_TYPE_MAGNET
    je NotSolid
    cmp al, TILE_TYPE_LAVA
    je CheckLavaDeath 
    
    NotSolid:
    xor al, al         
    ret
    
    IsSolid:
    mov al, 1          
    ret

    CheckLavaDeath:
    call MarioDeath
    mov al, 1           
    ret
IsTileSolid ENDP

CheckBoxCollision PROC
    LOCAL savedX:DWORD, savedY:DWORD
    LOCAL savedWidth:DWORD, savedHeight:DWORD
    LOCAL currentX:DWORD, currentY:DWORD
    LOCAL endX:DWORD, endY:DWORD
    LOCAL tileIndex:DWORD
    
    push ebp
    mov ebp, esp
    
    mov savedX, eax
    mov savedY, ebx
    mov savedWidth, ecx
    mov savedHeight, edx
    
    add eax, ecx
    dec eax
    mov endX, eax
    
    mov eax, ebx
    add eax, edx
    dec eax
    mov endY, eax
    
    mov eax, savedY
    mov currentY, eax
    CheckYLoop:
    mov eax, currentY
    cmp eax, endY
    ja NoCollision
    
    mov eax, savedX
    mov currentX, eax
    CheckXLoop:
    mov eax, currentX
    cmp eax, endX
    ja NextY
    
    mov eax, currentX
    mov ebx, currentY
    call GetTileAtCoord 
    
    cmp al, TILE_TYPE_FLAGPOLE
    jne CheckMagnet            
    call LevelComplete
    jmp NoCollision            

    CheckMagnet:
    cmp al, TILE_TYPE_MAGNET
    jne CheckCoin              
    
    push eax
    mov eax, currentY
    mov edx, SCREEN_WIDTH
    mul edx
    add eax, currentX
    mov tileIndex, eax
    pop eax
    
    mov edi, OFFSET level1Map
    mov eax, tileIndex
    mov BYTE PTR [edi + eax], TILE_TYPE_EMPTY
    
    mov BYTE PTR magnetActive, 1
    mov magnetTimer, MAGNET_DURATION
    jmp NextTile               

    CheckCoin:
    cmp al, TILE_TYPE_COIN
    jne CheckIfSolid           
    
    push eax
    mov eax, currentY
    mov edx, SCREEN_WIDTH
    mul edx
    add eax, currentX
    mov tileIndex, eax
    pop eax
    
    mov edi, OFFSET level1Map
    mov eax, tileIndex
    mov BYTE PTR [edi + eax], TILE_TYPE_EMPTY
    inc valCoins
    mov eax, valScore
    add eax, 300
    mov valScore, eax
    call PlayCoinSequence
    jmp NextTile

    CheckIfSolid:
    call IsTileSolid
    test al, al
    jnz CollisionFound

    NextTile:
    inc currentX
    jmp CheckXLoop

    NextY:
    inc currentY
    jmp CheckYLoop

    NoCollision:
    xor eax, eax
    pop ebp
    ret

    CollisionFound:
    mov eax, 1
    pop ebp
    ret
CheckBoxCollision ENDP

UpdateMagnet PROC
    cmp BYTE PTR magnetActive, 0
    je NoMagnet
    
    dec magnetTimer
    cmp magnetTimer, 0
    jg StillActive
    
    mov BYTE PTR magnetActive, 0
    jmp NoMagnet
    
    StillActive:
    call CollectNearbyCoins
    
    NoMagnet:
    ret
UpdateMagnet ENDP

CollectNearbyCoins PROC
    LOCAL checkX:DWORD, checkY:DWORD, tileIndex:DWORD
    LOCAL startX:SDWORD, endX:DWORD, startY:SDWORD, endY:DWORD
    
    mov eax, marioX
    sub eax, MAGNET_RANGE
    mov startX, eax
    mov eax, marioX
    add eax, MAGNET_RANGE
    mov endX, eax
    
    mov eax, marioY
    sub eax, MAGNET_RANGE
    mov startY, eax
    mov eax, marioY
    add eax, MAGNET_RANGE
    mov endY, eax
    
    cmp startX, 0
    jge StartXOK
    mov startX, 0
    StartXOK:
    cmp startY, 0
    jge StartYOK
    mov startY, 0
    StartYOK:
    
    mov eax, endX
    cmp eax, SCREEN_WIDTH
    jl EndXOK
    mov endX, SCREEN_WIDTH
    dec endX
    EndXOK:
    mov eax, endY
    cmp eax, SCREEN_HEIGHT
    jl EndYOK
    mov endY, SCREEN_HEIGHT
    dec endY
    EndYOK:
    
    mov eax, startY
    mov checkY, eax
    
    ScanYLoop:
    mov eax, checkY
    cmp eax, endY
    jg DoneScanning
    
    mov eax, startX
    mov checkX, eax
    
    ScanXLoop:
    mov eax, checkX
    cmp eax, endX
    jg NextScanY
    
    mov eax, checkX
    mov ebx, checkY
    call GetTileAtCoord
    
    cmp al, TILE_TYPE_COIN
    jne NextScanX
    
    mov eax, checkY
    mov edx, SCREEN_WIDTH
    mul edx
    add eax, checkX
    mov tileIndex, eax
    
    mov edi, OFFSET level1Map
    mov eax, tileIndex
    mov BYTE PTR [edi + eax], TILE_TYPE_EMPTY
    
    inc valCoins
    mov eax, valScore
    add eax, 300
    mov valScore, eax
    call PlayCoinSequence
    
    NextScanX:
    inc checkX
    jmp ScanXLoop
    
    NextScanY:
    inc checkY
    jmp ScanYLoop
    
    DoneScanning:
    ret
CollectNearbyCoins ENDP

UpdateCamera PROC
    ret
UpdateCamera ENDP

LevelComplete PROC
    mov gameState, GAME_STATE_LEVEL_COMPLETE
    
    call StopMusic
    call PlayWinSound

    ; Bonus Calc
    mov eax, valTime        
    mov ebx, TIME_MULTIPLIER 
    mul ebx                 
    add valScore, eax       

    add valScore, FLAG_BONUS_POINTS
    call CheckAndUpdateHighScore
    mov edi, OFFSET lastFrameBuffer
    mov ecx, SCREEN_BUFFER_SIZE
    mov al, 0FFh
    rep stosb
    
    ret
LevelComplete ENDP

ProcessLevelCompleteInput PROC
    INVOKE GetAsyncKeyState, VK_SPACE
    test eax, 8000h
    jnz CheckNextLevel
    ret

    CheckNextLevel:
    mov eax, currentLevel
    cmp eax, 1
    je GoToLevel2
    
    jmp ReturnToMenu_Win

    GoToLevel2:
    mov currentLevel, 2
    mov valWorld, 2                 
    mov valTime, 400
    mov goombaCount, 0              
    
    mov edi, OFFSET goombaArray
    mov ecx, 100                    
    mov al, 0
    rep stosb

    call InitializeLevel2
    
    mov marioX, MARIO_START_X
    mov marioY, MARIO_START_Y
    mov marioVelX, 0
    mov marioVelY, 0
    mov BYTE PTR marioOnGround, 0
    mov BYTE PTR marioJump, 0
    
    mov BYTE PTR timeStopActive, 0
    mov timeStopTimer, 0
    
    mov gameState, GAME_STATE_PLAYING
    
    call PlayLevelMusic
    
    mov edi, OFFSET lastFrameBuffer
    mov ecx, SCREEN_BUFFER_SIZE
    mov al, 0FFh
    rep stosb
    
    mov eax, 500
    call Delay
    ret

    ReturnToMenu_Win:
    mov currentLevel, 1
    mov valWorld, 1
    
    call InitializeLevels
    
    mov gameState, GAME_STATE_MENU
    call PlayMenuMusic
    
    mov edi, OFFSET lastFrameBuffer
    mov ecx, SCREEN_BUFFER_SIZE
    mov al, 0FFh
    rep stosb
    
    mov eax, 500
    call Delay
    ret
ProcessLevelCompleteInput ENDP

InitializeLevel2 PROC
    mov edi, OFFSET level1Map
    mov ecx, SCREEN_BUFFER_SIZE
    mov al, TILE_TYPE_EMPTY
    rep stosb
    
    mov edi, OFFSET level1Map
    mov eax, 49
    mov ebx, SCREEN_WIDTH
    mul ebx
    add edi, eax
    mov ecx, SCREEN_WIDTH
    mov al, TILE_TYPE_GROUND
    rep stosb

    ; Lava
    mov edi, OFFSET level1Map
    mov eax, 49
    imul eax, SCREEN_WIDTH
    add eax, 30
    add edi, eax
    mov ecx, 5
    mov al, TILE_TYPE_LAVA
    rep stosb

    ; Roof
    mov edi, OFFSET level1Map
    mov eax, 1
    imul eax, SCREEN_WIDTH
    add edi, eax
    mov ecx, SCREEN_WIDTH
    mov al, TILE_TYPE_GROUND
    rep stosb

    ; Blocks
    mov edi, OFFSET level1Map
    mov eax, 35
    imul eax, SCREEN_WIDTH
    add eax, 60
    mov BYTE PTR [edi + eax], TILE_TYPE_QUESTION
    mov BYTE PTR [edi + eax + 1], TILE_TYPE_QUESTION

    ; Bowser Setup
    mov bowserX, 175
    mov bowserY, 47
    
    mov eax, bowserX
    sub eax, BOWSER_PATROL_RANGE
    mov bowserPatrolLeft, eax
    mov eax, bowserX
    add eax, BOWSER_PATROL_RANGE
    mov bowserPatrolRight, eax
    
    mov bowserVelX, 1                    
    mov bowserFireballTimer, FIREBALL_COOLDOWN
    
    mov edi, OFFSET level1Map
    
    mov eax, 48
    imul eax, SCREEN_WIDTH
    add eax, 175
    mov BYTE PTR [edi + eax], TILE_TYPE_BOWSER
    mov BYTE PTR [edi + eax + 1], TILE_TYPE_BOWSER
    mov eax, 47
    imul eax, SCREEN_WIDTH
    add eax, 175
    mov BYTE PTR [edi + eax], TILE_TYPE_BOWSER
    mov BYTE PTR [edi + eax + 1], TILE_TYPE_BOWSER

    mov fireballCount, 0
    mov edi, OFFSET fireballArray
    mov ecx, 45
    mov al, 0
    rep stosb

    ret
InitializeLevel2 ENDP

UpdateBowser PROC
    LOCAL newX:DWORD
    
    mov eax, currentLevel
    cmp eax, 2
    jne SkipBowser ; Only run logic for Level 2

    mov eax, frameCounter
    and eax, 3 ; frameCounter % 4
    jnz SkipBowserMovement ; Skip movement on frames 1, 2, and 3
    
    ; Calculate prospective new X
    mov eax, bowserX
    add eax, bowserVelX
    mov newX, eax

    ; 1. Check Right Boundary Collision/Limit
    mov ebx, newX
    add ebx, BOWSER_WIDTH 
    cmp ebx, bowserPatrolRight
    jle CheckLeftBoundary 

    ; Hit Right Wall/Boundary - Reverse direction (-1)
    mov bowserVelX, -1
    jmp ApplyNewX

    CheckLeftBoundary:
    ; 2. Check Left Boundary Collision/Limit
    mov ebx, newX
    cmp ebx, bowserPatrolLeft
    jge ApplyNewX 

    mov bowserVelX, 1
    
    ApplyNewX:
    mov eax, newX
    mov bowserX, eax
    call UpdateBowserTiles 

    SkipBowserMovement: ; 
    
    dec bowserFireballTimer
    cmp bowserFireballTimer, 0
    jg SkipFireball
    
    mov bowserFireballTimer, FIREBALL_COOLDOWN
    call SpawnFireball
    
    SkipFireball:
    call UpdateFireballs
    
    SkipBowser:
    ret
UpdateBowser ENDP

UpdateBowserTiles PROC
    mov edi, OFFSET level1Map
    mov ecx, SCREEN_BUFFER_SIZE
    mov esi, edi
    
    ClearBowserLoop:
    cmp BYTE PTR [esi], TILE_TYPE_BOWSER
    jne NextClearTile
    mov BYTE PTR [esi], TILE_TYPE_EMPTY
    NextClearTile:
    inc esi
    loop ClearBowserLoop
    
    mov edi, OFFSET level1Map
    
    mov eax, 48
    imul eax, SCREEN_WIDTH
    add eax, bowserX
    mov BYTE PTR [edi + eax], TILE_TYPE_BOWSER
    mov BYTE PTR [edi + eax + 1], TILE_TYPE_BOWSER
    mov eax, 47
    imul eax, SCREEN_WIDTH
    add eax, bowserX
    mov BYTE PTR [edi + eax], TILE_TYPE_BOWSER
    mov BYTE PTR [edi + eax + 1], TILE_TYPE_BOWSER
    
    ret
UpdateBowserTiles ENDP

SpawnFireball PROC
    mov esi, OFFSET fireballArray
    mov ecx, MAX_FIREBALLS
    
    FindSlot:
    cmp BYTE PTR [esi + 8], 0        
    je FoundSlot
    add esi, 9
    loop FindSlot
    ret                              
    
    FoundSlot:
    mov eax, bowserX
    inc eax                          
    mov DWORD PTR [esi], eax
    
    mov eax, bowserY
    inc eax                          
    mov DWORD PTR [esi + 4], eax
    
    mov BYTE PTR [esi + 8], 1        
    inc fireballCount
    ret
SpawnFireball ENDP

UpdateFireballs PROC
    LOCAL fireballIndex:DWORD, fireballX:DWORD, fireballY:DWORD
    
    mov fireballIndex, 0
    mov esi, OFFSET fireballArray
    
    UpdateFireballLoop:
    mov eax, fireballIndex
    cmp eax, MAX_FIREBALLS
    jge DoneUpdatingFireballs
    
    cmp BYTE PTR [esi + 8], 0
    je NextFireball
    
    mov eax, DWORD PTR [esi]
    sub eax, FIREBALL_SPEED
    mov DWORD PTR [esi], eax
    mov fireballX, eax
    
    mov eax, DWORD PTR [esi + 4]
    mov fireballY, eax
    
    mov eax, fireballX
    cmp eax, 0
    jl DeactivateFireball
    cmp eax, SCREEN_WIDTH
    jge DeactivateFireball
    jmp NextFireball
    
    DeactivateFireball:
    mov BYTE PTR [esi + 8], 0
    dec fireballCount
    
    NextFireball:
    add esi, 9
    inc fireballIndex
    jmp UpdateFireballLoop
    
    DoneUpdatingFireballs:
    ret
UpdateFireballs ENDP

CheckMarioBowserCollision PROC
    mov eax, currentLevel
    cmp eax, 2
    jne NoBowserCollision

    ; 1. Check Horizontal Overlap
    ; Bowser is 2 wide, Mario is 1 wide.
    ; We check if Mario is within the X range of Bowser
    mov eax, marioX
    mov ebx, bowserX
    
    ; Left side check (BowserX - 1)
    mov ecx, ebx
    sub ecx, 1
    cmp eax, ecx
    jl NoBowserCollision

    ; Right side check (BowserX + 2)
    mov ecx, ebx
    add ecx, 2
    cmp eax, ecx
    jg NoBowserCollision

    ; 2. Check Vertical Overlap
    mov eax, marioY
    mov ebx, bowserY

    ; Stomp Condition:
    ; A. Mario must be falling (VelY > 0)
    cmp marioVelY, 0
    jle CheckSideHit ; If moving up or hovering, it's a hit, not a stomp

    ; B. Mario Y must be near Bowser Top Y
    ; Mario Height is 1. If MarioY == BowserY-1, he is on top.
    ; We allow a margin: MarioY between (BowserY-2) and (BowserY).
    
    mov ecx, ebx
    sub ecx, 2      ; Lower limit (higher on screen)
    cmp eax, ecx
    jl NoBowserCollision ; Mario is too high above

    mov ecx, ebx    
    ; Upper limit (Bowser's head row)
    cmp eax, ecx    
    jg CheckSideHit ; Mario is inside Bowser's body -> Hit

    ; --- STOMP DETECTED ---
    call GameCompleteSequence
    jmp NoBowserCollision

    CheckSideHit:
    ; If we are here, X overlaps, but it wasn't a valid stomp
    ; Check if Y overlaps deeply (body collision)
    mov ecx, bowserY
    add ecx, 2      ; Bowser bottom
    cmp marioY, ecx
    jge NoBowserCollision ; Mario is below Bowser

    ; Valid Hit
    call MarioDeath

    NoBowserCollision:
    ret
CheckMarioBowserCollision ENDP

CheckMarioFireballCollision PROC
    LOCAL fireballIndex:DWORD, fireballX:DWORD, fireballY:DWORD
    
    mov fireballIndex, 0
    mov esi, OFFSET fireballArray
    
    CheckFireballLoop:
    mov eax, fireballIndex
    cmp eax, MAX_FIREBALLS
    jge DoneCheckingFireballs
    
    cmp BYTE PTR [esi + 8], 0
    je NextFireballCheck
    
    mov eax, DWORD PTR [esi]
    mov fireballX, eax
    mov eax, DWORD PTR [esi + 4]
    mov fireballY, eax
    
    mov eax, marioX
    sub eax, fireballX
    jge AbsFireX
    neg eax
    AbsFireX:
    cmp eax, 1
    jg NextFireballCheck
    
    mov eax, marioY
    sub eax, fireballY
    jge AbsFireY
    neg eax
    AbsFireY:
    cmp eax, 1
    jg NextFireballCheck
    
    call MarioDeath
    jmp DoneCheckingFireballs
    
    NextFireballCheck:
    add esi, 9
    inc fireballIndex
    jmp CheckFireballLoop
    
    DoneCheckingFireballs:
    ret
CheckMarioFireballCollision ENDP

RenderFireballs PROC
    LOCAL fireballIndex:DWORD
    
    mov fireballIndex, 0
    mov esi, OFFSET fireballArray
    
    RenderFireballLoop:
    mov eax, fireballIndex
    cmp eax, MAX_FIREBALLS
    jge DoneRenderingFireballs
    
    cmp BYTE PTR [esi + 8], 0
    je NextFireballRender
    
    mov eax, DWORD PTR [esi]        
    mov ebx, DWORD PTR [esi + 4]    
    
    cmp eax, 0
    jl NextFireballRender
    cmp eax, SCREEN_WIDTH
    jge NextFireballRender
    cmp ebx, 0
    jl NextFireballRender
    cmp ebx, SCREEN_HEIGHT
    jge NextFireballRender
    
    push esi
    mov edi, ebx
    imul edi, SCREEN_WIDTH
    add edi, eax
    
    mov esi, OFFSET screenBuffer
    mov BYTE PTR [esi + edi], TILE_FIREBALL_CHAR
    pop esi
    
    NextFireballRender:
    add esi, 9
    inc fireballIndex
    jmp RenderFireballLoop
    
    DoneRenderingFireballs:
    ret
RenderFireballs ENDP

RenderLevelComplete PROC
    call ClearScreenBuffer

    mov ebx, 20             ; Start Row
    mov edx, 68             ; Col
    
    mov esi, OFFSET winArt1
    call WriteStringDescriptionToBuffer
    inc ebx
    mov edx, 68
    mov esi, OFFSET winArt2
    call WriteStringDescriptionToBuffer
    inc ebx
    mov edx, 68
    mov esi, OFFSET winArt3
    call WriteStringDescriptionToBuffer
    inc ebx
    mov edx, 68
    mov esi, OFFSET winArt4
    call WriteStringDescriptionToBuffer
    inc ebx
    mov edx, 68
    mov esi, OFFSET winArt5
    call WriteStringDescriptionToBuffer
    inc ebx
    mov edx, 68
    mov esi, OFFSET winArt6
    call WriteStringDescriptionToBuffer
    inc ebx
    mov edx, 68
    mov esi, OFFSET winArt7
    call WriteStringDescriptionToBuffer
    inc ebx
    mov edx, 68
    mov esi, OFFSET winArt8
    call WriteStringDescriptionToBuffer
    inc ebx
    mov edx, 68
    mov esi, OFFSET winArt9
    call WriteStringDescriptionToBuffer

    mov ebx, 30             
    mov edx, 85             
    mov esi, OFFSET strFinalScore
    call WriteStringDescriptionToBuffer

    mov ebx, 32             
    mov edx, 82             
    mov esi, OFFSET winMsg
    call WriteStringDescriptionToBuffer

    call FlushScreenBuffer

    mov eax, COLOR_WHITE_ON_BLACK
    call SetConsoleColor
    
    mov dh, 30              
    mov dl, 97              
    call Gotoxy
    
    mov eax, valScore
    call WriteDec           

    ret
RenderLevelComplete ENDP

GameCompleteSequence PROC
    mov gameState, GAME_STATE_GAME_COMPLETE
    
    call StopMusic
    call PlayWinSound

    ; Bonus Calculation (Time * 50 + 5000 for Boss)
    mov eax, valTime        
    mov ebx, TIME_MULTIPLIER 
    mul ebx                  
    add valScore, eax        
    add valScore, 5000       

    ; Update High Score immediately
    call CheckAndUpdateHighScore

    ; Clear buffer for clean render
    mov edi, OFFSET lastFrameBuffer
    mov ecx, SCREEN_BUFFER_SIZE
    mov al, 0FFh
    rep stosb
    
    ret
GameCompleteSequence ENDP

RenderGameComplete PROC
    call ClearScreenBuffer

    ; Draw 9-Row ASCII Art
    mov ebx, 10              ; Start Row
    mov edx, 75              ; Start Col (Centered roughly)
    
    mov esi, OFFSET gcArt1
    call WriteStringDescriptionToBuffer
    inc ebx
    mov edx, 75
    mov esi, OFFSET gcArt2
    call WriteStringDescriptionToBuffer
    inc ebx
    mov edx, 75
    mov esi, OFFSET gcArt3
    call WriteStringDescriptionToBuffer
    inc ebx
    mov edx, 75
    mov esi, OFFSET gcArt4
    call WriteStringDescriptionToBuffer
    inc ebx
    mov edx, 75
    mov esi, OFFSET gcArt5
    call WriteStringDescriptionToBuffer
    inc ebx
    mov edx, 75
    mov esi, OFFSET gcArt6
    call WriteStringDescriptionToBuffer
    inc ebx
    mov edx, 75
    mov esi, OFFSET gcArt7
    call WriteStringDescriptionToBuffer
    inc ebx
    mov edx, 75
    mov esi, OFFSET gcArt8
    call WriteStringDescriptionToBuffer
    inc ebx
    mov edx, 75
    mov esi, OFFSET gcArt9
    call WriteStringDescriptionToBuffer

    ; Draw Score Text
    mov ebx, 25
    mov edx, 85
    mov esi, OFFSET strFinalScore
    call WriteStringDescriptionToBuffer

    ; Draw Prompt
    mov ebx, 30
    mov edx, 82
    mov esi, OFFSET gcMsg
    call WriteStringDescriptionToBuffer

    call FlushScreenBuffer

    ; Force Color: White on Black
    mov eax, COLOR_WHITE_ON_BLACK
    call SetConsoleColor

    ; Print actual Score Number at specific coord
    mov dh, 25              
    mov dl, 97              
    call Gotoxy
    mov eax, valScore
    call WriteDec            

    ret
RenderGameComplete ENDP

ProcessGameCompleteInput PROC
    INVOKE GetAsyncKeyState, VK_SPACE
    test eax, 8000h
    jnz ReturnToMenuFromGameComplete
    ret

    ReturnToMenuFromGameComplete:
    ; Reset game to defaults (Level 1, etc)
    mov currentLevel, 1
    mov valWorld, 1
    call InitializeLevels
    
    ; Switch state
    mov gameState, GAME_STATE_MENU
    call PlayMenuMusic
    
    ; Force screen refresh
    mov edi, OFFSET lastFrameBuffer
    mov ecx, SCREEN_BUFFER_SIZE
    mov al, 0FFh
    rep stosb
    
    call ClearScreenBuffer
    call RenderMainMenu
    
    mov eax, 500
    call Delay
    ret
ProcessGameCompleteInput ENDP

LoadHighScores PROC
    LOCAL bytesRead:DWORD
    
    mov edi, OFFSET highscoreBuffer
    mov ecx, 5
    xor eax, eax
    ClearLoop:
    mov DWORD PTR [edi], eax
    add edi, 4
    loop ClearLoop
    
    mov edx, OFFSET highscoreFilename
    call OpenInputFile
    cmp eax, INVALID_HANDLE
    je CreateNewFile             
    
    mov fileHandle, eax
    
    mov eax, fileHandle
    mov edx, OFFSET highscoreBuffer
    mov ecx, 20                  
    call ReadFromFile
    
    mov eax, fileHandle
    call CloseFile
    ret
    
    CreateNewFile:
    ret
LoadHighScores ENDP

SaveHighScores PROC
    mov edx, OFFSET highscoreFilename
    call CreateOutputFile
    cmp eax, INVALID_HANDLE
    je SaveHSError
    
    mov fileHandle, eax
    
    mov eax, fileHandle
    mov edx, OFFSET highscoreBuffer
    mov ecx, 20                  
    call WriteToFile
    
    mov eax, fileHandle
    call CloseFile
    
    SaveHSError:
    ret
SaveHighScores ENDP

CheckAndUpdateHighScore PROC
    LOCAL scoreCount:DWORD, insertIndex:DWORD, i:DWORD
    
    call LoadHighScores
    
    mov scoreCount, 0
    mov esi, OFFSET highscoreBuffer
    mov ecx, 5
    CountScores:
    cmp DWORD PTR [esi], 0
    je DoneCounting
    inc scoreCount
    add esi, 4
    loop CountScores
    
    DoneCounting:
    mov eax, scoreCount
    cmp eax, 5
    jl CanInsert
    
    mov esi, OFFSET highscoreBuffer
    add esi, 16                  
    mov eax, valScore
    cmp eax, DWORD PTR [esi]
    jle NoUpdate                 
    
    CanInsert:
    mov insertIndex, 5           
    mov esi, OFFSET highscoreBuffer
    mov ecx, 5
    mov i, 0
    
    FindPosition:
    mov eax, DWORD PTR [esi]
    cmp eax, 0                   
    je FoundPosition
    
    mov ebx, valScore
    cmp ebx, eax                 
    jg FoundPosition
    
    inc i
    add esi, 4
    loop FindPosition
    
    FoundPosition:
    mov eax, i
    mov insertIndex, eax
    
    mov ecx, 4
    sub ecx, insertIndex         
    cmp ecx, 0
    jle NoShift
    
    mov edi, OFFSET highscoreBuffer
    add edi, 16                  
    
    ShiftLoop:
    mov eax, DWORD PTR [edi - 4]    
    mov DWORD PTR [edi], eax        
    sub edi, 4
    loop ShiftLoop
    
    NoShift:
    mov esi, OFFSET highscoreBuffer
    mov eax, insertIndex
    shl eax, 2                   
    add esi, eax
    mov eax, valScore
    mov DWORD PTR [esi], eax
    
    call SaveHighScores
    
    NoUpdate:
    ret
CheckAndUpdateHighScore ENDP

ProcessHighScoreInput PROC
    INVOKE GetAsyncKeyState, VK_SPACE
    test eax, 8000h
    jnz ReturnToMenuFromHS
    ret

    ReturnToMenuFromHS:
    push eax
    push ecx
    push edx
    
    mov eax, COLOR_SKY_BG
    call SetConsoleColor
    
    mov dh, 0                    
    FullClearLoop:
    cmp dh, SCREEN_HEIGHT        
    jge DoneFullClear
    
    mov dl, 0                    
    call Gotoxy
    
    mov ecx, SCREEN_WIDTH
    ClearColumnLoop:
    mov al, ' '
    call WriteChar
    loop ClearColumnLoop
    
    inc dh                       
    jmp FullClearLoop
    
    DoneFullClear:
    pop edx
    pop ecx
    pop eax
    
    mov gameState, GAME_STATE_MENU
    
    mov edi, OFFSET lastFrameBuffer
    mov ecx, SCREEN_BUFFER_SIZE
    mov al, 0FFh
    rep stosb
    
    call ClearScreenBuffer
    call RenderMainMenu
    
    mov eax, 300
    call Delay
    ret
ProcessHighScoreInput ENDP

RenderHighScores PROC
    call ClearScreenBuffer
    
    mov ebx, 8               
    mov edx, 70              
    
    mov esi, OFFSET hsArt1
    call WriteStringDescriptionToBuffer
    inc ebx
    mov edx, 70
    mov esi, OFFSET hsArt2
    call WriteStringDescriptionToBuffer
    inc ebx
    mov edx, 70
    mov esi, OFFSET hsArt3
    call WriteStringDescriptionToBuffer
    inc ebx
    mov edx, 70
    mov esi, OFFSET hsArt4
    call WriteStringDescriptionToBuffer
    inc ebx
    mov edx, 70
    mov esi, OFFSET hsArt5
    call WriteStringDescriptionToBuffer
    inc ebx
    mov edx, 70
    mov esi, OFFSET hsArt6
    call WriteStringDescriptionToBuffer
    
    call FlushScreenBuffer
    
    mov eax, COLOR_WHITE_ON_BLACK
    call SetConsoleColor
    
    ; Score 1
    mov dh, 18               
    mov dl, 85               
    call Gotoxy
    mov edx, OFFSET hsNum1
    call WriteString
    mov esi, OFFSET highscoreBuffer
    mov eax, DWORD PTR [esi]
    call WriteDec
    
    ; Score 2
    mov dh, 20
    mov dl, 85
    call Gotoxy
    mov edx, OFFSET hsNum2
    call WriteString
    mov esi, OFFSET highscoreBuffer
    mov eax, DWORD PTR [esi + 4]
    call WriteDec
    
    ; Score 3
    mov dh, 22
    mov dl, 85
    call Gotoxy
    mov edx, OFFSET hsNum3
    call WriteString
    mov esi, OFFSET highscoreBuffer
    mov eax, DWORD PTR [esi + 8]
    call WriteDec
    
    ; Score 4
    mov dh, 24
    mov dl, 85
    call Gotoxy
    mov edx, OFFSET hsNum4
    call WriteString
    mov esi, OFFSET highscoreBuffer
    mov eax, DWORD PTR [esi + 12]
    call WriteDec
    
    ; Score 5
    mov dh, 26
    mov dl, 85
    call Gotoxy
    mov edx, OFFSET hsNum5
    call WriteString
    mov esi, OFFSET highscoreBuffer
    mov eax, DWORD PTR [esi + 16]
    call WriteDec
    
    ; Prompt
    mov dh, 32
    mov dl, 80
    call Gotoxy
    mov edx, OFFSET hsPrompt
    call WriteString
    
    ret
RenderHighScores ENDP

RenderGame PROC
    call ClearScreenBuffer
    call RenderLevel
    call RenderMario
    call RenderGoombas 
    call RenderFireballs         
    call FlushScreenBuffer
    call RenderTopHUD 
    ret
RenderGame ENDP

RenderLevel PROC
    mov ecx, SCREEN_HEIGHT 
    
    yLoop:
        push ecx
        mov ebx, SCREEN_HEIGHT
        sub ebx, ecx             
        
        mov edi, OFFSET screenBuffer
        mov eax, ebx
        mov edx, SCREEN_WIDTH
        mul edx                  
        add edi, eax             
        
        mov esi, OFFSET level1Map
        add esi, eax             
        
        mov edx, SCREEN_WIDTH    
        
        xLoop:
            mov al, BYTE PTR [esi]
            call TileTypeToChar
            mov BYTE PTR [edi], al
            
            inc esi
            inc edi
            dec edx
            jnz xLoop
        
        pop ecx
        loop yLoop
    
    ret
RenderLevel ENDP

TileTypeToChar PROC
    cmp al, TILE_TYPE_EMPTY
    je tEmpty
    cmp al, TILE_TYPE_GROUND
    je tGround
    cmp al, TILE_TYPE_BRICK
    je tBrick
    cmp al, TILE_TYPE_QUESTION
    je tQuestion
    cmp al, TILE_TYPE_PIPE_TOP
    je tPipeTop
    cmp al, TILE_TYPE_PIPE_BODY
    je tPipeBody
    cmp al, TILE_TYPE_COIN
    je tCoin
    cmp al, TILE_TYPE_FLAGPOLE
    je tFlag
    cmp al, TILE_TYPE_MAGNET
    je tMagnet
    cmp al, TILE_TYPE_CLOUD
    je tCloud
    cmp al, TILE_TYPE_BOWSER        
    je tBowser
    cmp al, TILE_TYPE_LAVA          
    je tLava
    
    tEmpty:
    mov al, TILE_EMPTY
    ret
    
    tGround:
    mov al, TILE_GROUND
    ret
    
    tBrick:
    mov al, TILE_BRICK
    ret
    
    tQuestion:
    mov al, TILE_QUESTION
    ret
    
    tPipeTop:
    mov al, TILE_PIPE_TOP
    ret
    
    tPipeBody:
    mov al, TILE_PIPE_BODY
    ret
    
    tCoin:
    mov al, TILE_COIN
    ret

    tFlag:
    mov al, '|'
    ret

    tCloud:
    mov al, TILE_CLOUD_CHAR
    ret

    tMagnet:
    mov al, TILE_MAGNET
    ret

    tBowser:                            
    mov al, TILE_BOWSER_CHAR
    ret

    tLava:                              
    mov al, TILE_LAVA_CHAR
    ret

    tFireball:                          
    mov al, TILE_FIREBALL_CHAR
    ret
TileTypeToChar ENDP

RenderMario PROC
    mov eax, marioX
    mov ebx, marioY
    
    cmp eax, 0
    jl rmDone
    cmp eax, SCREEN_WIDTH
    jge rmDone
    cmp ebx, 0
    jl rmDone
    cmp ebx, SCREEN_HEIGHT
    jge rmDone
    
    mov edi, ebx
    imul edi, SCREEN_WIDTH
    add edi, eax
    
    mov esi, OFFSET screenBuffer
    mov BYTE PTR [esi + edi], MARIO_SMALL
    
    rmDone:
    ret
RenderMario ENDP

RenderGoombas PROC
    LOCAL goombaIndex:DWORD
    
    mov goombaIndex, 0
    mov esi, OFFSET goombaArray
    
    RenderGoombaLoop:
    mov eax, goombaIndex
    cmp eax, goombaCount
    jge DoneRenderingGoombas
    
    mov al, BYTE PTR [esi+9]
    cmp al, GOOMBA_ACTIVE
    jne NextGoombaRender
    
    mov eax, DWORD PTR [esi]       
    mov ebx, DWORD PTR [esi+4]     
    
    cmp eax, 0
    jl NextGoombaRender
    cmp eax, SCREEN_WIDTH
    jge NextGoombaRender
    cmp ebx, 0
    jl NextGoombaRender
    cmp ebx, SCREEN_HEIGHT
    jge NextGoombaRender
    
    push esi
    mov edi, ebx
    imul edi, SCREEN_WIDTH
    add edi, eax
    
    mov esi, OFFSET screenBuffer
    mov BYTE PTR [esi + edi], TILE_GOOMBA
    pop esi
    
    NextGoombaRender:
    add esi, 10
    inc goombaIndex
    jmp RenderGoombaLoop
    
    DoneRenderingGoombas:
    ret
RenderGoombas ENDP

RenderHUD PROC
    mov esi, OFFSET hudText
    mov edi, OFFSET screenBuffer
    mov ecx, 0
    
    WriteHUDLoop:
        mov al, BYTE PTR [esi]
        cmp al, 0
        je DoneHUD
        mov BYTE PTR [edi + ecx], al
        inc esi
        inc ecx
        jmp WriteHUDLoop
    
    DoneHUD:
    ret
RenderHUD ENDP

ClearScreenBuffer PROC
    mov ecx, SCREEN_BUFFER_SIZE
    mov edi, OFFSET screenBuffer
    mov al, TILE_EMPTY
    rep stosb
    ret
ClearScreenBuffer ENDP

FlushScreenBuffer PROC
    mov esi, OFFSET screenBuffer       
    mov edi, OFFSET lastFrameBuffer    
    
    mov dh, 0                          
    mov ecx, SCREEN_HEIGHT             

    RowLoop:
    push ecx
    mov dl, 0                          
    mov ecx, SCREEN_WIDTH              

    CharLoop:
    mov al, BYTE PTR [esi]             
    mov ah, BYTE PTR [edi]             

    cmp al, ah
    je SkipDraw                        

    push ecx
    push eax                           

    call Gotoxy

    mov al, BYTE PTR [esp]             
    mov ah, dh                         
    call GetColorForChar              
    
    call SetConsoleColor

    pop eax                            
    call WriteChar

    mov BYTE PTR [edi], al             

    pop ecx                            

    SkipDraw:
    inc esi
    inc edi
    
    inc dl
    loop CharLoop

    inc dh
    pop ecx
    loop RowLoop

    ret
FlushScreenBuffer ENDP

GetColorForChar PROC
    push ebx
    
    cmp gameState, GAME_STATE_INSTRUCTIONS
    je SetInstructionColor  
    cmp gameState, GAME_STATE_MODE_SELECT
    je SetInstructionColor
    cmp gameState, GAME_STATE_HIGHSCORES
    je SetInstructionColor
    cmp gameState, GAME_STATE_GAME_OVER
    je SetGameOverColor
    cmp gameState, GAME_STATE_PAUSED
    je CheckPauseColor
    cmp gameState, GAME_STATE_LEVEL_COMPLETE
    je CheckLevelCompleteColor

    cmp gameState, GAME_STATE_MENU
    jne CheckTimeStop        
    
    cmp ah, 5
    jl StandardChecks
    cmp ah, 9
    jg StandardChecks
    
    mov ebx, COLOR_TITLE_GOLD
    jmp DoneColor

    CheckTimeStop:
    cmp BYTE PTR timeStopActive, 1
    jne StandardChecks

    mov ebx, FOREGROUND_RED OR FOREGROUND_GREEN OR FOREGROUND_BLUE OR FOREGROUND_INTENSITY OR COLOR_CHEAT_BG
    jmp DoneColor

    StandardChecks:
    mov ebx, currentLevel
    cmp ebx, 2
    je CastleTheme
    
    mov ebx, COLOR_SKY_BG
    jmp CheckCharacters

    CastleTheme:
    mov ebx, COLOR_CASTLE_BG
    jmp CheckCharacters

    CheckPauseColor:
    cmp al, TILE_BRICK
    je SetBrick                 
    cmp al, MARIO_SMALL
    je CheckPauseMario
    cmp al, TILE_GROUND
    je CheckPauseGround
    
    mov ebx, currentLevel
    cmp ebx, 2
    je PauseTextLevel2
    mov ebx, COLOR_MENU_TEXT    
    jmp DoneColor
    PauseTextLevel2:
    mov ebx, FOREGROUND_RED OR FOREGROUND_GREEN OR FOREGROUND_BLUE OR FOREGROUND_INTENSITY OR COLOR_CASTLE_BG
    jmp DoneColor

    CheckPauseMario:
    mov ebx, currentLevel
    cmp ebx, 2
    je PauseMarioLevel2
    mov ebx, COLOR_MARIO
    jmp DoneColor
    PauseMarioLevel2:
    mov ebx, FOREGROUND_GREEN OR FOREGROUND_INTENSITY OR COLOR_CASTLE_BG
    jmp DoneColor

    CheckPauseGround:
    mov ebx, currentLevel
    cmp ebx, 2
    je PauseGroundLevel2
    mov ebx, COLOR_GREEN_GROUND
    jmp DoneColor
    PauseGroundLevel2:
    mov ebx, COLOR_CASTLE_GROUND
    jmp DoneColor

    CheckLevelCompleteColor:
    mov ebx, FOREGROUND_RED OR FOREGROUND_GREEN OR FOREGROUND_BLUE OR FOREGROUND_INTENSITY OR COLOR_SKY_BG
    jmp DoneColor

    CheckCharacters:
    cmp al, MARIO_SMALL
    je CheckMarioState
    cmp al, TILE_FIREBALL_CHAR
    je SetFireball  
    cmp al, TILE_GOOMBA
    je CheckGoombaState
    cmp al, TILE_GROUND
    je SetGround
    cmp al, TILE_BRICK
    je SetBrick
    cmp al, TILE_QUESTION
    je SetQuestion
    cmp al, TILE_PIPE_TOP
    je SetPipe
    cmp al, TILE_PIPE_BODY
    je SetPipe
    cmp al, TILE_COIN
    je SetCoin
    cmp al, TILE_FLAGPOLE
    je SetFlag
    cmp al, TILE_MAGNET
    je CheckMagnetState
    cmp al, TILE_CLOUD_CHAR
    je SetCloud
    cmp al, TILE_BOWSER_CHAR
    je SetBowser
    cmp al, TILE_LAVA_CHAR
    je SetLava
    
    jmp DoneColor

    CheckMarioState:
    cmp gameState, GAME_STATE_MENU
    je SetMenuText 
    cmp gameState, GAME_STATE_GAME_OVER
    je SetMenuText
    
    mov ebx, currentLevel
    cmp ebx, 2
    je MarioLevel2
    mov ebx, COLOR_MARIO
    jmp DoneColor
    MarioLevel2:
    mov ebx, FOREGROUND_GREEN OR FOREGROUND_INTENSITY OR COLOR_CASTLE_BG
    jmp DoneColor

    CheckGoombaState:
    cmp gameState, GAME_STATE_MENU
    je SetMenuText
    cmp gameState, GAME_STATE_GAME_OVER
    je SetMenuText
    
    mov ebx, currentLevel
    cmp ebx, 2
    je GoombaLevel2
    mov ebx, COLOR_GOOMBA
    jmp DoneColor
    GoombaLevel2:
    mov ebx, BACKGROUND_RED OR FOREGROUND_INTENSITY OR COLOR_CASTLE_BG
    jmp DoneColor

    CheckMagnetState:
    cmp gameState, GAME_STATE_MENU
    je SetMenuText
    cmp gameState, GAME_STATE_GAME_OVER
    je SetMenuText
    jmp SetMagnet

    SetGround:
    mov ebx, currentLevel
    cmp ebx, 2
    je GroundLevel2
    mov ebx, COLOR_GREEN_GROUND
    jmp DoneColor
    GroundLevel2:
    mov ebx, COLOR_CASTLE_GROUND
    jmp DoneColor

    SetCloud:
    mov ebx, COLOR_CLOUD
    jmp DoneColor

    SetBrick:
    mov ebx, COLOR_BRICK
    jmp DoneColor

    SetQuestion:
    mov ebx, COLOR_QUESTION_BLOCK
    jmp DoneColor

    SetPipe:
    cmp gameState, GAME_STATE_GAME_OVER
    je SetMenuText
    mov ebx, COLOR_PIPE
    jmp DoneColor

    SetCoin:
    mov ebx, currentLevel
    cmp ebx, 2
    je CoinLevel2
    mov ebx, COLOR_COIN_SKY
    jmp DoneColor
    CoinLevel2:
    mov ebx, FOREGROUND_RED OR FOREGROUND_GREEN OR FOREGROUND_INTENSITY OR COLOR_CASTLE_BG
    jmp DoneColor

    SetMenuText:
    mov ebx, COLOR_MENU_TEXT
    jmp DoneColor

    SetFlag:
    mov ebx, COLOR_FLAGPOLE
    jmp DoneColor

    SetMagnet:
    mov ebx, currentLevel
    cmp ebx, 2
    je MagnetLevel2
    mov ebx, COLOR_MAGNET
    jmp DoneColor
    MagnetLevel2:
    mov ebx, FOREGROUND_RED OR FOREGROUND_BLUE OR FOREGROUND_INTENSITY OR COLOR_CASTLE_BG
    jmp DoneColor

    SetInstructionColor:
    mov ebx, COLOR_INSTRUCTION_TEXT
    jmp DoneColor

    SetGameOverColor:
    mov ebx, FOREGROUND_RED OR FOREGROUND_GREEN OR FOREGROUND_BLUE OR FOREGROUND_INTENSITY OR COLOR_SKY_BG
    jmp DoneColor

    SetBowser:
    mov ebx, COLOR_BOWSER
    jmp DoneColor

    SetLava:
    mov ebx, COLOR_LAVA
    jmp DoneColor

    SetFireball:
    mov ebx, COLOR_FIREBALL
    jmp DoneColor

    DoneColor:
    mov eax, ebx
    pop ebx
    ret
GetColorForChar ENDP

ProcessModeSelectInput PROC
    INVOKE GetAsyncKeyState, VK_1
    test eax, 8000h
    jnz StartNewGame

    INVOKE GetAsyncKeyState, VK_2
    test eax, 8000h
    jnz ContinueGame
    ret

    StartNewGame:
    call ResetLevel
    mov gameState, GAME_STATE_INSTRUCTIONS
    
    mov edi, OFFSET lastFrameBuffer
    mov ecx, SCREEN_BUFFER_SIZE
    mov al, 0FFh
    rep stosb
    
    mov eax, 300 
    call Delay
    ret

    ContinueGame:
    call LoadGame
    cmp eax, 0      
    je LoadFail     
                    

    mov gameState, GAME_STATE_PLAYING
    call PlayLevelMusic

    mov edi, OFFSET lastFrameBuffer
    mov ecx, SCREEN_BUFFER_SIZE
    mov al, 0FFh
    rep stosb
    
    mov eax, 300 
    call Delay
    ret

    LoadFail:
    ret
ProcessModeSelectInput ENDP

RenderModeSelect PROC
    call ClearScreenBuffer
    mov ebx, 15             ; Row
    mov edx, 95             ; Col
    mov esi, OFFSET modeTitle
    call WriteStringDescriptionToBuffer
    mov ebx, 20
    mov edx, 90
    mov esi, OFFSET modeOpt1
    call WriteStringDescriptionToBuffer
    mov ebx, 22
    mov edx, 90
    mov esi, OFFSET modeOpt2
    call WriteStringDescriptionToBuffer
    mov ebx, 26
    mov edx, 82
    mov esi, OFFSET modeMsg
    call WriteStringDescriptionToBuffer
    call FlushScreenBuffer
    ret
RenderModeSelect ENDP

ProcessPauseInput PROC
    INVOKE GetAsyncKeyState, VK_1
    test eax, 8000h
    jnz ResumeGame

    INVOKE GetAsyncKeyState, VK_2
    test eax, 8000h
    jnz ExitToMenu
    ret

    ResumeGame:
    mov gameState, GAME_STATE_PLAYING

    call PlayLevelMusic
    
    mov edi, OFFSET lastFrameBuffer
    mov ecx, SCREEN_BUFFER_SIZE
    mov al, 0FFh
    rep stosb
    ret

    ExitToMenu:
    call SaveGame
    
    mov eax, currentLevel
    cmp eax, 2
    jne ExitLevel1
    
    mov currentLevel, 1
    mov valWorld, 1
    call InitializeLevels        
    
    ExitLevel1:
    mov gameState, GAME_STATE_MENU
    call PlayMenuMusic
    
    mov edi, OFFSET lastFrameBuffer
    mov ecx, SCREEN_BUFFER_SIZE
    mov al, 0FFh
    rep stosb
    ret
ProcessPauseInput ENDP

RenderPauseMenu PROC
    call ClearScreenBuffer
    call RenderLevel
    call RenderMario

    mov ebx, 20 ; Start Row
    mov ecx, 10 ; Number of rows
    
    PauseBoxLoop:
    push ecx
    mov edi, OFFSET screenBuffer
    mov eax, ebx
    imul eax, SCREEN_WIDTH
    add edi, eax
    add edi, 70 ; Start column
    
    mov ecx, 60 ; Box width
    mov al, TILE_BRICK
    rep stosb
    
    inc ebx
    pop ecx
    loop PauseBoxLoop

    mov ebx, 22 ; Row
    mov edx, 88 ; Column
    mov esi, OFFSET pauseTitle
    call WriteStringDescriptionToBuffer
    mov ebx, 25 ; Row
    mov edx, 85 ; Column
    mov esi, OFFSET pauseOpt1
    call WriteStringDescriptionToBuffer
    mov ebx, 27 ; Row
    mov edx, 85 ; Column
    mov esi, OFFSET pauseOpt2
    call WriteStringDescriptionToBuffer
    call FlushScreenBuffer
    ret
RenderPauseMenu ENDP

SaveGame PROC
    mov edx, OFFSET saveFilename
    call CreateOutputFile
    cmp eax, INVALID_HANDLE
    je SaveError
    mov fileHandle, eax

    mov eax, fileHandle
    mov edx, OFFSET valScore
    mov ecx, TYPE valScore
    call WriteToFile

    mov eax, fileHandle
    mov edx, OFFSET valCoins
    mov ecx, TYPE valCoins
    call WriteToFile

    mov eax, fileHandle
    mov edx, OFFSET valLives
    mov ecx, TYPE valLives
    call WriteToFile

    mov eax, fileHandle
    mov edx, OFFSET valWorld
    mov ecx, TYPE valWorld
    call WriteToFile

    mov eax, fileHandle
    mov edx, OFFSET valTime
    mov ecx, TYPE valTime
    call WriteToFile

    mov eax, fileHandle
    mov edx, OFFSET marioX
    mov ecx, TYPE marioX
    call WriteToFile

    mov eax, fileHandle
    mov edx, OFFSET marioY
    mov ecx, TYPE marioY
    call WriteToFile

    mov eax, fileHandle
    mov edx, OFFSET magnetActive
    mov ecx, TYPE magnetActive
    call WriteToFile

    mov eax, fileHandle
    mov edx, OFFSET magnetTimer
    mov ecx, TYPE magnetTimer
    call WriteToFile
    
    mov eax, fileHandle
    mov edx, OFFSET goombaArray
    mov ecx, 100
    call WriteToFile

    mov eax, fileHandle
    mov edx, OFFSET level1Map
    mov ecx, SCREEN_BUFFER_SIZE
    call WriteToFile

    mov eax, fileHandle
    call CloseFile

    SaveError:
    ret
SaveGame ENDP

LoadGame PROC
    mov edx, OFFSET saveFilename
    call OpenInputFile
    cmp eax, INVALID_HANDLE
    je LoadGameFailed
    mov fileHandle, eax

    mov eax, fileHandle
    mov edx, OFFSET valScore
    mov ecx, TYPE valScore
    call ReadFromFile

    mov eax, fileHandle
    mov edx, OFFSET valCoins
    mov ecx, TYPE valCoins
    call ReadFromFile

    mov eax, fileHandle
    mov edx, OFFSET valLives
    mov ecx, TYPE valLives
    call ReadFromFile

    mov eax, fileHandle
    mov edx, OFFSET valWorld
    mov ecx, TYPE valWorld
    call ReadFromFile
    
    mov eax, valWorld
    mov currentLevel, eax

    mov eax, fileHandle
    mov edx, OFFSET valTime
    mov ecx, TYPE valTime
    call ReadFromFile

    mov eax, fileHandle
    mov edx, OFFSET marioX
    mov ecx, TYPE marioX
    call ReadFromFile

    mov eax, fileHandle
    mov edx, OFFSET marioY
    mov ecx, TYPE marioY
    call ReadFromFile

    mov eax, fileHandle
    mov edx, OFFSET magnetActive
    mov ecx, TYPE magnetActive
    call ReadFromFile

    mov eax, fileHandle
    mov edx, OFFSET magnetTimer
    mov ecx, TYPE magnetTimer
    call ReadFromFile
    
    mov eax, fileHandle
    mov edx, OFFSET goombaArray
    mov ecx, 100
    call ReadFromFile

    mov eax, fileHandle
    mov edx, OFFSET level1Map
    mov ecx, SCREEN_BUFFER_SIZE
    call ReadFromFile

    mov eax, fileHandle
    call CloseFile

    mov marioVelX, 0
    mov marioVelY, 0
    mov BYTE PTR marioOnGround, 0

    mov eax, 1
    ret

    LoadGameFailed:
    mov eax, 0
    ret
LoadGame ENDP

ResetLevel PROC
    mov marioX, MARIO_START_X
    mov marioY, MARIO_START_Y
    mov marioVelX, 0
    mov marioVelY, 0
    mov BYTE PTR marioOnGround, 0
    mov BYTE PTR marioJump, 0
    
    mov valScore, 0
    mov valCoins, 0
    mov valTime, 400
    mov valLives, 3
    mov timerAccumulator, 0

    mov currentLevel, 1             
    mov valWorld, 1                 

    mov BYTE PTR timeStopActive, 0
    mov timeStopTimer, 0
    
    call InitializeLevels
    call InitializeGoombas
    
    ret
ResetLevel ENDP

END main