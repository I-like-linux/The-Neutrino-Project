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
                                                             
EOF

echo "[1] Updating package lists..."
sudo apt update

echo "[2] Installing DNSCrypt-Proxy..."
sudo apt install -y dnscrypt-proxy

echo "[3] Enabling and starting DNSCrypt-Proxy..."
sudo systemctl enable --now dnscrypt-proxy

echo "[4] Replacing /etc/resolv.conf with DNSCrypt resolver..."
sudo rm -f /etc/resolv.conf
echo "nameserver 127.0.2.1" | sudo tee /etc/resolv.conf

echo "[5] Locking resolv.conf to prevent overrides..."
sudo chattr +i /etc/resolv.conf

echo "[6] Testing DNSCrypt resolution..."
dig @127.0.2.1 cloudflare.com

echo "[7] Showing DNSCrypt service status..."
sudo systemctl status dnscrypt-proxy --no-pager

echo "--------------------------------------------------"
echo "Setup Complete"
echo "System is now using encrypted DNS."
echo "--------------------------------------------------"
