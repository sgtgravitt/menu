#!/bin/bash

#Function for the menu
#Updated the menuchoice variable and the menu to include choosing a number for ease of access


menu(){
	echo "1 Create Directory"
	echo "2 Create File"
	echo "3 Edit File"
	echo "4 View Directory"
	echo "5 Read File"
	echo "6 Make Script"
	echo "7 Exit"
	echo -e "Choose the number of the option you'd like to perform\n"
	read menuchoice
	clear -x
	menuchoice
	
}

#Nested Function that will house the functions to complete the option chose in menu
#No function needed for exit. Quite self explanatory


menuchoice() {

	if [ "$menuchoice" == "1" ]
	then
		createdir
	elif [ "$menuchoice" == "2" ]
	then
		createfile
	elif [ "$menuchoice" == "3" ]
	then
		editfile
	elif [ "$menuchoice" == "4" ]
	then
		viewdir
	elif [ "$menuchoice" == "5" ]
	then
		readfile
	elif [ "$menuchoice" == "6" ]
	then
		makescript
	elif [ "$menuchoice" == "7" ]
	then
		clear -x
		exit
	else 
		echo "You have chosen an invalid option - Please try again!"
		menu
	fi
}

#This function is for createdir (Create Directory)
#Works as of 11:21 Dec 6 - may have to fine tune

createdir() {

	echo -e "Where would you like to create your directory?\nPlease use a DIRECT FILE PATH! For example:  /home/user/\n"
	read dirpath

 	if [ -d "$dirpath" ]
	then
		echo -e "What would you like to name your new Directory?\n"
		read dirname
	else
		echo -e "This is an invalid directory, please make sure you're using a Direct File Path and try again!\n"
		sleep 2
		clear -x
		createdir
	fi

	if [ -d "$dirpath$dirname" ]
	then
		echo -e "There is already a directory called "$dirname" please try again!\n"
		sleep 2
		clear -x
		createdir
	else
		mkdir $dirpath$dirname
		echo "$dirpath$dirname has been successfully created!"
		sleep 3
		clear -x
		menu
	fi
}

#This function is for the createfile option
#This function works as of 11:47 on Dec 6
#MUST USE THE / afte the path as well as indicated in example, or file does not properly create. It will instead create a weird named file in the current directory"

createfile() {
	
	echo -e "Where would you like to create your file? Please use a Direct File Path!\n For Example: /home/user/Documents/\n"
	read createfilepath


	if [ -d "$createfilepath" ]
	then
		echo -e "What would you like to name your file?\n"
		read filename
		touch $createfilepath$filename
		echo "$filename has been successfully created in $createfilepath!"
                sleep 3
                clear -x
		menu

	else
		echo "This is an invalid directory, please make sure you're using a Direct File Path and try again!"
		sleep 2
		clear -x
		createfile
	fi

}

#This function is used for the edit file portion of the menu
#Got this to work as of 12:16 on Dec 6. However - if you don't do full path /home/user/Documents/ and forget the slash after Documents, won't recognize file type.


editfile() {

	echo -e "What directory is the file in? Please use a Direct File Path!\n For Example: /home/user/Documents/\n"
	read editfilepath

	if [ -d "$editfilepath" ]
	then 
		ls --color=always $editfilepath
		echo -e "\nWhat file would you like to edit?\n"
		read editfilename
	else
		echo "This is an invalid directory, please make sure you're using a Direct File Path and try again!"
		sleep 2
		clear -x
		editfile
	fi

	if [ -f "$editfilepath$editfilename" ]
	then
		echo -e "What would you like to add to the file?\n"
		read appendfile
		echo "$appendfile" >> "$editfilepath$editfilename"
		echo "The file $editfilename has been successfully edited in $editfilepath!"
		sleep 3
		clear -x
		menu
	else
		echo "This is not a valid file, please make sure you're using the correct file name and try again!"
		sleep 2
		clear -x
		editfile
	fi

}

#This fnction is used to view any directory that is requested
#This function is complete as of 12:51 on Dec 6
#Added option to go back to main menu or exit after viewing contents

viewdir () {

	echo -e "Which directory would you like to view? Make sure to use a Full Direct Path!\n For Example: /home/user/Documents/\n"
	read viewchoice

	if [ -d "$viewchoice" ]
	then
		echo -e "\nHere are the contents of $viewchoice\n"
		ls --color=always $viewchoice
	else
		echo "This is not a valid directory, please try again! Make sure to use a Full Direct Path!"
		viewdir
	fi


	backtomenu
}

#This function will allow you to read anyfile from a directory of your choosing

readfile () {

	    echo -e "Which directory is the file located in? Make sure to use a Full Direct Path!\nFor Example: /home/user/Documents/\n"
        read readfilepath

        if [ -d "$readfilepath" ]
        then
                echo -e "\n"
                ls --color=always $readfilepath
                echo -e "\nWhich file would you like to read?\n\n"
        read readfilename
else
        echo "This is not a valid directory, please try again! Make sure to use a Full Direct Path!"
        sleep 2
        clear -x
        readfile
        fi

        if [ -d "$readfilepath$readfilename" ]
        then
                echo "You have chosen a directory - please choose a file! "
                readfile
        elif [ -s "$readfilepath$readfilename" ]
        then
                clear -x
                cat $readfilepath$readfilename
                echo -e "\n\n This is what's in the file $readfilename located in $readfilepath\n\n"
        elif [ -f "$readfilepath$readfilename" ]
        then
                echo -e "The file you have chosen is empty - please choose another file!\n\n"
                readfile
                fi

                backtomenu
				
}

#This function will allow you to make a script and choose whether or not you want to enter then

makescript() {

echo -e "Which directory would you like to put your script into? Please make sure to use a Full Direct Path\n For Example: /home/user/Documents/\n\n"
                read makescriptpath


                if [ -d "$makescriptpath" ]
        then
                script
                mv $scriptname $makescriptpath
                echo -e "Would you like to edit the script now? Please enter 'y' or 'n'\n"
                read scriptinput
        else
                echo "This is an incorrect directory, please use a Full Direct Path!"
                sleep 2
                clear -x
                makescript
        fi


        if [ "$scriptinput" == "y" ]
        then
                vim +3 $makescriptpath$scriptname
                clear -x
                backtomenu
        elif [ "$scriptinput" == "n" ]
        then
                backtomenu
        fi
}
		

#This function allows to go back to menu as an option or exit after some menu options

backtomenu() {

	                echo -e "\n\nIf you would like to go back to the main menu, type 'menu'\n\nIf not, type 'exit' to leave the program.\n"
        read viewdirmenu
  

         if [ "$viewdirmenu" == "menu" ]
        then
                clear -x
                menu
        elif [ "$viewdirmenu" == "exit" ]
        then
                clear -x
                exit
		else
                echo "You have not chosen a valid option! Please enter 'menu' or 'exit'!"
                sleep 2
                clear -x
                backtomenu

        fi
	
}

#function is used to actually create a script not open it

script() {

	        echo -e "Enter the name of the script you'd like to create:\n"

        read scriptname

        echo -e "#!/bin/bash\n\n" > "$scriptname"

        chmod +x "$scriptname"

        echo -e  "\nThe script "$scriptname" has been successfully created!"

        sleep 2

        clear -x
}








menu



	

	





