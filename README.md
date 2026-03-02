# zle-shell-replace
A little convenience function for implementing simple but limited completion in zsh. *Let's you use zle for completion without needing to understanding or read the documentation*. Run a command on the current input and replace it with something else


Zsh gives [you programmatic control over the prompt](https://zsh.sourceforge.io/Doc/Release/Zsh-Line-Editor.html), letting you do all sort of clever things like completion - however it is a little involved. This wrapper deals with the simple case where you want to run a command replace the current like

## Motivation
I wanted to use an LLM for completion of the current learn. The existing tools did not do what I wanted, rather than writing yet another tool, I decided to use the unix approach and right a simple general tool for this.

## Caveats
`zle` gives you control over the location of the cursor on the line. This adds quite a lot of complexity so we don't handle it. The normal case will be your cursor at the end of the line.

## Installation
You can installzle-shell-repalce easily with `zinit`. If you don't want to use zinit you can pull the code.

`zinit light talwrii/zle-shell-replace`

## Usage
Create a widget call `reverse` which reverses the current line:

`zle-shell-replace reverse rev`

You can then call this with `Alt-x reverse` or bind it with `bindkey ^B reverse`


## About me
I am @readwithai. I make toosl for reading and agency with and without AI and Obsidian.
I also produce a stream of productivity tools like this as part of my work. If this is interesitng you might like to follow me on github or X.
