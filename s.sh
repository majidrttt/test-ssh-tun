clear
apt install tmux -y
apt install autossh -y 
clear
echo "________              ________            ____ 
\_____  \     .__     \_____  \   ______ /_   |
 /  ____/   __|  |___  /  ____/  /_____/  |   |
/       \  /__    __/ /       \  /_____/  |   |
\_______ \    |__|    \_______ \          |___|
        \/                    \/               "
echo ""
read -p "ip kharej: " ip
read -p "user kharej (default root): " user
read -p "tunnel port:  " port

user=${user:-root}
echo "ip = $ip"
echo $user
#ssh $user@$ip -p 22 -y
session="tun$port"
tmux new-session -s $session "ssh -N -L 0.0.0.0:$port:127.0.0.1:$port $user@$ip -p 22"
