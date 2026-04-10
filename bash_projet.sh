#! /usr/bin/bash



# ============================================================
# 1. Add User
# ============================================================
add_user(){
echo ""
read -p "Enter The user You want To Add: " username

while [[ -z "$username" ]]; do
read -p "username cannot be empty: " username 
done


found_name=$(cut -d : -f1 ~/../../etc/passwd | grep -w "$username")

#[[ $username == $found_name ]] && read -p "!!username exist, Please enter Another one : " username || echo #""


while [[ -n "$found_name" ]]; do

read -p "!!username Exist, Please enter Another one : " username
found_name=$(cut -d : -f1 ~/../../etc/passwd | grep -w "$username")

done



read -p "Enter The passward of the user: " pass

while [[ -z "$pass" ]]; do
read -p "password cannot be empty: " pass 
done




sudo adduser $username
echo "$pass" | sudo passwd "$username" --stdin

echo  "[✓] User '$username' created successfully...."
echo
menu

}








# ============================================================
# 2. modify User
# ============================================================
modify_user(){
echo ""
read -p "Enter The user You want To Modify: " username



while [[ -z "$username" ]]; do
read -p "username cannot be empty: " username 
done


found_name=$(cut -d : -f1 ~/../../etc/passwd | grep -w "$username")

#[[ $username == $found_name ]] && echo "" || read -p "!!username NOT Exist, Please enter Another one : " #username

while [[ -z "$found_name" ]]; do
read -p "!!username NOT Exist, Please enter Another one : " username
found_name=$(cut -d : -f1 ~/../../etc/passwd | grep -w "$username")
done



echo "What would you like to modify?"
    echo "  1) Change username"
    echo "  2) Change home directory"
    echo "  3) Change shell"
    echo "  4) Change comment"
    
read -p " Enter your Choice [1-4]: ..." choice
 
case $choice in
1)
read -p " Enter your New Name: ..." newname

found_name=$(cut -d : -f1 ~/../../etc/passwd | grep -w "$newname")

#[[ $newname == "$found_name" ]] && read -p "!!username exist, Please enter Another one : " newname || echo #""

while [[ $newname == "$found_name" ]]
do
read -p "!!username exist, Please enter Another one : " newname
found_name=$(cut -d : -f1 ~/../../etc/passwd | grep -w "$newname")
 
done

sudo usermod -l "$newname" "$username"

echo  "[✓] Username changed ...."
;;
        
2)
read -p " Enter New home: ..." newhome
sudo usermod -d "$newhome" -m "$username" 
echo "[✓] Home directory changed ..."
;;
        
3)
read -p " Enter your New Shell: ..." newshell

sudo usermod -s "$newshell" "$username"
echo "[✓] Shell changed..."
 ;;
       
4)
read -p " Enter your New Commant: ..." newcomment
sudo usermod -c "$newcomment" "$username"
echo "[✓] Comment updated..."
;;

*)

echo "Invalid choice."
;;

esac
    
echo
menu

}







# ============================================================
# 3. delete User
# ============================================================
delete_user(){


echo ""
read -p "Enter The user You want To Delet: " username

while [[ -z "$username" ]]; do
read -p "username cannot be empty: " username 
done


found_name=$(cut -d : -f1 ~/../../etc/passwd | grep -w "$username")

while [[ -z "$found_name" ]]; do

read -p "!!username NOTExist, Please enter Another one : " username
found_name=$(cut -d : -f1 ~/../../etc/passwd | grep -w "$username")

done




sudo userdel $username

echo  "[✓] User '$username' Deleted successfully...."
echo
menu


}







# ============================================================
# 4. list User
# ============================================================
list_users(){


echo ""
echo "USERS: "


echo "$(cut -d : -f1 ~/../../etc/passwd)"

echo
menu


}






# ============================================================
# 5. Add group
# ============================================================
add_group(){
echo ""
read -p "Enter The Group You want To Add: " groupname

while [[ -z "$groupname" ]]; do
read -p "Groupname cannot be empty: " groupname 
done


found_name=$(cut -d : -f1  ~/../../etc/group | grep -w "$groupname")


while [[ -n "$found_name" ]]; do

read -p "!!Groupname Exist, Please enter Another one : " groupname

found_name=$(cut -d : -f1  ~/../../etc/group | grep -w "$groupname")

done



sudo groupadd $groupname
echo  "[✓] User '$groupname' created successfully...."
echo
menu

}








# ============================================================
# 6. modify group
# ============================================================
modify_group(){
echo ""
read -p "Enter The group You want To Modify: " groupname



while [[ -z "$groupname" ]]; do
read -p "groupname cannot be empty: " groupname 
done


found_name=$(cut -d : -f1 ~/../../etc/group | grep -w "$groupname")

while [[ -z "$found_name" ]]; do
read -p "!!groupname NOT Exist, Please enter Another one : " groupname
found_name=$(cut -d : -f1 ~/../../etc/group | grep -w "$groupname")
done



echo "What would you like to modify?"
    echo "  1) Change groupname"
    echo "  2) add user to group"
    echo "  3) remove user from group"
 
    
read -p " Enter your Choice [1-3]: ..." choice
 
case $choice in
1)
read -p " Enter your New Name group: ..." newname

found_name=$(cut -d : -f1 ~/../../etc/group | grep -w "$newname")

while [[ $newname == "$found_name" ]]
do
read -p "!!group name exist, Please enter Another one : " newname
found_name=$(cut -d : -f1 ~/../../etc/group | grep -w "$newname")
 
done

sudo groupmod -n "$newname" "$groupname"

echo  "[✓] group name changed ...."
;;
        
2)
read -p " Enter name of user to add in Group: ..." newname
sudo usermod -aG "$groupname" "$newname" 
echo "[✓] '$newname' added to group '$groupname' ..."
;;
        
3)

read -p " Enter name of user to delete from Group: ..." newname
sudo gpasswd -d "$newname" "$groupname" 
echo "[✓] '$newname' removed from group '$groupname' ..."
;;
       

*)

echo "Invalid choice."
;;

esac
    
echo
menu

}








# ============================================================
# 7. delete group
# ============================================================
delete_group(){


echo ""
read -p "Enter The group You want To Delet: " groupname

while [[ -z "$groupname" ]]; do
read -p "groupname cannot be empty: " groupname 
done


found_name=$(cut -d : -f1 ~/../../etc/group | grep -w "$groupname")

while [[ -z "$found_name" ]]; do

read -p "!!groupname NOTExist, Please enter Another one : " groupname
found_name=$(cut -d : -f1 ~/../../etc/group | grep -w "$groupname")

done




sudo groupdel $groupname

echo  "[✓] User '$groupname' Deleted successfully...."
echo
menu


}







# ============================================================
# 8. list group
# ============================================================
list_groups(){


echo ""
echo "GROUPS: "


echo "$(cut -d : -f1 ~/../../etc/group)"

echo
menu


}







# ============================================================
# 9. disable_user 
# ============================================================
disable_user(){
echo ""
read -p "Enter The user You want To disable: " username



while [[ -z "$username" ]]; do
read -p "username cannot be empty: " username 
done


found_name=$(cut -d : -f1 ~/../../etc/passwd | grep -w "$username")


while [[ -z "$found_name" ]]; do
read -p "!!username NOT Exist, Please enter Another one : " username
found_name=$(cut -d : -f1 ~/../../etc/passwd | grep -w "$username")
done

sudo usermod -L "$username"

echo  "[✓] '$username' locked ...."

echo ""
menu

}




# ============================================================
# 10. enable_user 
# ============================================================
enable_user(){
echo ""
read -p "Enter The user You want To enable: " username



while [[ -z "$username" ]]; do
read -p "username cannot be empty: " username 
done


found_name=$(cut -d : -f1 ~/../../etc/passwd | grep -w "$username")


while [[ -z "$found_name" ]]; do
read -p "!!username NOT Exist, Please enter Another one : " username
found_name=$(cut -d : -f1 ~/../../etc/passwd | grep -w "$username")
done

sudo usermod -U "$username"

echo  "[✓] '$username' Enabled ...."

echo ""
menu

}





# ============================================================
# 11. change_password
# ============================================================
change_password(){
echo ""
read -p "Enter The user You want To change his passward: " username

while [[ -z "$username" ]]; do
read -p "username cannot be empty: " username 
done


found_name=$(cut -d : -f1 ~/../../etc/passwd | grep -w "$username")



while [[ -z "$found_name" ]]; do

read -p "!!username NOT Exist, Please enter Another one : " username
found_name=$(cut -d : -f1 ~/../../etc/passwd | grep -w "$username")

done



read -p "Enter The New passward of the user: " pass

while [[ -z "$pass" ]]; do
read -p "password cannot be empty: " pass 
done


echo "$pass" | sudo passwd "$username" --stdin

echo  "[✓] User '$username' change passward successfully...."
echo
menu

}



# ============================================================
# 12. About
# ============================================================
about() {

    echo
    echo "$(sed -n '2p' /etc/os-release)"
    echo "Shell   : $SHELL"
    echo "Author  : $(whoami)"
    echo
    echo "This script manages Linux users and groups using"
    echo "built-in commands: useradd, usermod, userdel,"
    echo "groupadd, groupmod, groupdel, and chpasswd."
    echo
    menu
  
}





# ============================================================
#  MAIN MENU using select
# ============================================================

menu() {
    echo    "  "
    echo    "========================================================="
    echo    "			 MAIN-MENU			       "
    echo    "=========================================================="
    echo    "1.  Add User          - Add a user to the system."
    echo    "2.  Modify User       - Modify an existing user."
    echo    "3.  Delete User       - Delete an existing user."
    echo    "4.  List Users        - List all users on the system."
    echo    "5.  Add Group         - Add a user group to the system."
    echo    "6.  Modify Group      - Modify a group and its list of members."
    echo    "7.  Delete Group      - Delete an existing group."
    echo    "8.  List Groups       - List all groups on the system."
    echo    "9.  Disable User      - Lock the user account."
    echo    "10. Enable User       - Unlock the user account."
    echo    "11. Change Password   - Change Password of a user."
    echo    "12. About             - Inform about this program."
    echo    "13. Exit              - Out from program"
    echo    "========================================================="
    echo    "  "
    read -p "ENter Your Choice:....." choice
    
    
    case $choice in 
    1) add_user ;;
    2) modify_user ;;
    3) delete_user ;;
    4) list_users ;;
    5) add_group ;;
    6) modify_group ;;
    7) delete_group ;;
    8) list_groups ;;
    9) disable_user ;;
   10) enable_user ;;
   11) change_password ;;
   12) about ;;
   13) exit  ;;
   *) 
   echo "!!!Please ENter Only Number from 1 TO 13!!!"
   menu
   ;;
  esac
}

menu

