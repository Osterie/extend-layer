#Requires AutoHotkey v2.0

; |---------------------------------------------------|
; |------------------ TO-DO LIST ---------------------|
; |---------------------------------------------------|

; ------------ Feature -------------

    ; --- Actions ---
 
    ; TODO make easter egg section for fun actions? like the "make an action which moves the mouse to the rhytym of the sound playing (or something cool)" action.

    ; TODO shortcut to hide trayicon.

    ; TODO create hotkey for jumping like 5-10 lines up/down

    ; TODO create a hotkey which enables a sort of drawing program. The keyboard wont do as the keyboard normally does, same for mouse. 
    ; Instead of typing and clicking stuff, moving with mouse. THese will be used to Draw and Write on the screen! Also make it possible to highlight stuff. Can create a toolbar at the top for switching between normal mouse/controls, drawing, highlighting, writing text... Shapes?

    ; TODO hide icon on taskbar (sorta yeye)
    ; https://www.autohotkey.com/docs/v2/lib/DllCall.htm#ExTaskbar
    
    ; TODO Ability to hide cursor. (toggle? or hide and show again when moving mouse?) Useful since mouse somtimes dose not hide when watching videos and such.
    ; TODO hide cursor:
    ; https://www.autohotkey.com/docs/v2/lib/DllCall.htm#ExHideCursor
    
    ; TODO make an action which moves the mouse to the rhytym of the sound playing (or something cool)

    ; TODO add a "What does ___ do?" action, which opens a popup where the user can give an input key, For example "i" and get its output, for example "Up arrow".

    ; TODO hold fn to drag any window with mouse from anywhere on window.

    ; TODO have a hotkey which sends a given key(or hotkey) after a given delay.

    ; TODO add hotkey for creating tab to the right in chrome

    ; TODO add hotkey to change background image on computer... could be random image from given folder, or a specific image, or a random image from the internet somewhere, a random color...

    ; TODO create a quick volume changer to change volume of different apps.
    ; TODO change volume of app for x minutes?

    ; TODO create a hotkey to show a simple dropdown menu where the user can change to another user profile, which changes the settings for the script, like which keys do what, and so on...

    ; !TODO add a spam class, which takes an input and can spam it at a given interval, and stopped at the press of a button obv.
    
    ; TODO if i find out how to change brightness of keyboard, make it say morse or do coool stuff...

    ; TODO Could make it possible to write anywhere on screen.

    ; TODO keep pc awake hotkey.

    ;? TODO checkout: https://github.com/GorvGoyl/Autohotkey-Scripts-Windows/blob/master/ctrl_caps_as_case_change.ahk
    ;? link about goes to script which can set text to uppercase, lowercase and more

    ;? TODO checkout: https://github.com/GorvGoyl/Autohotkey-Scripts-Windows/blob/master/in-line-calculator/in-line%20calculator.ahk
    ;? could use calculator anywehre with script above. 

    ; TODO? a shortcut, which when enabled reads whatever the user is writing, and when they hit enter, it is searched for in the browser

    ;! checkout: https://github.com/GorvGoyl/Autohotkey-Scripts-Windows/blob/master/move-inactive-window-alt-leftclick/MoveInactiveWin.ahk
    ;! move window without activating it. so the window can be moved from anywhere, without being activated

    ;! checkout: https://www.autohotkey.com/docs/v1/scripts/#EasyWindowDrag 
    ;! move a window from anywhere, can be combined with "move window without activating it" so the window can be moved from anywhere, without being activated

    ; !Add a shortcut to copy a piece of the screen and have it as a moveable image

    ; TODO* Make a function/class or something to find and navigate to an open chrome tab. Open a dialog box or something, write the name of / partial name of the tab you
    ; TODO* want to go to, then each tab is checked if it contains the name given and so on.

    ; TODO: keep awake for a while, like 30min can be changed in settings 

    ; TODO* able to restart a wireless router? check here and search: https://github.com/shajul/Autohotkey/blob/master/Scriplets/Wireless_Router_Restart.ahk

    ; TODO: connect/disconnect airpods,
    
    ; TODO: enable/disable bluetooth, wifi, airplane mode, and so on.

    ; TODO when unaturorized use is detected, store the time of the last detection, gps position, and a screenshot of the screen. Store to a file in onedrive and perhaps github, but only on github if password and such not available?



    ; ---- Keyboard Overlay ----
    
    ; TODO? make it possible to easily create more or remove shortcuts for keyboard overlays, a simple gui/menu to add/remove filepaths/text, 

    ; TODO add own tab for keyboard overlays

    ; TODO! to create the keyboard overlays, make the user tell what keyboard layout they use. Present the user som presets, which they can choose between
    ; (different keyboard for different languages, different keyboard sizes, different keyboard layouts...) and then create the keyboard overlay based on that.
    ; Need to store the users keyboard layout in a file, so that it can be read when the script is started.
    ; Then the keyboard overlays are created based on the keyboard layout chosen by the user. switch the from keys, to be the to keys.



    ; --- Action settings ---

    ; TODO in action settings tab, can add an invisible (or not invisible) edit button which when clicked edits the selected setting, so that the user can use keyboard navigation



    ; ---- GUI ----

    ; TODO! in the KeyCombo/Action table for Keyboard layers, maybe action should use friendly name with parameters instead of class.method(parameters) format.

    ; TODO! when selecting Set Hotkey, the "simple hotkey crafting" input should be focused, so user can input hotkey. Currently a checkbox is focused.
    
    ; TODO! add search bar, perhaps use categoreis? for hotkey actions

    ; TODO! can change font color, add a border, change background color, or SOMETHING when a user focuese a controll, which would make it easier for keyboard navigation.

    ; TODO! support copy, cut, paste for hotkeys, so it is easy to move a hotkey to another layer.
    ; probably can be implemented with buttons in the gui, which can be clicked to copy, cut, paste, hotkeys.

    ; TODO? add functionality to change the font sizes? so that people with bad eyesight can see the text better.

    ; TODO? fix parameter info not having enough space to fit contents

    ; TODO? add tooltips(can have those info symbols everyone uses) for parts of the gui, like the "any", shift, alt and so on modifiers. Hover over to get a good descpritpion

    ; TODO add color blind mode themes.

    ; TODO Ability to sort the shortcuts into groups, for example navigation, vscode, etc. (in GUI)

    ; TODO when exporting a profile to a location with a folder of the same name, ask the user if they want to replace it. Also if possible make it so user can choose profile name...

    ; TODO add ability to search for functionality in the gui, and then can quick jump to it?



    ; ----- README -----

    ; TODO in README, add tooltips to links


    ; ---- Other ----

    ; TODO change cursor to loading cursor for creating backup, updating etc.

    ; TODO add a "Default" profile in preset profiles? can be same as another one, but name it Default. 


    ; TODO! can create a cheat sheet. which shows a gui with all the set hotkeys, and what they do. This can be shown with a hotkey, and hidden with the same hotkey.
    
    ; TODO Ability to set a when condition for shortcuts, for example when in google chrome, when in vscode etc.

    ; TODO! perhaps the singleton pattern can be used for an object registry sort of class which, in each action class creates an object to be used for the object registry. 
    ; And the "action" superclass can take arguments for action name, friendly name, and so on. Also methods must take this stuff....

    ; TODO! this is in ahk v1, but is used to change taskbar colors and such. Perhaps can be used for
    ; showing which layer is active, or for showing if capslock is on or off, or for showing if the script is running or not.
    ; a lot of possibilities...
    ; https://github.com/jNizM/AHK_TaskBar_SetAttr/blob/master/scr/TaskBar_SetAttr.ahk

    ; TODO Have a hotkey/key which is excecuted if a loud enough sound is caught by the mic.

    ; TODO? make it possible for the user to add own ahk scripts to the program, and then use them as functions or similiar. 

    ; TODO! make it possible to add hotstrings.
    ; This hotstring replaces "]d" with the current date and time via the statement below.
    ; :*:]d::{
    ;     Send(FormatTime(, "d.M.yyyy"))  ; It will look like 13.7.2005
    ; }

    ; TODO create a nice gui for user to create their own scripts. This is probably pretty hard, since i need to create an instance of the class they create and store it...

    ; TODO? to help the user learn how to use the script, a ghost keyboard should be made. All actions could have a short name, and when the key on the ghostkeyboard was hovered a description could be shown

    ; TODO in objects.json or whatever, add a "Optional" field to parameters, which says if the parameter is optional or not.

    ; !TODO make it possible for user to create macros, use the macro creater you have worked on to do this maybe

    ; TODO; perhaps powershell scripts should be in assets, or maybe they should be in the script itself, since you can run powershell scripts directrly from ahk...


; -------------- Bug ---------------

; TODO bug when sendkeyboardinput is active, sometimes cannot change layer or anything. Find the cause and fix it.


; TODO: make sure that the same hotkey is not used for multiple functions.
; this can be made exceptions for if the same hotkey is used for different keyboard layers.
; It would be possible to have classes as arguments....

; TODO move mouse to center of screen not always moving to center of screen.


; --------------- IMPROVEMENTS ---------------

; TODO close tabs to the right, maybe move cursor to middle of screen also? or move away from taskbar if needed?

; TODO? for the hide screen, tabs, window, they should toggle showing/hiding screen, tabs, window...
; TODO? for the hide screen, Show battery percentage on screen hide, can be combined with keep pc awake to see when pc is done charging

; *Make a method in monitor class for adding a transparent black layer over the screen, to be used as a screen dimmer.

; TODO auto clicker CPS should not be in ClassObjects, isntead be a parameter for the different auto clicker methods. 


; ---- IDK ----

; TODO in README, in the keyboard overlays shown in the readme, perhaps fade the original keys? confusing...
; TODO check how long since last bootup for the computer. If it was not long ago then do not run the script? only the gui. then prompt the user if they want to run the script? to ensure the script (for some reason) does not block computer input or make evertyhing unusable for user.
; TODO Set a max volum cap.
; TODO; powershell is slow. is there an alternative? can it be made faster? can it be used without opening the terminal view at all?



; TODO the user will be able to manipulate the .ini file, in case they mess up and ruin everything, at startup should also check if the ini file exists, and create it if not, check if there is a backup and run that first, then create the defualt ini file.
; they should be able to reset the .ini file to default settings.
; alternatively, the ini file should have a backup, which can be reverted to, and not directly changed by the user! 


; Check this out.
; https://github.com/Drugoy/Autohotkey-scripts-.ahk





; !add a priority rating for all the todos, using !, ?, and *

; ! TODO add detection for clicking icons on the taskbar, since i would never do such a thing. If such an instance is detected, a dump file containing information about all the events which have recently occured should be created.
; ! When clicked, a dump file or just a gui popup should be created and the computer must lock itself. The dump file should contain information about all the events which have recently occured, such as mouse clicks, key presses, and so on.
; ! information to include: time clicked


; !Future, for other users or just for good practice, make the script more easily understandable and learnable for others.
; !do this by creating a meny or gui or markdown file or all of the above! which contains enough information for a decent understanding

; *Maybe have a way to recognize who is using the computer, if for example the mouse is clicked 10 times or something in a minute, then disable keyboard and mouse, and turn screen dark, maybe off? could be dangerous

; !FUTURE make a simple version which is just the main layer, can be used when main not working


; TODO: would be possible to have some hotkeys that open a gui where several options are chosen from.
; for example for changing performance mode, a dropdown menu for high, normal, low performance nad such can be chosen.
; There are many possibilities...


; Todo; add guis for more stuff, like power mode.

; TODO; In the future, possible to add a button which opens a gui user interface where values can be changed, for 
; example, the step to go when changing red, green, blue gamma values, and so on, brightness...
; Ability to also disable keybidnds, and for these settings to be remembered in a file, which can be read and its content put through a function/class method which understands the content
; This gui can also be used to toggle "beginner mode" or something (which is not created yet).
; This would allow the user to for example show an onscreen keyboard ovelay which shows what every keyboard key does, making this script usable for more people.
; In the gui it should also be possible to switch which keys do what, since people have diffenet keyboards.
; The keyboard overlay should maybe make it possible to hover over a key, or hold/press ctrl or something to show which key on the keyboard to press to activate that special key.
; Make it possible to not have gui showing which layer is active (silent running mode or whatever something cool) also an option to not turn on the light for capslock

; TODO:keyboard overlay classes, make then read a file which contains information about how the overlay should look
; for a new row, write something to indicate a new row.


; TODO: change background of the keyboard overlay keys for disabling/enabling touchscreen, camera, bluetooth, touchpad to have green/red background based on if it is on or off
; TODO: keyboard overlay for disabling/enabling devices should maybe use images instead of text?
; having images instead would also allow for better code readability and intuitivity and such.
; because instead of powershell giving "enable" or "disable" they could return "on" or "off" and according to these the images changes


; TODO: for the keyboard overlays, if the amount of columns goes over an amount (set by user or chosen by me, f.ex 10 or 30% screen width)
; then the columns should be placed below eachother instead of next to eachother

; add gui to show current power mode, auto switch for screen darkner and such maybe?

; TODO FUTURE: possible to integrate with real life appliances, for example to control lights in rooms.

; TODO: automatically slowly change gamma values for fun...

; TODO: a shortcut to turn the screen black(which alredy exists), but randomly change rgb values and then black. (so it looks like it is glitching.) Maybe have it connected to if mouse is used or clicked or something, maybe a certain keypress
; TODO: text which converges and is mirrored along the middle cool effect only... used as a screensaver or something

; TODO Layers and keyboard overlay could possibly be used in a class, since they work for the same thing, the layers.

; TODO create a website for this program. it should have pages for stuff such as "classes and methods", which explain which classes there are and how to use them. i.e which methods they have and what parameteres they take

; TODO is it possible to instantly send backticks? i.e. `

; TODO add great documentation for this script, and make it easy to understand and learn for others or for myself in the future

; TODO many try's are missing catches, and some catches do nothing.

; TODO fromJson and toJson for Theme.ahk and Themes.ahk






; TODO edit profiles and add profiles gui sizes are pretty different, i think they use different font sizes.
; TODO change height of edit profiels dialog.

; TODO can create profiles which are just another keyboard layout, colemak, dvorak and such.

; TODO image for tray icon, custom right click options for tray icon? 

; TODO create icon for Extend Layer, can use one of the cool graphical images. or create new from graphical images creator.
; those images are on the dell school computer...

; TODO documentation tab
; 	- Popups?
; 	- Use tree structure? (TreeViewMaker/ListViewMaker class)
; 	- List on the left, which when clicked shows a documentation page for the clicked feature. Can have an icon for each feature, like PowerToys has. Can use gifs/images to help user understand featuer

; What to have documentation for?
; 	- Backups
; 	- Updates
; 	- Profiles (editing, adding, importing, exporting, the different preset profiles)

; 	MENU BAR
; 	- Settings (currently only Stop script on GUI close.
; 	- Suspend script/ Start script, what does it do.
; 	- Themes. (are sorted into three categories, choosing a category and then clicking a theme name will change the color theme of the Extend Layer GUI, and persists, mention this yada yada.


; 	ACTION SETTINGS
; 	Perhaps action settings should be refactored to be ish like the doucmentation tab will be, like how powertoys is.   Instead of inputs, can have radio buttons, buttons and other inputs for the different settings, and different depending on what type is excpected (int, string, boolean, URL, img, etc. )

; 	KEYBOARDS
; 	- GlobalLayer-Hotkeys. What is GlobalLayer?
; 	- NormalLayer. What is NormalLayer?
; 	- SecondaryLayer. What is SecondaryLayer?
; 	- TertiaryLayer. What is TertiaryLayer?

; 	HOTKEYS
; 	- Adding/Editing a hotkey. (set hotkey, advanced/ not advanced mode. Set action, setting action or new key...)
	


; TODO fromJson and toJson for Theme.ahk and Themes.ahk

; TODO can let user create own themes.
; 	- User can create new category.
; 	- User can create own theme.
; 	- User can delete USER created categories and themes.
; 	- Show the user an example of what it would look like.
	
; 	Can create own color input, which is X by Y pixels, like they usually are. User clicks/drags the pixel they want and use Color := PixelGetColor(X, Y , Mode) to find the color of the clicked pixel. Also user can write in input.
; There can be RGB, HSL and # (hexcode) inputs which all change when a color is clicked, and can be changed themselves. (which will change all other inputs.)

; TODO create parsers.

; ----- CURRENT ------

; TODO keyboard overlays need to be destroyed.

; TODO BUG. When BlockAllInput /BlockKeyboardInput is active, and runLogicalStartup is called, for example by adding/changing/deleting a hotkey. Hotkeys do not work anymore.

; TODO builder/factory pattern for creating hotkey? since it can be either mapped to a new action, or a new key. and split into two classes which inherit from same class.

; |---------------------------------------------------|
; |------------------ DONE LIST ----------------------|
; |---------------------------------------------------|

; !DONE write in readme about colemak and dvorak. Add dvorak and colemak tags to project.

; !DONE update available needs a shortcut key

; !DONE buttons in update dialog need shortcut keys

; !DONE title case for buttons and such.

; !DONE action settings dialog alt-navigation.

; !DONE for documentation tab, above show documentaion button can display the currently selected tree view item.

; !DONE add descriptions for simple_en and simple_no.

; !DONE when no backups, give the 'size' column some space, currently gets no space.

; !DONE removed AutoCLickerClickCps action setting for mouse if the profile previously had it.

; !DONE Hotkey Configuration guis can be a bit less tall.

; !DONE remove emojis from readme.

; !DONE add support for keyboard navigation in all relevant areas.

; !DONE keyboard navigation documentation.

; !DONE fix horizontal scrollbar appearing when not needed for Keyboard layer hotkeys.

; !DONE documentation tab

; !DONE increase scroll speed of scrollable guis.

; !DONE make edit profiles and add profiles gui sizes equal. and use same font size.

; !DONE change height of edit profiels dialog.

; !DONE Shortcut to paste, but the words pasted are in reverse order. So if "1, 2, 3, 4, 5" is pasted in reverse, it becomes "5 4, 3, 2, 1," note that the only the word order is reversed, not the words themselves.

; !DONE instead of using a model in different classes, like keyboardLayersInfoRegister to change/add/delete hotkeys and store them and such, use repository pattern. 

; !DONE in FilePaths.ahk iniread is used, but use the inifilereader class instead, and use default values for all ini file values.

; !DONE move some FilePaths methods out of FilePaths, those which are not related to file paths for example GetCurrentTheme

; !DONE ThemesRepository getTheme and such methods should return type Theme, not a string.

; !DONE class for current extend layer profile.

; !DONE add Hold profile as a UserProfile and PresetProfile.

; !DONE create description for profiles, user can view and create own / edit own descriptions.

; !DONE add a "Default" profile in preset profiles? can be same as another one, but name it Default. 

; !DONE create a hold mode, or hold profiles.

; !DONE add option to close the script when closing the gui. by default should be on and can be turned off. maybe add a options field in the menubar where themes and such are.

; ?DONE the input reader in KeysPressedGui can probably be made into its own class. It can be used to read input from the user, and then do something with it.

; !DONE move domain-specific classes out of Util folder.

; !DONE Move Startup out of Util

; !DONE move IniFileReader and other readers if there are to Infrastructure/IO

; !DONE when adding a folder and name is invalid, say that. currently says "perhaps profile already exists"

; !DONE when adding new profile, clicking enter hits the cancel button, should add proifle instead. 

; !DONE check if wifi connection in github release checker and Http requester.


; ----------------------------
; -----AUTO UPDATER TODOs-----
; ----------------------------





; TODO when i clicked "choose another location for extend layer" and chose a location, but then clicked the button again, it seems that it froze the program, atelast i was not copied, perhaps close the gui when that button is clicked or close the main program. Actually, after testing again, maybe sometimes it does not copy. I first copied to a folder under adria, and then another location under adria, the second time it seems it did not work.
; 	- It seems the issue is when updater.exe is still running from the last dricopy. But i dont know why it is running still. perhaps wating for a process close indefinitely


; TODO if update fail, say if it is open in an editing software, like VsCode, that the update may fail!

; TODO mention to user that updating wont update their Default profile, even if there are updates to it in the newest release.


; ----------------------------
; -----AUTO UPDATER DONE!-----
; ----------------------------


; !DONE add loading for createing backup. 

; !DONE add file size of zip size backups. In the tabel. to the right of timestamp

; !DONE create a way to check for updates and update.

; !DONE delete temp backups older than 6 months

; !DONE add button for update in menubar

; !DONE delete old version befor copying to it.

; !DONE test backup

; !DONE if running, stop control script and then start again.

; !DONE if running, stop updater script and then start again.

; !DONE delete old files before copying/downloading new everywhere this is done.