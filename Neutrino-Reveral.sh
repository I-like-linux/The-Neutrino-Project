#!/bin/bash

cat << 'EOF'                                                             
                       0000000000000000                      
                   00000000000000000000000                   
                00000000000000000000000000000                
              000000000000000000000000000000000              
            0000000000000000000000000000000000000            
           000000000000000000000000000000000000000           
          00000000000000000000000000000000000000000          
         0000000000000    000000    0000000000000000         
        000000000000       0000     00000000000000000        
        00000000000000     0000     000000000000000000       
       0000000000000000     000    0000000000000000000       
       0000000000000000     00    00   000000000000000       
       00000000000000000    0    000  0000000000000000       
       00000000000000000   00   00     000000000000000       
       00000000000000000       0000  00000000000000000       
        0000000000000000     000000  00000000000000000       
        0000000000000000   00000000    00000000000000        
         0000000000000000000000000000000000000000000         
          00000000000000000000000000000000000000000          
           000000000000000000000000000000000000000           
            0000000000000000000000000000000000000            
              000000000000000000000000000000000              
                00000000000000000000000000000                
                  0000000000000000000000000                  
                      00000000000000000                      
                                                             
                     The Neutrino Project                    
                           Reversal                          

EOF

echo "[1] Unlocking /etc/resolv.conf..."
sudo chattr -i /etc/resolv.conf

echo "[2] Restoring default resolv.conf..."
sudo rm -f /etc/resolv.conf
echo "nameserver 1.1.1.1" | sudo tee /etc/resolv.conf

echo "[3] Disabling DNSCrypt-Proxy service..."
sudo systemctl disable --now dnscrypt-proxy

echo "[4] Removing DNSCrypt-Proxy package..."
sudo apt remove -y dnscrypt-proxy

echo "[5] Cleaning up leftover symlinks..."
sudo rm -f /etc/systemd/system/multi-user.target.wants/dnscrypt-proxy.service
sudo rm -f /etc/systemd/system/sockets.target.wants/dnscrypt-proxy.socket
sudo rm -f /etc/systemd/system/multi-user.target.wants/dnscrypt-proxy-resolvconf.service

echo "[6] Testing normal DNS resolution..."
dig google.com

echo "--------------------------------------------------"
echo "Reversal Complete"
echo "System is now back to normal DNS."
echo "--------------------------------------------------"
