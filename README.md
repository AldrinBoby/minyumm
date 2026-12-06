# Minyumm
-------
![banner](screenshots/banner.png)
## what is it:
Minyumm is a 2d platformer game with multiple mini levels.
## what does it do:
It gives YOU HAPPINESS!!!
The goal of the game is to defeat the boss, to reach there you have to avoid traps

# RUN THE PROJECT
---------------
## to play the game
1. go to [itch.io](https://aldrinboby.itch.io/minyumm)
2. click play to play in browser
3. or download for windows or linux.

## to clone the repo
1. make sure git is installed
2. open a terminal and run
```sh
git clone https://github.com/AldrinBoby/minyumm.git
```
##To import in godot
1. open godot
2. find the loction of the cloned repo 
3. click on the project.godot file
4. click on import and edit



# Tech Stack
-----------
Godot 4.7.2 was used to make the project, i used gdscript for programming the project.
I used kritha to make the art in [click to see](https://github.com/AldrinBoby/minyumm/tree/main/resources/assets/art%20by%20myself)

# History of making it
---------------------
## inspiration
After going to haven i really wanted to explore godot more and make cool games. 
I was planning to make a platformer because it is less complex.
## how it was made
while building it if i get stuck somewhere i search for tutorial and ask ai my doubts(i have never just copy pasted from ai, i ask a doubt and i learn from the response and impliment it my own way).
# problems i had to face
![plat](screenshots/falling_platforms.png)
one problem was to make the falling platform, so i wanted the platform to fall when the player stood on it, i made the animation but when i instantiate it to the lvl the animation was playing in the middle of the editor. i tried a lot of ways to fix it but i couldnt, finally i decided to make it local and did the 3 platforms seperatly so it took more time than normally needed for a professional.

![boss](screenshots/boss1.png)
other problem was to figure out how the player attack would affect the skeleton bosses 
and also how the boss attack affect player.
i used this a lot for implimenting that
    if global_position.distance_to(player.global_position) <= 100:
		playerinrange=true
	else:
		playerinrange=false
## about art by me
The in the folder [click to see](https://github.com/AldrinBoby/minyumm/tree/main/resources/assets/art%20by%20myself)
is all made by myself in kritha

# Screenshots
------------
![s](screenshots/title_screen.png)
![s](screenshots/thumbnail.png)
![s](screenshots/level_select.png)
i made this lvl selct scene bg

# AI disclosure
-------------
i used ai  for asking doubts but i wrote the code myself, like i plan the logic behind code and if i cant figure out i look tutorials or ask ai for doubts.
(i have never just copy pasted from ai, i ask a doubt and i learn from the response and impliment it my own way)

credits to the assets-
=====================
*Player sprites by Ozzbit Games
