include Irvine32.inc
include macros.inc
includelib Winmm.lib

PlaySound PROTO,
        pszSound:PTR BYTE, 
        hmod:DWORD, 
        fdwSound:DWORD

.data

deviceConnect BYTE "DeviceConnect",0

    SND_ALIAS    DWORD 00010000h
    SND_RESOURCE DWORD 00040005h
    SND_FILENAME DWORD 00002000h

    gameOvertrack BYTE "gameoversound.wav",0
    file BYTE "gamemusic.wav",0
    explosion db "fireballsound.wav",0
    scoresound db "scoresound.wav",0

    ; Level layout

    walls BYTE " _____________________________________________________________________________ ", 0
          BYTE "|                                                                             |", 0
          BYTE "|                                                                             |", 0
          BYTE "|                                                                             |", 0
          BYTE "|                                                                             |", 0
          BYTE "|                                                                             |", 0
          BYTE "|                                                                             |", 0
          BYTE "|                                                                             |", 0
          BYTE "|                                                                             |", 0
          BYTE "|                                                                             |", 0
          BYTE "|                                    ---                                      |", 0
          BYTE "|                                   |   |                                     |", 0
          BYTE "|                                   |   |                                     |", 0
          BYTE "|                                   |   |                                     |", 0
          BYTE "|                                    ---                                      |", 0
          BYTE "|                                                                             |", 0
          BYTE "|                                                                             |", 0
          BYTE "|                                                                             |", 0
          BYTE "|                                                                             |", 0
          BYTE "|                                                                             |", 0
          BYTE "|                                                                             |", 0
          BYTE "|                                                                             |", 0
          BYTE "|                                                                             |", 0
          BYTE "|                                                                             |", 0
          BYTE "|_____________________________________________________________________________|", 0

instructionbox BYTE " _______________________________________________________________________________________ ", 0
              BYTE "|                                                                                       |", 0
              BYTE "|                                                                                       |", 0
              BYTE "|                           --------   OBJECTIVE:   --------                            |", 0
              BYTE "|                      Your goal in Zuma is to prevent the balls                        |", 0
              BYTE "|                     from reaching the end of the path by matching                     |", 0
              BYTE "|                     three or more balls of the same color. Shoot                      |", 0
              BYTE "|                     the balls to form a chain and clear the level                     |", 0
              BYTE "|                           before the chain reaches the end.                           |", 0
              BYTE "|                                                                                       |", 0
              BYTE "|                            --------   CONTROLS:   --------                            |", 0
              BYTE "|                                                                                       |", 0
              BYTE "|                                Q,W,E,D,C,X,Z,A to aim.                                |", 0
              BYTE "|                                  SPACEBAR to shoot.                                   |", 0
              BYTE "|                                                                                       |", 0
              BYTE "|                                                                                       |", 0
              BYTE "|                                      GOOD LUCK!                                       |", 0
              BYTE "|                                                                                       |", 0
              BYTE "|_______________________________________________________________________________________|", 0


a1 BYTE "                              (.)_(.)                               ",0
a2 BYTE "                           _ (   _   ) _                            ",0
a3 byte "                         / \\/`-----'\\/ \\                         ",0
a4 byte "                        __\\ ( (     ) ) /__                        ",0
a5 byte "                       )   /\\ \\._./ /\\   (                       ",0
a6 byte "                       )_/ /|\\   /|\\ \\_(                        ",0

a7 BYTE  "   ____________   ____   ____      ______  _______      _________   ",0
a8 BYTE  "  /           /  |    | |    |    |      \/       \    /   /\    \  ",0
a9 BYTE " /    /|     /   |    | |    |   /          /\     \  /   /  \    \ ", 0
a10 BYTE "|\____\|    |    |    | |    |  /     /\   / /\     ||    |  |    | ", 0
a11 BYTE  "| |   |/    |___ |    | |    | /     /\ \_/ / /    /||    |__|    | ",0
a12 BYTE " \|___/    /    ||    | |    ||     |  \|_|/ /    / ||    .--.    | ", 0
a13 BYTE "    /     /|    ||    | |    ||     |       |    |  ||    |  |    | ", 0
a14 BYTE "   |___________/||\___\_|____||\____\       |____|  /|____|  |____| ", 0
a15 BYTE "   |     |    | || |    |    || |    |      |    | / |    |  |    | ", 0
a16 BYTE "   |_____|____|/  \|____|____| \|____|      |____|/  |____|  |____| ", 0

m1 db "            ___..._      ",0
m2 db "       _,--'o    o ''-.  ",0
m3 db "     ,'.o .     o    o \ ",0
m4 db "   ,/:. . o   .     o .' ",0
m5 db "   |;.o  .  o   _..--'   ",0
m6 db "   `--:...-,-'""\        ",0
m7 db "           |:.  `.       ",0
m8 db "           l;.   l       ",0
m9 db "           `|:.   |      ",0
m10 db "            |:.   `.,    ",0
m11 db "           .l;.    j, ,  ",0
m12 db "        `. \`;:.   //,/  ",0
m13 db "         .\\)`;,|\'/(    ",0

mu1 db "      _...___,           ",0
mu2 db "  .-''  o     o'--,      ",0
mu3 db " /     o    o     .o.    ",0
mu4 db " '.     o   . o .  .:\   ",0
mu5 db "   '--.._   o  .  o. |   ",0
mu6 db "        /''-,-...:-`     ",0
mu7 db "       .`  .:|           ",0
mu8 db "       l   .;l           ",0
mu9 db "      |   .:|`           ",0
mu10 db "    ,.`   .:|            ",0
mu11 db "  , ,j    .;l.           ",0
mu12 db "  \\,\\   .:;`/          ",0
mu13 db "   )/)\|;,`)//.          ",0




n1 db " _______ .__   __. .___________. _______ .______         ____    ____  ______    __    __  .______         ",0
n2 db "|   ____||  \ |  | |           ||   ____||   _  \        \   \  /   / /  __  \  |  |  |  | |   _  \        ",0
n3 db "|  |__   |   \|  | `---|  |----`|  |__   |  |_)  |        \   \/   / |  |  |  | |  |  |  | |  |_)  |       ",0
n4 db "|   __|  |  . `  |     |  |     |   __|  |      /          \_    _/  |  |  |  | |  |  |  | |      /        ",0
n5 db "|  |____ |  |\   |     |  |     |  |____ |  |\  \----.       |  |    |  `--'  | |  `--'  | |  |\  \----.   ",0
n6 db "|_______||__| \__|     |__|     |_______|| _| `._____|       |__|     \______/   \______/  | _| `._____|   ",0
n7 db "                       .__   __.      ___      .___  ___.  _______  __                                     ",0
n8 db "                       |  \ |  |     /   \     |   \/   | |   ____||  |                                    ",0
n9 db "                       |   \|  |    /  ^  \    |  \  /  | |  |__   |  |                                    ",0
n10 db "                       |  . `  |   /  /_\  \   |  |\/|  | |   __|  |  |                                    ",0
n11 db "                       |  |\   |  /  _____  \  |  |  |  | |  |____ |__|                                    ",0
n12 db "                       |__| \__| /__/     \__\ |__|  |__| |_______|(__)                                    ",0

c1 db "      .--.                    .--.   ",0
c2 db "   .-(    ).              .-(    ).  ",0
c3 db "  (___.__)__)            (___.__)__) ",0
c4 db "                                     ",0
c5 db "      .--.        .--.        .--.   ",0
c6 db "   .-(    ).   .-(    ).   .-(    ). ",0
c7 db "  (___.__)__) (___.__)__) (___.__)__)",0
c8 db "                                     ",0
c9 db "             .--.                    ",0
c10 db "          .-(    ).                  ",0
c11 db "         (___.__)__)                 ",0
c12 db "    .--.                  .--.       ",0
c13 db " .-(    ).            .-(    ).      ",0
c14 db "(___.__)__)        (___.__)__)       ",0

                                                                                                           


ma1 db "  _____  _______            _____   _______    _____            __  __  ______ ",0
ma2 db " / ____||__   __|    /\    |  __ \ |__   __|  / ____|    /\    |  \/  ||  ____|",0
ma3 db "| (___     | |      /  \   | |__) |   | |    | |  __    /  \   | \  / || |__   ",0
ma4 db " \___ \    | |     / /\ \  |  _  /    | |    | | |_ |  / /\ \  | |\/| ||  __|  ",0
ma5 db " ____) |   | |    / ____ \ | | \ \    | |    | |__| | / ____ \ | |  | || |____ ",0
ma6 db "|_____/    |_|   /_/    \_\|_|  \_\   |_|     \_____|/_/    \_\|_|  |_||______|",0

mb1 db " _____  _   _   _____  _______  _____   _    _   _____  _______  _____   ____   _   _   _____ ",0
mb2 db "|_   _|| \ | | / ____||__   __||  __ \ | |  | | / ____||__   __||_   _| / __ \ | \ | | / ____|",0
mb3 db "  | |  |  \| || (___     | |   | |__) || |  | || |        | |     | |  | |  | ||  \| || (___  ",0
mb4 db "  | |  | . ` | \___ \    | |   |  _  / | |  | || |        | |     | |  | |  | || . ` | \___ \ ",0
mb5 db " _| |_ | |\  | ____) |   | |   | | \ \ | |__| || |____    | |    _| |_ | |__| || |\  | ____) |",0
mb6 db "|_____||_| \_||_____/    |_|   |_|  \_\ \____/  \_____|   |_|   |_____| \____/ |_| \_||_____/ ",0



p1 db ",-.----.                                                                         ",0
p2 db "\    /  \      ,---,                         .--.--.        ,---,.     ,---,     ",0
p3 db "|   :    \    '  .' \                ,--,   /  /    '.    ,'  .' |   .'  .' `\   ",0
p4 db "|   |  .\ :  /  ;    '.            ,'_ /|  |  :  /`. /  ,---.'   | ,---.'     \  ",0
p5 db ".   :  |: | :  :       \      .--. |  | :  ;  |  |--`   |   |   .' |   |  .`\  | ",0
p6 db "|   |   \ : :  |   /\   \   ,'_ /| :  . |  |  :  ;_     :   :  |-, :   : |  '  | ",0
p7 db "|   : .   / |  :  ' ;.   :  |  ' | |  . .   \  \    `.  :   |  ;/| |   ' '  ;  : ",0
p8 db ";   | |`-'  |  |  ;/  \   \ |  | ' |  | |    `----.   \ |   :   .' '   | ;  .  | ",0
p9 db "|   | ;     '  :  | \  \ ,' :  | | :  ' ;    __ \  \  | |   |  |-, |   | :  |  ' ",0
p10 db ":   ' |     |  |  '  '--'   |  ; ' |  | '   /  /`--'  / '   :  ;/| '   : | /  ;  ",0
p11 db ":   : :     |  :  :         :  | : ;  ; |  '--'.     /  |   |    \ |   | '` ,/   ",0
p12 db "|   | :     |  | ,'         '  :  `--'   \   `--'---'   |   :   .' ;   :  .'     ",0
p13 db "`---'.|     `--''           :  ,      .-./              |   | ,'   |   ,.'       ",0
p14 db "  `---`                      `--`----'                  `----'     '---'         ",0

g1 db "                  /\_                 ",0
g2 db "                  \__|=               ",0
g3 db"                 (    )               ",0
g4 db "                 __)(__               ",0
g5 db "           _____/      \\_____        ",0
g6 db "          |  _     ___   _   ||       ",0
g7 db "          | | \     |   | \  ||       ",0
g8 db "          | |  |    |   |  | ||       ",0
g9 db "          | |_/     |   |_/  ||       ",0
g10 db "          | | \     |   |    ||       ",0
g11 db "          | |  \    |   |    ||       ",0
g12 db "          | |   \. _|_. | .  ||       ",0
g13 db "          |                  ||       ",0
g14 db "          |     froggy       ||       ",0
g15 db "          |                  ||       ",0
g16 db "  *       | *   **    * **   |**    **",0
g17 db "   \)),.,,//.,(//,,..,,\||(,,.,\\,((//",0

g18 db "      ::::::::         :::          :::   :::       ::::::::::    ::::::::    :::     :::     ::::::::::     ::::::::: ",0
g19 db "    :+:    :+:      :+: :+:       :+:+: :+:+:      :+:          :+:    :+:   :+:     :+:     :+:            :+:    :+: ",0
g20 db "   +:+            +:+   +:+     +:+ +:+:+ +:+     +:+          +:+    +:+   +:+     +:+     +:+            +:+    +:+  ",0
g21 db "  :#:           +#++:++#++:    +#+  +:+  +#+     +#++:++#     +#+    +:+   +#+     +:+     +#++:++#       +#++:++#:    ",0
g22 db " +#+   +#+#    +#+     +#+    +#+       +#+     +#+          +#+    +#+    +#+   +#+      +#+            +#+    +#+    ",0
g23 db "#+#    #+#    #+#     #+#    #+#       #+#     #+#          #+#    #+#     #+#+#+#       #+#            #+#    #+#     ",0
g24 db "########     ###     ###    ###       ###     ##########    ########        ###         ##########     ###    ###      ",0




balls db "@", 0
;clearballs db "                        ",0

start_col db 20
start_row db 5
prev_col db 1
prev_row db 1

currentop dd 0


    ; Player sprite
    player_right BYTE "   ", 0
                 BYTE " O-", 0
                 BYTE "   ", 0

    player_left BYTE "   ", 0
                BYTE "-O ", 0
                BYTE "   ", 0

    player_up BYTE " | ", 0
              BYTE " O ", 0
              BYTE "   ", 0

    player_down BYTE "   ", 0
                BYTE " O ", 0
                BYTE " | ", 0

    player_upright BYTE "  /", 0
                   BYTE " O ", 0
                   BYTE "   ", 0

    player_upleft BYTE "\  ", 0
                  BYTE " O ", 0
                  BYTE "   ", 0

    player_downright BYTE "   ", 0
                     BYTE " O ", 0
                     BYTE "  \", 0

    player_downleft BYTE "   ", 0
                    BYTE " O ", 0
                    BYTE "/  ", 0

    ; Player's starting position (center)
    xPos db 56      ; Column (X)
    yPos db 15      ; Row (Y)

    xDir db 0
    yDir db 0

    ; Default character (initial direction)
    inputChar db 0
    direction db "d"

    ; Colors for the emitter and player
    color_red db 4       ; Red
    color_green db 2     ; Green
    color_yellow db 14   ; Yellow (for fire symbol)

    current_color db 4   ; Default player color (red)

    emitter_color1 db 2  ; Green
    emitter_color2 db 4  ; Red

    fire_color db 14     ; Fire symbol color (Yellow)

    ; Emitter properties
    emitter_symbol db "#"
    emitter_row db 0    ; Two rows above player (fixed row for emitter)
    emitter_col db 1    ; Starting column of the emitter

    ; Fire symbol properties (fired from player)
    fire_symbol db "*", 0
    fire_row db 0        ; Fire will be fired from the player's position
    fire_col db 0        ; Initial fire column will be set in the update logic

    ; Interface variables
    lives db 1          ; Player's lives
    levelInfo db 1
    
    ; Counter variables for loops
    counter1 db 0
    counter2 db 0

    playername db 20 dup(?)
    lengthplayername dd ?
    playerscore dd 0

    spaceforfile db " ",0

    scores db "highscore.txt",0
    filehandle dd ?

.code

FireBall PROC
    ; Fire a projectile from the player's current face direction

    mov dl, xPos      ; Fire column starts at the player's X position
    mov dh, yPos      ; Fire row starts at the player's Y position

    mov fire_col, dl  ; Save the fire column position
    mov fire_row, dh  ; Save the fire row position

    mov al, direction
    cmp al, "w"
    je fire_up

    cmp al, "x"
    je fire_down

    cmp al, "a"
    je fire_left

    cmp al, "d"
    je fire_right

    cmp al, "q"
    je fire_upleft

    cmp al, "e"
    je fire_upright

    cmp al, "z"
    je fire_downleft

    cmp al, "c"
    je fire_downright

    jmp end_fire

fire_up:
    mov fire_row, 14         ; Move fire position upwards
    mov fire_col, 57         ; Center fire position
    mov xDir, 0
    mov yDir, -1
    jmp fire_loop

fire_down:
    mov fire_row, 18         ; Move fire position downwards
    mov fire_col, 57         ; Center fire position
    mov xDir, 0
    mov yDir, 1
    jmp fire_loop

fire_left:
    mov fire_col, 55         ; Move fire position leftwards
    mov fire_row, 16         ; Center fire position
    mov xDir, -1
    mov yDir, 0
    jmp fire_loop

fire_right:
    mov fire_col, 59         ; Move fire position rightwards
    mov fire_row, 16         ; Center fire position
    mov xDir, 1
    mov yDir, 0
    jmp fire_loop

fire_upleft:
    mov fire_row, 14         ; Move fire position upwards
    mov fire_col, 55         ; Move fire position leftwards
    mov xDir, -1
    mov yDir, -1
    jmp fire_loop

fire_upright:
    mov fire_row, 14         ; Move fire position upwards
    mov fire_col, 59         ; Move fire position rightwards
    mov xDir, 1
    mov yDir, -1
    jmp fire_loop

fire_downleft:
    mov fire_row, 18         ; Move fire position downwards
    mov fire_col, 55         ; Move fire position leftwards
    mov xDir, -1
    mov yDir, 1
    jmp fire_loop

fire_downright:
    mov fire_row, 18         ; Move fire position downwards
    mov fire_col, 59         ; Move fire position rightwards
    mov xDir, 1
    mov yDir, 1
    jmp fire_loop

fire_loop:
    ; Initialise fire position
    mov dl, fire_col
    mov dh, fire_row
    call GoToXY

    ; Loop to move the fireball in the current direction
    L1:

        ; Check if fireball's position matches start_col and start_row
        cmp dl, start_col
        jne check_row
        cmp dh, start_row
        jne check_row
        mov eax, playerscore  ; Load current score into eax
        add eax, 100          ; Increment by 100
        mov playerscore, eax  ; Store updated score back
        INVOKE PlaySound, OFFSET scoresound, NULL, 1

        mov dl,26
	    mov dh,2
	    call Gotoxy
	    mov eax, Blue + (black * 16)
	    call SetTextColor
	    mov eax, playerscore
	    call WriteDec

        mov eax, white + (black * 16)
	    call SetTextColor

        jmp end_fire

    check_row:
        ; Ensure fire stays within the bounds of the emitter wall
        cmp dl, 20            ; Left wall boundary
        jle end_fire

        cmp dl, 96            ; Right wall boundary
        jge end_fire

        cmp dh, 5             ; Upper wall boundary
        jle end_fire

        cmp dh, 27            ; Lower wall boundary
        jge end_fire

        ; Print the fire symbol at the current position
        movzx eax, fire_color    ; Set fire color
        call SetTextColor

        add dl, xDir
        add dh, yDir
        call Gotoxy

        mWrite "*"

        ; Continue moving fire in the current direction (recursive)
        mov eax, 50
        call Delay

        ; Erase the fire before redrawing it
        call GoToXY
        mWrite " "

        jmp L1

    end_fire:
        mov dx, 0
        call GoToXY

    ret
FireBall ENDP


DrawWall PROC
	call clrscr

    mov eax, White + (black * 16)
	call SetTextColor

    mov dl,19
	mov dh,2
	call Gotoxy
	mWrite <"Score: ">
	mov eax, Blue + (black * 16)
	call SetTextColor
	mov eax, playerscore
	call WriteDec

    mov eax, White + (black * 16)
	call SetTextColor

	mov dl,90
	mov dh,2
	call Gotoxy
	mWrite <"Lives: ">
	mov eax, Red + (black * 16)
	call SetTextColor
	mov al, lives
	call WriteDec

	mov eax, white + (black * 16)
	call SetTextColor

	mov dl,55
	mov dh,2
	call Gotoxy

	mWrite "LEVEL " 
	mov al, levelInfo
	call WriteDec

	mov eax, lightcyan + (black*16)
	call SetTextColor

	mov dl, 19
	mov dh, 4
	call Gotoxy

	mov esi, offset walls

	mov counter1, 50
	mov counter2, 80
	movzx ecx, counter1
	printcolumn:
		mov counter1, cl
		movzx ecx, counter2
		printrow:
			mov eax, [esi]
			call WriteChar
            
			inc esi
		loop printrow
		
        dec counter1
		movzx ecx, counter1

		mov dl, 19
		inc dh
		call Gotoxy
	loop printcolumn

	ret
DrawWall ENDP

drawtitlescreen PROC

    ; set color for the art
    mov eax, green + (black * 16)
    call SetTextColor
    mov esi, offset a1
    mov ecx, 16
    mov ebx, 4

    printloop:

    cmp ecx, 10
    jne next
     mov eax, yellow + (black * 16)
    call SetTextColor

    next:
    mov dl, 27  
    mov dh, bl     
    call Gotoxy

    ; print each line of the art
    mov edx, esi
    call writestring

    add esi, sizeof a1
    inc ebx

    loop printloop

    mov eax, red + (black * 16)
    call SetTextColor
    mov esi, offset m1
    mov ecx, 13
    mov ebx, 8

    printshroom1:

    cmp ecx, 7
    jne j1
     mov eax, white + (black * 16)
    call SetTextColor
    j1:
    cmp ecx, 2
    jne skip
     mov eax, green + (black * 16)
    call SetTextColor

    skip:
    mov dl, 1  
    mov dh, bl     
    call Gotoxy

    ; print each line of the art
    mov edx, esi
    call writestring

    add esi, sizeof m1
    inc ebx

    loop printshroom1

    mov eax, red + (black * 16)
    call SetTextColor
    mov esi, offset mu1
    mov ecx, 13
    mov ebx, 8

    printshroom2:

    cmp ecx, 7
    jne j2
    mov eax, white + (black * 16)
    call SetTextColor
    j2:
    cmp ecx, 2
    jne skip2
     mov eax, green + (black * 16)
    call SetTextColor

    skip2:
    mov dl, 94  
    mov dh, bl     
    call Gotoxy

    ; print each line of the art
    mov edx, esi
    call writestring

    add esi, sizeof mu1
    inc ebx

    loop printshroom2
    

    mov dl, 43 
    
    add ebx, 3
    mov dh, 23

    call gotoxy

    call waitmsg

    mov eax, white + (black * 16)
    call SetTextColor
       

    ret
drawtitlescreen ENDP



usernameinput PROC

call clrscr


 ; set color for the art
    mov eax, yellow + (black * 16)
    call SetTextColor
    mov esi, offset n1
    mov ecx, 12
    mov ebx, 2

    nameartloop:

    mov dl, 10  
    mov dh, bl     
    call Gotoxy

    ; print each line of the art
    mov edx, esi
    call writestring

    add esi, sizeof n1
    inc ebx

    loop nameartloop

     ; set color for the art
    mov eax, cyan + (black * 16)
    call SetTextColor
    mov esi, offset c1
    mov ecx, 14
    mov ebx, 15

    cloud1:

    mov dl, 1  
    mov dh, bl     
    call Gotoxy

    ; print each line of the art
    mov edx, esi
    call writestring

    add esi, sizeof c1
    inc ebx

    loop cloud1


    mov eax, cyan + (black * 16)
    call SetTextColor
    mov esi, offset c1
    mov ecx, 14
    mov ebx, 15

    cloud2:

    mov dl, 80  
    mov dh, bl     
    call Gotoxy

    ; print each line of the art
    mov edx, esi
    call writestring

    add esi, sizeof c1
    inc ebx

    loop cloud2

mov dh, 19
mov dl, 50

call gotoxy

mreadstring playername

mov lengthplayername, eax

mov edx, offset scores
call createoutputfile
mov filehandle, eax
jc err

call closefile
jmp next

err: 
mwrite "Error with saving player name!"

next:

mov dl, 40
mov dh, 25

call gotoxy

mov eax, green + (black * 16)
call SetTextColor
call waitmsg

;maybe add a functionality to choose levels later by 
;reading names ki file and looking at score

ret


usernameinput endp

menuscreen PROC

call clrscr 

    ; set color for the art
    mov eax, lightmagenta + (black * 16)
    call SetTextColor

    mov esi, offset ma1
    mov ecx, 6
    mov ebx, 6

    printop1:

    mov dl, 21  
    mov dh, bl     
    call Gotoxy


    ; print each line of the art
    mov edx, esi
    call writestring

    add esi, sizeof ma1
    inc ebx

    loop printop1

    ; set color for the art
    mov eax, magenta + (black * 16)
    call SetTextColor

    mov esi, offset mb1
    mov ecx, 6
    mov ebx, 14

    printop2:


    mov dl, 12  
    mov dh, bl     
    call Gotoxy


    ; print each line of the art
    mov edx, esi
    call writestring

    add esi, sizeof mb1
    inc ebx

    loop printop2
    
    checkoption:

    mov dh, 25
    mov dl, 50
    call gotoxy
    mwrite "          "

    mov dh, 25
    mov dl, 30
    call gotoxy

    mov eax, yellow + (black * 16)
    call SetTextColor

    mwrite "Enter option (1/2): "
    call readint
    mov currentop, eax

    mov ecx, currentop

    cmp ecx, 1
    jne checkop2
    jmp endofmenu

    checkop2:
    cmp ecx, 2
    jne checkoption
    call instructionscreen
    call menuscreen

    endofmenu:
    ret

menuscreen endp

instructionscreen PROC
call clrscr

; set color for the art
    mov eax, red + (black * 16)
    call SetTextColor
    mov esi, offset mb1
    mov ecx, 6
    mov ebx, 2

    printloop:

    cmp ecx, 5
    jne next

    next:
    mov dl, 12  
    mov dh, bl     
    call Gotoxy

    ; print each line of the art
    mov edx, esi
    call writestring

    add esi, sizeof mb1
    inc ebx

    loop printloop

     ; set color for the art
    mov eax, lightred + (black * 16)
    call SetTextColor
    mov esi, offset instructionbox
    mov ecx, 19
    mov ebx, 10

    boxloop:

    mov dl, 15  
    mov dh, bl     
    call Gotoxy

    ; print each line of the art
    mov edx, esi
    call writestring

    add esi, sizeof instructionbox
    inc ebx

    loop boxloop

    mov dh, 9
    mov dl, 45
    call gotoxy

    mov eax, yellow + (black * 16)
    call SetTextColor

    call waitmsg
    ret

instructionscreen endp

pausescreen PROC

call clrscr

; set color for the art
    mov eax, yellow + (black * 16)
    call SetTextColor
    mov esi, offset p1
    mov ecx, 14
    mov ebx, 4

    printloop:

    cmp ecx, 5
    jne next

    next:
    mov dl, 20  
    mov dh, bl     
    call Gotoxy

    ; print each line of the art
    mov edx, esi
    call writestring

    add esi, sizeof p1
    inc ebx

    loop printloop

    mov dl, 43 
    
    add ebx, 3
    mov dh, bl

    call gotoxy

    mov eax, white + (black * 16)
    call SetTextColor

    call waitmsg

call initialisescreen

ret

pausescreen ENDP

writescoresinfile PROC

    mov edx, offset scores
    call createoutputfile

    mov eax, filehandle
    jc writeError        
    
    mov edx, offset playername
    mov ecx, lengthplayername
    call writetofile
    jc writeError

    mov edx, offset spaceforfile
    mov ecx, 1
    call writetofile
    jc writeError

    mov edx, offset playerscore
    mov ecx, lengthof playerscore
    call writetofile
    jc writeError

    mov edx, offset spaceforfile
    mov ecx, 1
    call writetofile
    jc writeError

    mov edx, offset levelinfo
    mov ecx, lengthof levelinfo
    call writetofile
    jc writeError
    
    call closefile
    jmp writeSuccess       

writeError:
    mwrite "Error writing to highscore.txt!"  
    ret

writeSuccess:
    ret

writescoresinfile ENDP

gameoverscreen PROC

call writescoresinfile

call clrscr
; set color for the art
    mov eax, gray + (black * 16)
    call SetTextColor
    mov esi, offset g1
    mov ecx, 17
    mov ebx, 1

    printgrave:

    cmp ecx, 2
    jne printgravenext
    mov eax, green + (black * 16)
    call SetTextColor

    printgravenext:
    mov dl, 35  
    mov dh, bl     
    call Gotoxy

    ; print each line of the art
    mov edx, esi
    call writestring

    add esi, sizeof g1
    inc ebx

    loop printgrave

; set color for the art
    mov eax, red + (black * 16)
    call SetTextColor
    mov esi, offset g18
    mov ecx, 7
    add ebx,2

    printgameover:

    mov dl, 2  
    mov dh, bl     
    call Gotoxy

    ; print each line of the art
    mov edx, esi
    call writestring

    add esi, sizeof g18
    inc ebx

    loop printgameover


    mov dl, 43 
    mov dh, 29

    call gotoxy

    mov eax, white + (black * 16)
    call SetTextColor

    call waitmsg


ret

gameoverscreen ENDP

PrintPlayer PROC
    mov eax, cyan + (black * 16)
    call SetTextColor

    mov al, direction
    cmp al, "w"
    je print_up

    cmp al, "x"
    je print_down

    cmp al, "a"
    je print_left

    cmp al, "d"
    je print_right

    cmp al, "q"
    je print_upleft

    cmp al, "e"
    je print_upright

    cmp al, "z"
    je print_downleft

    cmp al, "c"
    je print_downright

    ret

    print_up:
        mov esi, offset player_up
        jmp print

    print_down:
        mov esi, offset player_down
        jmp print

    print_left:
        mov esi, offset player_left
        jmp print

    print_right:
        mov esi, offset player_right
        jmp print

    print_upleft:
        mov esi, offset player_upleft
        jmp print

    print_upright:
        mov esi, offset player_upright
        jmp print

    print_downleft:
        mov esi, offset player_downleft
        jmp print

    print_downright:
        mov esi, offset player_downright
        jmp print

    print:
    mov dl, xPos
    mov dh, yPos
    call GoToXY

    mov counter1, 3
	mov counter2, 4
	movzx ecx, counter1
	printcolumn:
		mov counter1, cl
		movzx ecx, counter2
		printrow:
			mov eax, [esi]
			call WriteChar
            
			inc esi
		loop printrow

		movzx ecx, counter1

		mov dl, xPos
		inc dh
		call Gotoxy
	loop printcolumn
    
ret
PrintPlayer ENDP

moveballs proc

    ; Initialise fire position
    mov al, start_col 
    mov bl, start_row

    cmp al, 20
    jne ballmovement
    cmp bl, 6
    jne ballmovement

    dec lives

    mov dl,97
	mov dh,2
	call Gotoxy
	mov eax, Red + (black * 16)
	call SetTextColor
	mov al, lives
	call WriteDec

    ballmovement:
    
    mov dl, prev_col 
    mov dh, prev_row
    call GoToXY

    mwrite " "

    mov dl, start_col 
    mov dh, start_row
    call GoToXY

    ; Print the fire symbol at the current position
        movzx eax, fire_color    ; Set fire color
        call SetTextColor
        mov edx, offset balls
        call writestring

        mov dl, start_col
        mov dh, start_row

        mov prev_col, dl
        mov prev_row, dh

        cmp dl, 96
        je movedown

        
        cmp dh, 5
        je moveright

        cmp dh, 27
        je moveleft

        cmp dl, 20
        je moveup

        jmp endpr

        movedown:

        cmp dh, 27
        je moveleft

        inc start_row
        jmp endpr

        moveright:
        inc start_col
        jmp endpr

        moveleft:

        cmp dl, 20
        je moveup

        dec start_col
        jmp endpr

        moveup:
        dec start_row
        jmp endpr

        endpr:
        ret

moveballs endp

MovePlayer PROC
 

    mov dx, 0
    call GoToXY

    checkInput:

    mov ecx, 0
    mov cl, lives
    cmp ecx, 0
    je gameover

    mov eax, 5
    call Delay

    ; Check for key press
    mov eax, 0
    call ReadKey
    mov inputChar, al

    cmp inputChar, VK_SPACE
    je shoot

    ;cmp inputChar, VK_ESCAPE
    ;je paused

    cmp inputChar, "w"
    je move

    cmp inputChar, "a"
    je move

    cmp inputChar, "x"
    je move

    cmp inputChar, "d"
    je move

    cmp inputChar, "q"
    je move

    cmp inputChar, "e"
    je move

    cmp inputChar, "z"
    je move

    cmp inputChar, "c"
    je move

    ; if character is invalid, check for a new keypress
    jmp checkInput

    move:
        mov al, inputChar
        mov direction, al
        jmp chosen

    paused:
        ;call pausescreen
        ; call your pause menu here... once you make it. for now, this will exit the game.
        jmp chosen
        
    shoot:
        INVOKE PlaySound, OFFSET explosion, NULL, 1
        call FireBall

    chosen:
        call moveballs
        call PrintPlayer
        call MovePlayer

    gameover:        

    ret

MovePlayer ENDP

InitialiseScreen PROC
    ; Draw the level layout at the start
    call DrawWall

    ; Set the initial player cannon position
    call PrintPlayer

    ret
InitialiseScreen ENDP

main PROC
    call drawtitlescreen
    call usernameinput
    call menuscreen


    ; Initialize screen and emitter
    call InitialiseScreen

    ; Call Player Cannon movement function(this function is recursive, and will repeat until the game is either won or lost)
    call MovePlayer

    INVOKE PlaySound, OFFSET gameOvertrack, NULL, 1
    call gameoverscreen

    exit
main ENDP
END main
